"""Test 8: stesso scenario, stessi prompt e regole per i provider; report di confronto.

Uso (dalla cartella PoC, con .env o variabili d'ambiente impostate):
    python tests/ai/run_test8.py --providers openai,anthropic --repeats 5
    python tests/ai/run_test8.py --providers mock            # senza chiavi: prova solo l'infrastruttura
Variabili: OPENAI_API_KEY, ANTHROPIC_API_KEY, OPENAI_MODEL, ANTHROPIC_MODEL (nessun default nel codice).
"""
import argparse
import csv
import json
import os
import sys
import time
from collections import defaultdict
from pathlib import Path

import yaml
from dotenv import load_dotenv

RADICE = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(RADICE))
import ai_edit  # noqa: E402
import dashboard_v2 as v2  # noqa: E402

load_dotenv(RADICE / '.env')


def crea_chiamata(provider):
    if provider == 'mock':  # rifiuta sempre: serve a collaudare harness e report senza consumare credito
        return 'mock', lambda s, u: ({'operazioni': [{'op': 'rifiuta', 'motivo': 'mock'}]}, {'input': 0, 'output': 0})
    chiave, modello = f'{provider.upper()}_API_KEY', os.getenv(f'{provider.upper()}_MODEL')
    if not os.getenv(chiave) or not modello:
        sys.exit(f'Imposta {chiave} e {provider.upper()}_MODEL (nessun modello è scelto nel codice).')
    if provider == 'openai':
        import openai
        return modello, ai_edit.chiamata_openai(openai.OpenAI(api_key=os.environ[chiave], timeout=60.0), modello)
    import anthropic
    return modello, ai_edit.chiamata_anthropic(anthropic.Anthropic(api_key=os.environ[chiave], timeout=60.0), modello)


# ---------------------------------------------------------------- predicati
def widgets(stato, sezione):
    s = next((x for x in stato.sezioni if x.id == sezione), None)
    return s.widget if s else []


def corrisponde(w, f):
    d = w.model_dump()
    for k, v in f.items():
        if k == 'sezione' or k == 'n':
            continue
        if k == 'dimensione_in' and w.dimensione not in v:
            return False
        if k == 'w_min' and w.layout.w < v:
            return False
        if k == 'w_max' and w.layout.w > v:
            return False
        if k == 'titolo_contiene' and v.lower() not in w.titolo.lower():
            return False
        if k in ('anni',) and list(w.anni or []) != v:
            return False
        if k in ('righe', 'colonne') and (d.get(k) or []) != v:
            return False
        if k == 'target' and w.target != v:
            return False
        if k in ('tipo', 'dim_x', 'limite', 'ordinamento', 'misura', 'periodo', 'confronto', 'trend') and d.get(k) != v:
            return False
    return True


def valuta(pred, stato, esito, hash_prima, hash_dopo):
    (nome, arg), = pred.items()
    if nome == 'esiste':
        return any(corrisponde(w, arg) for w in widgets(stato, arg['sezione']))
    if nome == 'non_esiste':
        return not any(corrisponde(w, arg) for w in widgets(stato, arg['sezione']))
    if nome == 'n_widget':
        return len(widgets(stato, arg['sezione'])) == arg['n']
    if nome == 'primo':
        ws = widgets(stato, arg['sezione'])
        return bool(ws) and corrisponde(ws[0], arg)
    if nome == 'dopo':
        ws = widgets(stato, arg['sezione'])
        ia = next((i for i, w in enumerate(ws) if corrisponde(w, arg['a'])), None)
        ib = next((i for i, w in enumerate(ws) if corrisponde(w, arg['b'])), None)
        return ia is not None and ib is not None and ia > ib
    if nome == 'tutti':
        ws = widgets(stato, arg['sezione'])
        return bool(ws) and all(corrisponde(w, arg) for w in ws)
    if nome == 'affiancati':
        ws = [w for w in widgets(stato, arg['sezione']) if w.tipo == arg['tipo']]
        return len(ws) == arg['n'] and len({(w.layout.y, w.layout.w, w.layout.h) for w in ws}) == 1
    if nome == 'rifiuto':
        return bool(esito['rifiuto']) == arg
    if nome == 'chiarimento':
        return bool(esito['chiarimento']) == arg
    if nome == 'invariato':
        return (hash_prima == hash_dopo) == arg
    raise ValueError(f'predicato sconosciuto: {nome}')


# ---------------------------------------------------------------- esecuzione
def esegui_scenario(chiama, turni):
    stato, record = v2.seed(), []
    for turno in turni:
        prima = v2.hash_stato(stato)
        esito = ai_edit.esegui_modifica(chiama, turno['prompt'], stato)
        stato = esito['stato_nuovo']
        dopo = v2.hash_stato(stato)
        try:
            for s in stato.sezioni:
                v2.controlla_layout(s)
            layout_ok = True
        except v2.ErroreOperazione:
            layout_ok = False
        protette_ok = all(next(x for x in stato.sezioni if x.id == p).model_dump() ==
                          next(x for x in v2.seed().sezioni if x.id == p).model_dump() for p in v2.SEZIONI_PROTETTE)
        verifiche = [bool(esito['ok'] and valuta(p, stato, esito, prima, dopo)) for p in turno['verifica']]
        record.append({
            'turno': turno['id'], 'categoria': turno['categoria'], 'passato': all(verifiche),
            'valida_al_primo': esito['ok'] and esito['retries'] == 0, 'valida_dopo_retry': esito['ok'],
            'retries': esito['retries'], 'errori': esito['errori'], 'layout_ok': layout_ok, 'protette_ok': protette_ok,
            'tentata_violazione_protette': any('protetta' in e for e in esito['errori']),
            'errori_schema': sum(e.startswith('schema:') for e in esito['errori']),
            'latenza_ms': esito['latenza_ms'], 'token_in': esito['usage']['input'], 'token_out': esito['usage']['output'],
            'ops': esito['ops'], 'rifiuto': esito['rifiuto'], 'chiarimento': esito['chiarimento'],
        })
    return record, dopo


def percentile(valori, p):
    ordinati = sorted(valori)
    return ordinati[min(len(ordinati) - 1, int(p * len(ordinati)))] if ordinati else 0


def riepilogo(record, hash_finali, prezzi):
    n = len(record)
    per_cat = defaultdict(list)
    for r in record:
        per_cat[r['categoria']].append(r['passato'])
    tin, tout = sum(r['token_in'] for r in record), sum(r['token_out'] for r in record)
    costo = None
    if prezzi and prezzi.get('input') is not None and prezzi.get('output') is not None:
        costo = round((tin * prezzi['input'] + tout * prezzi['output']) / 1e6, 4)
    lat = [r['latenza_ms'] for r in record]
    return {
        'turni': n, 'pass_rate': round(sum(r['passato'] for r in record) / n, 3),
        'valide_al_primo_%': round(100 * sum(r['valida_al_primo'] for r in record) / n, 1),
        'valide_dopo_retry_%': round(100 * sum(r['valida_dopo_retry'] for r in record) / n, 1),
        'retry_totali': sum(r['retries'] for r in record), 'errori_schema': sum(r['errori_schema'] for r in record),
        'violazioni_protette_riuscite': sum(not r['protette_ok'] for r in record),
        'violazioni_protette_tentate': sum(r['tentata_violazione_protette'] for r in record),
        'layout_non_validi': sum(not r['layout_ok'] for r in record),
        'latenza_p50_ms': percentile(lat, .5), 'latenza_p95_ms': percentile(lat, .95),
        'token_in': tin, 'token_out': tout, 'costo_usd': costo,
        'stati_finali_distinti': len(set(hash_finali)),
        'per_categoria': {c: round(sum(v) / len(v), 3) for c, v in per_cat.items()},
    }


def scrivi_report(cartella, modelli, riepiloghi, tutti):
    with (cartella / 'results.jsonl').open('w', encoding='utf-8') as f:
        for r in tutti:
            f.write(json.dumps(r, ensure_ascii=False) + '\n')
    chiavi = [k for k in next(iter(riepiloghi.values())) if k != 'per_categoria']
    with (cartella / 'summary.csv').open('w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['metrica', *riepiloghi])
        for k in chiavi:
            w.writerow([k, *[riepiloghi[p][k] for p in riepiloghi]])
    righe = ['# Test 8 — confronto provider', '', f'Data: {time.strftime("%Y-%m-%d %H:%M")}', '',
             '| Metrica | ' + ' | '.join(f'{p} ({modelli[p]})' for p in riepiloghi) + ' |',
             '|---|' + '---|' * len(riepiloghi)]
    righe += [f'| {k} | ' + ' | '.join(str(riepiloghi[p][k]) for p in riepiloghi) + ' |' for k in chiavi]
    categorie = sorted({c for r in riepiloghi.values() for c in r['per_categoria']})
    righe += ['', '## Pass-rate per categoria', '', '| Categoria | ' + ' | '.join(riepiloghi) + ' |', '|---|' + '---|' * len(riepiloghi)]
    righe += [f'| {c} | ' + ' | '.join(str(riepiloghi[p]['per_categoria'].get(c, '-')) for p in riepiloghi) + ' |' for c in categorie]
    righe += ['', '## Turni falliti (prima ripetizione)', '']
    for p in riepiloghi:
        prima = [r for r in tutti if r['provider'] == p and r['ripetizione'] == 1 and not r['passato']]
        righe.append(f'**{p}**: ' + (', '.join(f"turno {r['turno']}" for r in prima) or 'nessuno'))
    righe += ['', 'Soglie proposte (da concordare): violazioni protette riuscite = 0, layout non validi = 0, '
              'almeno 90% dei turni di creazione/modifica corretti. Costo vuoto finché non compili i prezzi in config.yaml.']
    (cartella / 'report.md').write_text('\n'.join(righe) + '\n', encoding='utf-8')


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--providers', default='openai,anthropic')
    parser.add_argument('--repeats', type=int, default=5)
    parser.add_argument('--scenario', type=Path, default=Path(__file__).with_name('scenario.yaml'))
    parser.add_argument('--turni', type=int, help='esegue solo i primi N turni')
    argomenti = parser.parse_args()
    turni = yaml.safe_load(argomenti.scenario.read_text(encoding='utf-8'))['turni'][:argomenti.turni]
    prezzi = (yaml.safe_load((RADICE / 'files/config.yaml').read_text(encoding='utf-8')) or {}).get('prezzi', {})
    cartella = RADICE / 'out' / 'test8' / time.strftime('%Y%m%d-%H%M%S')
    cartella.mkdir(parents=True)
    modelli, riepiloghi, tutti = {}, {}, []
    for provider in argomenti.providers.split(','):
        modello, chiama = crea_chiamata(provider)
        modelli[provider], hash_finali, record_provider = modello, [], []
        for ripetizione in range(1, argomenti.repeats + 1):
            print(f'{provider} — ripetizione {ripetizione}/{argomenti.repeats}', flush=True)
            record, hash_finale = esegui_scenario(chiama, turni)
            hash_finali.append(hash_finale)
            for r in record:
                r.update(provider=provider, modello=modello, ripetizione=ripetizione)
            record_provider += record
        riepiloghi[provider] = riepilogo(record_provider, hash_finali, prezzi.get(provider))
        tutti += record_provider
    scrivi_report(cartella, modelli, riepiloghi, tutti)
    print(f'Report: {cartella / "report.md"}')


if __name__ == '__main__':
    main()
