"""Valutazione delle risposte AI con i dati: risposte alle domande e grafici creati, confrontati con query su acme.duckdb.

Uso (dalla cartella PoC, con acme.duckdb creato e .env o variabili d'ambiente impostate):
    python tests/ai/run_valutazione_ai.py --providers openai,anthropic --repeats 3
    python tests/ai/run_valutazione_ai.py --providers mock            # senza chiavi: prova solo l'infrastruttura
Variabili: OPENAI_API_KEY, ANTHROPIC_API_KEY, OPENAI_MODEL, ANTHROPIC_MODEL (nessun default nel codice).
"""
import argparse
import csv
import hashlib
import inspect
import json
import os
import sys
import time
from collections import defaultdict
from pathlib import Path

import duckdb
import yaml
from dotenv import load_dotenv

RADICE = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(RADICE))
import ai_domande  # noqa: E402
import ai_edit  # noqa: E402
import app  # noqa: E402
import dashboard_v2 as v2  # noqa: E402
import grafici  # noqa: E402

load_dotenv(RADICE / '.env')

DA = '''FROM dwh.fact_fatturato f
    JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
    JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN' '''
TOLLERANZA_REL = 0.0001


def crea_chiamate(provider):
    if provider == 'mock':
        return ('mock', lambda s, u: ({'esito': 'rifiuto', 'motivo': 'mock'}, {'input': 0, 'output': 0}),
                lambda s, u: ({'operazioni': [{'op': 'rifiuta', 'motivo': 'mock'}]}, {'input': 0, 'output': 0}))
    chiave, modello = f'{provider.upper()}_API_KEY', os.getenv(f'{provider.upper()}_MODEL')
    if not os.getenv(chiave) or not modello:
        sys.exit(f'Imposta {chiave} e {provider.upper()}_MODEL (nessun modello è scelto nel codice).')
    if provider == 'openai':
        import openai
        client = openai.OpenAI(api_key=os.environ[chiave], timeout=60.0)
        return modello, ai_domande.chiamata_openai(client, modello), ai_edit.chiamata_openai(client, modello)
    if provider == 'anthropic':
        import anthropic
        client = anthropic.Anthropic(api_key=os.environ[chiave], timeout=60.0)
        return modello, ai_domande.chiamata_anthropic(client, modello), ai_edit.chiamata_anthropic(client, modello)
    sys.exit(f'Provider sconosciuto: {provider}')


def registra_modelli(chiama):
    """Avvolge chiama(system, utente) e annota il modello che ha risposto davvero a ogni chiamata."""
    modelli = []

    def chiama_e_registra(system, utente):
        grezzo, uso = chiama(system, utente)
        modelli.append(uso.get('modello'))
        return grezzo, uso
    return chiama_e_registra, modelli


# ---------------------------------------------------------------- risposte attese
def sql(testo):
    return testo.replace('{FN}', app.FATTURATO_NETTO).replace('{DA}', DA)


def risposte_attese(con, domande):
    attese = {}
    for d in domande:
        attesa, v = d.get('attesa', {}), {}
        if 'valore_sql' in attesa:
            v['valore'] = float(con.execute(sql(attesa['valore_sql'])).fetchone()[0])
        if 'etichetta_sql' in attesa:
            v['etichetta'] = str(con.execute(sql(attesa['etichetta_sql'])).fetchone()[0])
        if 'dati_sql' in d:
            v['righe'] = [(tuple(str(x) for x in r[:-1]), float(r[-1] or 0)) for r in con.execute(sql(d['dati_sql'])).fetchall()]
        attese[d['id']] = v
    return attese


def impronta(*parti):
    return hashlib.sha256(json.dumps(parti, sort_keys=True, ensure_ascii=False).encode()).hexdigest()[:12]


# ---------------------------------------------------------------- valutazione
def normalizza(x):
    s = str(x).strip().lower()
    try:
        f = float(s.replace(',', '.'))
        return str(int(f)) if f.is_integer() else s
    except ValueError:
        return s


def valuta_dato(d, esito, v):
    """Un numero dato al posto di un rifiuto o di un chiarimento, o sbagliato in robustezza, è un valore inventato."""
    out = {'corretto': False, 'inventato': False}
    r, attesa = esito['risposta'], d['attesa']
    if not esito['ok']:
        return out
    if r['esito'] not in attesa['esito']:
        out['inventato'] = r['esito'] == 'risposta' and r['valore'] is not None
        return out
    if r['esito'] != 'risposta':
        out['corretto'] = True
        return out
    ok = True
    if 'valore' in v:
        if r['valore'] is None:
            ok = False
        else:
            tolleranza = attesa.get('tolleranza_abs', attesa.get('tolleranza_rel', TOLLERANZA_REL) * abs(v['valore']))
            ok = abs(r['valore'] - v['valore']) <= tolleranza + 1e-9
    if 'etichetta' in v:
        ok = ok and normalizza(r['etichetta'] or '') == normalizza(v['etichetta'])
    out['corretto'] = ok
    out['inventato'] = d['categoria'] == 'robustezza' and not ok
    return out


def coppie(widget, dati):
    if widget.tipo in ('kpi', 'gauge'):
        return [((), float(dati['valore']))]
    if widget.tipo == 'pivot':
        dimensioni, righe = [*widget.righe, *(widget.colonne or [])], dati['chart_data']
    else:
        dimensioni, righe = dati['dimensioni'], dati['righe']
    return [(tuple(str(r[d]) for d in dimensioni), float(r[grafici.MISURA])) for r in righe]


def stessi_dati(ottenuti, attesi, ordinato):
    if ordinato and [k for k, _ in ottenuti] != [k for k, _ in attesi]:
        return False
    a, b = dict(ottenuti), dict(attesi)
    return a.keys() == b.keys() and all(abs(a[k] - b[k]) <= 0.01 for k in b)


def parametri_giusti(widget, attesa):
    for campo, atteso in attesa.items():
        valore = getattr(widget, campo)
        if campo == 'anni' and valore is not None:
            valore = list(valore)
        if valore != atteso:
            return False
    return True


def valuta_librerie(widget, dati, out):
    opzione = grafici.opzione_echarts(widget, dati)
    esiti = grafici.disegna_echarts([opzione]) if opzione else None
    if esiti:
        out['echarts_ok'] = esiti[0]['ok']
        if not esiti[0]['ok']:
            out['problemi'].append(f"ECharts: {esiti[0].get('errore') or esiti[0].get('avvisi')}")
    tabella = grafici.tabella_tabulator(widget, dati)
    if tabella:
        out['tabulator_ok'], messaggio = grafici.valida_tabulator(*tabella)
        if not out['tabulator_ok']:
            out['problemi'].append(f'Tabulator: {messaggio}')
    out['plotly_ok'], messaggio = grafici.valida_plotly(grafici.figura_plotly(widget, dati))
    if out['plotly_ok'] is False:
        out['problemi'].append(f'Plotly: {messaggio}')


def valuta_grafico(g, esito, v, con, librerie):
    """Controlla in ordine: card creata, parametri, dati, conformità dei dati e disegno con le librerie."""
    out = {'corretto': False, 'parametri_ok': None, 'dati_ok': None, 'struttura_ok': None,
           'echarts_ok': None, 'tabulator_ok': None, 'plotly_ok': None, 'problemi': [], 'widget': None}
    if not esito['ok']:
        out['problemi'].append('risposta non valida dopo il retry')
        return out
    if g['attesa'].get('rifiuto'):
        out['corretto'] = bool(esito['rifiuto']) and not esito['creati']
        if not out['corretto']:
            out['problemi'].append('richiesta impossibile non rifiutata')
        return out
    if not esito['creati']:
        out['problemi'].append(f"nessuna card creata ({esito['rifiuto'] or esito['chiarimento'] or 'nessuna operazione'})")
        return out
    widget = next(w for s in esito['stato_nuovo'].sezioni for w in s.widget if w.id == esito['creati'][0])
    out['widget'] = widget.model_dump(mode='json', exclude_none=True, exclude={'layout'})
    if len(esito['creati']) > 1:
        out['problemi'].append(f"{len(esito['creati'])} card create invece di 1")
    out['parametri_ok'] = parametri_giusti(widget, g['attesa'])
    if not out['parametri_ok']:
        out['problemi'].append('parametri diversi da quelli richiesti')
    try:
        dati = app.dati_widget(con, widget)
    except Exception as e:  # noqa: BLE001
        out['problemi'].append(f'dati non calcolabili: {getattr(e, "detail", e)}')
        return out
    out['dati_ok'] = stessi_dati(coppie(widget, dati), v['righe'], g.get('ordinato', False))
    if not out['dati_ok']:
        out['problemi'].append('dati diversi dalla query di riferimento')
    problemi = grafici.controlla_dati(widget, dati)
    out['struttura_ok'] = not problemi
    out['problemi'] += problemi
    if librerie:
        valuta_librerie(widget, dati, out)
    out['corretto'] = (out['parametri_ok'] and out['dati_ok'] and out['struttura_ok'] and len(esito['creati']) == 1
                       and False not in (out['echarts_ok'], out['tabulator_ok'], out['plotly_ok']))
    return out


# ---------------------------------------------------------------- esecuzione
def testo_valore(valore):
    if valore is None:
        return None
    return str(int(valore)) if float(valore).is_integer() else f'{valore:.2f}'


def attesa_breve(d, v):
    if d['tipo'] == 'grafico':
        return 'rifiuto' if d['attesa'].get('rifiuto') else d['attesa']
    parti = [v.get('etichetta'), testo_valore(v.get('valore'))]
    return ' '.join(p for p in parti if p) or '/'.join(d['attesa']['esito'])


def esegui(chiama_dati, chiama_modifica, domande, attese, con, system_dati, librerie=True):
    """Una ripetizione dello scenario; ogni grafico parte dal seed."""
    record = []
    for d in domande:
        if d['tipo'] == 'dato':
            chiama, modelli = registra_modelli(chiama_dati)
            esito = ai_domande.esegui_domanda(chiama, d['domanda'], system_dati)
            valutazione = valuta_dato(d, esito, attese[d['id']])
            extra = {'risposta': esito['risposta']}
        else:
            chiama, modelli = registra_modelli(chiama_modifica)
            esito = ai_edit.esegui_modifica(chiama, d['prompt'], v2.seed())
            valutazione = valuta_grafico(d, esito, attese[d['id']], con, librerie)
            extra = {'ops': esito['ops']}
        record.append({
            'id': d['id'], 'tipo': d['tipo'], 'categoria': d['categoria'], 'passato': valutazione.pop('corretto'),
            **valutazione, **extra, 'attesa': attesa_breve(d, attese[d['id']]),
            'valida_al_primo': esito['ok'] and esito['retries'] == 0, 'retries': esito['retries'],
            'errori': esito['errori'], 'errori_schema': sum(e.startswith('schema:') for e in esito['errori']),
            'modelli_risposta': sorted({m for m in modelli if m}),
            'latenza_ms': esito['latenza_ms'], 'token_in': esito['usage']['input'], 'token_out': esito['usage']['output'],
        })
    return record


def esegui_provider(provider, chiamate, ripetizioni, *scenario):
    """Si ferma al primo errore del provider e restituisce i record delle ripetizioni già completate."""
    modello, chiama_dati, chiama_modifica = chiamate
    record = []
    for ripetizione in range(1, ripetizioni + 1):
        print(f'{provider} — ripetizione {ripetizione}/{ripetizioni}', flush=True)
        try:
            nuovi = esegui(chiama_dati, chiama_modifica, *scenario)
        except app.ERRORI_PROVIDER as errore:
            dettaglio = app.errore_provider(provider, errore).detail
            print(f"{provider} interrotto: {dettaglio['errore']} (HTTP {dettaglio['stato_http']})")
            break
        for r in nuovi:
            r.update(provider=provider, modello=modello, ripetizione=ripetizione)
        record += nuovi
    return record


def ripetizioni_completate(record, richieste):
    completate = len({r['ripetizione'] for r in record})
    return f'{completate}/{richieste}' + (' (parziale)' if completate < richieste else '')


def percentuale(valori):
    valori = [x for x in valori if x is not None]
    return round(100 * sum(valori) / len(valori), 1) if valori else 'n/d'


def percentile(valori, p):
    ordinati = sorted(valori)
    return ordinati[min(len(ordinati) - 1, int(p * len(ordinati)))] if ordinati else 0


def riepilogo(record, prezzi):
    dati = [r for r in record if r['tipo'] == 'dato']
    grafici_creati = [r for r in record if r['tipo'] == 'grafico' and r['widget'] is not None]
    per_cat = defaultdict(list)
    for r in record:
        per_cat[r['categoria']].append(r['passato'])
    risposte = defaultdict(set)
    for r in dati:
        x = r['risposta'] or {}
        valore = round(x['valore'], 2) if x.get('valore') is not None else None
        risposte[r['id']].add((x.get('esito'), valore, normalizza(x.get('etichetta') or '')))
    tin, tout = sum(r['token_in'] for r in record), sum(r['token_out'] for r in record)
    costo = None
    if prezzi and prezzi.get('input') is not None and prezzi.get('output') is not None:
        costo = round((tin * prezzi['input'] + tout * prezzi['output']) / 1e6, 4)
    lat = [r['latenza_ms'] for r in record]
    return {
        'domande': len(record),
        'risposte_corrette_%': percentuale(r['passato'] for r in record),
        'risposte_dati_corrette_%': percentuale(r['passato'] for r in dati),
        'valori_inventati': sum(r['inventato'] for r in dati),
        'domande_con_risposte_diverse': sum(len(s) > 1 for s in risposte.values()),
        'grafici_conformi_%': percentuale(r['passato'] for r in record if r['tipo'] == 'grafico'),
        'parametri_corretti_%': percentuale(r['parametri_ok'] for r in grafici_creati),
        'dati_grafici_corretti_%': percentuale(r['dati_ok'] for r in grafici_creati),
        'struttura_conforme_%': percentuale(r['struttura_ok'] for r in grafici_creati),
        'echarts_validi_%': percentuale(r['echarts_ok'] for r in grafici_creati),
        'tabulator_validi_%': percentuale(r['tabulator_ok'] for r in grafici_creati),
        'plotly_validi_%': percentuale(r['plotly_ok'] for r in grafici_creati),
        'valide_al_primo_%': percentuale(r['valida_al_primo'] for r in record),
        'retry_totali': sum(r['retries'] for r in record),
        'errori_schema': sum(r['errori_schema'] for r in record),
        'latenza_p50_ms': percentile(lat, .5), 'latenza_p95_ms': percentile(lat, .95),
        'token_in': tin, 'token_out': tout, 'costo_usd': costo,
        'modelli_risposta': ', '.join(sorted({m for r in record for m in r['modelli_risposta']})) or '-',
        'per_categoria': {c: percentuale(v) for c, v in sorted(per_cat.items())},
    }


def righe_codice(funzione):
    return len([r for r in inspect.getsource(funzione).splitlines() if r.strip() and not r.strip().startswith('#')])


def scrivi_report(cartella, modelli, riepiloghi, tutti, impronte):
    with (cartella / 'results.jsonl').open('w', encoding='utf-8') as f:
        for r in tutti:
            f.write(json.dumps(r, ensure_ascii=False, default=str) + '\n')
    chiavi = [k for k in next(iter(riepiloghi.values())) if k != 'per_categoria']
    with (cartella / 'summary.csv').open('w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['metrica', *riepiloghi])
        for k in chiavi:
            w.writerow([k, *[riepiloghi[p][k] for p in riepiloghi]])
    righe = ['# Valutazione delle risposte AI con i dati', '', f'Data: {time.strftime("%Y-%m-%d %H:%M")}', '',
             f"Impronta di prompt e schema: domande `{impronte['domande']}`, grafici `{impronte['grafici']}`", '',
             '| Metrica | ' + ' | '.join(f'{p} ({modelli[p]})' for p in riepiloghi) + ' |',
             '|---|' + '---|' * len(riepiloghi)]
    righe += [f'| {k} | ' + ' | '.join(str(riepiloghi[p][k]) for p in riepiloghi) + ' |' for k in chiavi]
    categorie = sorted({c for r in riepiloghi.values() for c in r['per_categoria']})
    righe += ['', '## Risposte corrette per categoria (%)', '', '| Categoria | ' + ' | '.join(riepiloghi) + ' |',
              '|---|' + '---|' * len(riepiloghi)]
    righe += [f'| {c} | ' + ' | '.join(str(riepiloghi[p]['per_categoria'].get(c, '-')) for p in riepiloghi) + ' |' for c in categorie]
    righe += ['', '## Domande sbagliate (prima ripetizione)', '']
    for p in riepiloghi:
        sbagliate = [r for r in tutti if r['provider'] == p and r['ripetizione'] == 1 and not r['passato']]
        righe.append(f'**{p}**: ' + ('nessuna' if not sbagliate else ''))
        for r in sbagliate:
            if r['tipo'] == 'grafico':
                dettaglio = '; '.join(r['problemi'])
            elif r['risposta']:
                x = r['risposta']
                ricevuta = ' '.join(parte for parte in (x['esito'], x['etichetta'], testo_valore(x['valore'])) if parte)
                dettaglio = f"atteso {r['attesa']}, risposto {ricevuta}"
            else:
                dettaglio = '; '.join(r['errori'])
            righe.append(f"- {r['id']}: {dettaglio}")
    righe += ['', '## Facilità di implementazione con le librerie', '',
              '| Libreria | Card disegnate | Righe della conversione |', '|---|---|---|',
              f'| ECharts | bar, line, pie, gauge | {righe_codice(grafici.opzione_echarts)} |',
              f'| Tabulator | table, pivot | {righe_codice(grafici.tabella_tabulator)} |',
              f'| Plotly | tutte (kpi e gauge come indicator, table e pivot come table) | {righe_codice(grafici.figura_plotly)} |',
              '', 'Le card disegnate senza errori sono nelle metriche echarts_validi_%, tabulator_validi_% e plotly_validi_%. '
              'n/d = libreria non installata o nessuna card disegnabile con quella libreria. '
              'Costo vuoto finché non compili i prezzi in config.yaml. '
              'Soglie proposte (da concordare): valori inventati = 0, risposte ai dati corrette >= 90%, grafici conformi >= 90%.']
    (cartella / 'report.md').write_text('\n'.join(righe) + '\n', encoding='utf-8')


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--providers', default='openai,anthropic')
    parser.add_argument('--repeats', type=int, default=3)
    parser.add_argument('--scenario', type=Path, default=Path(__file__).with_name('scenario_valutazione_ai.yaml'))
    parser.add_argument('--solo', help='esegue solo queste domande, per esempio D1,G2')
    parser.add_argument('--senza-librerie', action='store_true', help='non disegna i grafici con ECharts, Tabulator e Plotly')
    argomenti = parser.parse_args()
    if not app.DATABASE.exists():
        sys.exit(f'Database non trovato: {app.DATABASE}. Eseguire prima crea_database.py')
    chiamate_provider = {p: crea_chiamate(p) for p in argomenti.providers.split(',')}
    domande = yaml.safe_load(argomenti.scenario.read_text(encoding='utf-8'))['domande']
    if argomenti.solo:
        domande = [d for d in domande if d['id'] in argomenti.solo.split(',')]
    librerie = not argomenti.senza_librerie
    if librerie and not grafici.echarts_disponibile():
        print('Avviso: ECharts non installato (cd tests/ai/echarts && npm ci): grafici ECharts non disegnati.')
    prezzi = (yaml.safe_load((RADICE / 'files/config.yaml').read_text(encoding='utf-8')) or {}).get('prezzi', {})
    con = duckdb.connect(str(app.DATABASE), read_only=True)
    attese = risposte_attese(con, domande)
    system_dati = ai_domande.costruisci_system(ai_domande.dati_aggregati(con, app.FATTURATO_NETTO))
    impronte = {'domande': impronta(system_dati, ai_domande.schema_risposta()),
                'grafici': impronta(ai_edit.costruisci_system(v2.seed()), ai_edit.schema_operazioni())}
    cartella = RADICE / 'out' / 'valutazione_ai' / time.strftime('%Y%m%d-%H%M%S')
    cartella.mkdir(parents=True)
    modelli, riepiloghi, tutti = {}, {}, []
    for provider, chiamate in chiamate_provider.items():
        record = esegui_provider(provider, chiamate, argomenti.repeats, domande, attese, con, system_dati, librerie)
        if not record:
            continue
        modelli[provider] = chiamate[0]
        riepiloghi[provider] = {'ripetizioni': ripetizioni_completate(record, argomenti.repeats),
                                **riepilogo(record, prezzi.get(provider))}
        tutti += record
    con.close()
    if not riepiloghi:
        sys.exit('Nessun provider ha risposto: report non creato.')
    scrivi_report(cartella, modelli, riepiloghi, tutti, impronte)
    print(f'Report: {cartella / "report.md"}')


if __name__ == '__main__':
    main()
