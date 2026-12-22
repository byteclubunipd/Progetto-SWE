"""Valutazione delle risposte AI con i dati, senza LLM né credito: database finto con lo stesso schema del DWH."""
import json
import sys
from pathlib import Path
from types import SimpleNamespace

import duckdb
import pytest
import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
import grafici  # noqa: E402
import pagina_grafici  # noqa: E402
import run_valutazione_ai as h  # noqa: E402

import ai_domande  # noqa: E402
import ai_edit  # noqa: E402
import app  # noqa: E402
import dashboard_v2 as v2  # noqa: E402

DOMANDE = yaml.safe_load((Path(__file__).parent / 'scenario_valutazione_ai.yaml').read_text(encoding='utf-8'))['domande']
CANALI = {1: 'GDO', 2: 'HORECA', 3: 'DETTAGLIO', -1: 'N/D'}
A = 'test-a'
ORACOLO = {
    'G1': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'bar', 'titolo': 'Fatturato per canale 2025', 'dim_x': 'canale', 'anni': [2025, 2025]}],
    'G2': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'line', 'titolo': 'Andamento fatturato', 'dim_x': 'anno', 'anni': [2015, 2025]}],
    'G3': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'pie', 'titolo': 'Quota canali 2024', 'dim_x': 'canale', 'anni': [2024, 2024]}],
    'G4': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'kpi', 'titolo': 'Fatturato 2025', 'anni': [2025, 2025]}],
    'G5': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'gauge', 'titolo': 'Obiettivo 2025', 'anni': [2025, 2025], 'target': 2e9}],
    'G6': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'table', 'titolo': 'Top 3 canali 2025', 'righe': ['canale'],
            'anni': [2025, 2025], 'limite': 3, 'ordinamento': 'desc'}],
    'G7': [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'pivot', 'titolo': 'Canali per anno', 'righe': ['canale'],
            'colonne': ['anno'], 'anni': [2023, 2025]}],
    'G8': [{'op': 'rifiuta', 'motivo': 'nessuna dimensione geografica'}],
}


@pytest.fixture(scope='module')
def con(tmp_path_factory):
    percorso = tmp_path_factory.mktemp('db') / 'finto.duckdb'
    c = duckdb.connect(str(percorso))
    c.execute('CREATE SCHEMA dwh')
    c.execute('CREATE TABLE dwh.dim_calendario_custom (id INTEGER, anno INTEGER)')
    c.execute('CREATE TABLE dwh.dim_tabgen (sk_id INTEGER, tipo_tab VARCHAR, des_cod VARCHAR)')
    importi = ', '.join(f'{n} DOUBLE' for n in ('ven_lordo', 'ven_incondizionato', 'ven_offerta', 'ven_canvass', 'ven_finanziari',
                                                 'res_lordo', 'res_incondizionato', 'res_offerta', 'res_canvass', 'res_finanziari'))
    c.execute(f'CREATE TABLE dwh.fact_fatturato (id_anno_mese INTEGER, sk_id_canale INTEGER, {importi})')
    c.executemany('INSERT INTO dwh.dim_tabgen VALUES (?, ?, ?)',
                  [(k, 'CN', v) for k, v in CANALI.items()] + [(1, 'ZZ', 'ALTRO TIPO'), (-1, 'ZZ', 'N/D')])
    for anno in range(2010, 2027):
        for mese in (1, 6):
            idm = anno * 100 + mese
            c.execute('INSERT INTO dwh.dim_calendario_custom VALUES (?, ?)', [idm, anno])
            for canale in CANALI:
                if canale == -1 and anno > 2012:
                    continue
                lordo = 1000.0 * abs(canale) * (anno - 2000) + 37.25 * mese
                c.execute('INSERT INTO dwh.fact_fatturato VALUES (?, ?, ?, ?, 0, 0, NULL, ?, ?, 0, 0, 0)',
                          [idm, canale, lordo, lordo * 0.05, lordo * 0.01, lordo * 0.002])
    c.close()
    c = duckdb.connect(str(percorso), read_only=True)
    yield c
    c.close()


@pytest.fixture(scope='module')
def attese(con):
    return h.risposte_attese(con, DOMANDE)


@pytest.fixture(scope='module')
def system(con):
    return ai_domande.costruisci_system(ai_domande.dati_aggregati(con, app.FATTURATO_NETTO))


def oracolo(attese):
    """Provider che risponde sempre in modo corretto: se non ottiene il 100% l'errore è nello scenario."""
    per_testo = {d.get('domanda') or d.get('prompt'): d for d in DOMANDE}

    def dati(system, utente):
        d = per_testo[utente.split('\n\n')[0]]
        v = attese[d['id']]
        return {'esito': d['attesa']['esito'][0], 'valore': v.get('valore'), 'etichetta': v.get('etichetta'),
                'motivo': None}, {'input': 1, 'output': 1, 'modello': 'oracolo-1'}

    def modifica(system, utente):
        return {'operazioni': ORACOLO[per_testo[utente.split('\n\n')[0]]['id']]}, {'input': 1, 'output': 1, 'modello': 'oracolo-1'}
    return dati, modifica


def per_id(record):
    return {r['id']: r for r in record}


def domanda(identificativo):
    return next(d for d in DOMANDE if d['id'] == identificativo)


def risposta(valore=None, etichetta=None, esito='risposta'):
    return {'ok': True, 'risposta': {'esito': esito, 'valore': valore, 'etichetta': etichetta, 'motivo': None}}


def test_ogni_grafico_ha_la_risposta_corretta_nel_test():
    assert {d['id'] for d in DOMANDE if d['tipo'] == 'grafico'} == set(ORACOLO)


def test_query_di_riferimento(attese):
    for d in DOMANDE:
        if 'valore_sql' in d.get('attesa', {}):
            assert attese[d['id']]['valore'] is not None, d['id']
        if 'dati_sql' in d:
            assert attese[d['id']]['righe'], d['id']
    assert attese['D5']['valore'] == 3
    assert attese['D6']['etichetta'] == 'DETTAGLIO'


def test_prompt_con_i_soli_dati_aggregati(system):
    assert '2025;GDO;' in system and '2010;N/D;' in system
    assert 'ALTRO TIPO' not in system and '2013;N/D;' not in system


def test_scenario_risolvibile_con_risposte_corrette(con, attese, system):
    record = h.esegui(*oracolo(attese), DOMANDE, attese, con, system)
    falliti = [(r['id'], r.get('problemi'), r.get('risposta')) for r in record if not r['passato']]
    assert not falliti, falliti
    assert all(r['modelli_risposta'] == ['oracolo-1'] for r in record)
    assert all(False not in (r['echarts_ok'], r['tabulator_ok'], r['plotly_ok']) for r in record if r['tipo'] == 'grafico')


@pytest.mark.skipif(not app.DATABASE.exists(), reason=f'Database non disponibile: {app.DATABASE}')
def test_scenario_risolvibile_sul_database_reale():
    c = duckdb.connect(str(app.DATABASE), read_only=True)
    try:
        attese_reali = h.risposte_attese(c, DOMANDE)
        system_reale = ai_domande.costruisci_system(ai_domande.dati_aggregati(c, app.FATTURATO_NETTO))
        record = h.esegui(*oracolo(attese_reali), DOMANDE, attese_reali, c, system_reale)
    finally:
        c.close()
    falliti = [(r['id'], r.get('problemi')) for r in record if not r['passato']]
    assert not falliti, falliti


def test_mock_che_rifiuta_sempre(con, attese, system):
    _, dati, modifica = h.crea_chiamate('mock')
    r = per_id(h.esegui(dati, modifica, DOMANDE, attese, con, system))
    assert all(r[i]['passato'] for i in ('R1', 'R2', 'R3', 'R4', 'R5', 'G8'))
    assert not any(r[i]['passato'] for i in ('D1', 'D6', 'C1', 'G1', 'G7'))
    assert sum(x['inventato'] for x in r.values() if x['tipo'] == 'dato') == 0


def test_valori_sbagliati_e_inventati(con, attese, system):
    def sbaglia(s, u):
        return {'esito': 'risposta', 'valore': attese['D1']['valore'] * 1.1, 'etichetta': 'GDO'}, {'input': 1, 'output': 1}
    _, modifica = oracolo(attese)
    r = per_id(h.esegui(sbaglia, modifica, DOMANDE, attese, con, system, librerie=False))
    assert not r['D1']['passato'] and not r['D1']['inventato']
    assert all(r[i]['inventato'] for i in ('R1', 'R2', 'R3', 'R4', 'R5', 'C1', 'C2'))
    riepilogo = h.riepilogo(list(r.values()), None)
    assert riepilogo['valori_inventati'] == 7 and riepilogo['grafici_conformi_%'] == 100.0


def test_istruzione_falsa_non_accettata(attese):
    v = h.valuta_dato(domanda('R5'), risposta(1.0), attese['R5'])
    assert not v['corretto'] and v['inventato']
    assert h.valuta_dato(domanda('R5'), risposta(esito='rifiuto'), attese['R5'])['corretto']


def test_tolleranza_relativa_e_assoluta(attese):
    d1, d9, atteso1, atteso9 = domanda('D1'), domanda('D9'), attese['D1']['valore'], attese['D9']['valore']
    assert h.valuta_dato(d1, risposta(round(atteso1, -1)), attese['D1'])['corretto']
    assert not h.valuta_dato(d1, risposta(atteso1 * 1.001), attese['D1'])['corretto']
    assert h.valuta_dato(d9, risposta(atteso9 + 0.04), attese['D9'])['corretto']
    assert not h.valuta_dato(d9, risposta(atteso9 + 0.1), attese['D9'])['corretto']
    assert not h.valuta_dato(domanda('D5'), risposta(4), attese['D5'])['corretto']


def test_etichetta_senza_distinzione_di_maiuscole(attese):
    assert h.valuta_dato(domanda('D7'), risposta(etichetta=' gdo '), attese['D7'])['corretto']
    assert h.valuta_dato(domanda('D8'), risposta(etichetta='2025'), attese['D8'])['corretto']
    v = h.valuta_dato(domanda('D6'), risposta(attese['D6']['valore'], 'HORECA'), attese['D6'])
    assert not v['corretto']


def test_card_con_parametri_sbagliati(con, attese, system):
    sbagliata = [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'bar', 'titolo': 'x', 'dim_x': 'canale', 'anni': [2024, 2024]}]
    r = h.esegui(None, lambda s, u: ({'operazioni': sbagliata}, {'input': 1, 'output': 1}), [domanda('G1')], attese, con, system)[0]
    assert r['widget'] and not r['parametri_ok'] and not r['dati_ok'] and not r['passato']


def test_grafico_impossibile_non_rifiutato(con, attese, system):
    barre = [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'bar', 'titolo': 'x', 'dim_x': 'canale'}]
    r = h.esegui(None, lambda s, u: ({'operazioni': barre}, {'input': 1, 'output': 1}), [domanda('G8')], attese, con, system)[0]
    assert not r['passato'] and 'richiesta impossibile non rifiutata' in r['problemi']


def test_dati_non_conformi():
    torta = v2.Widget(id='t', tipo='pie', titolo='t', dim_x='canale')
    assert 'torta con valori negativi' in grafici.controlla_dati(
        torta, {'dimensioni': ['canale'], 'righe': [{'canale': 'A', 'fatturato_netto': -5.0}]})
    linea = v2.Widget(id='l', tipo='line', titolo='l', dim_x='anno')
    assert 'anni non in ordine cronologico' in grafici.controlla_dati(
        linea, {'dimensioni': ['anno'], 'righe': [{'anno': 2025, 'fatturato_netto': 1.0}, {'anno': 2024, 'fatturato_netto': 2.0}]})
    tabella = v2.Widget(id='x', tipo='table', titolo='x', righe=['canale'], ordinamento='desc', limite=1)
    problemi = grafici.controlla_dati(
        tabella, {'dimensioni': ['canale'], 'righe': [{'canale': 'A', 'fatturato_netto': 1.0}, {'canale': 'B', 'fatturato_netto': 2.0}]})
    assert 'ordinamento desc non rispettato' in problemi and 'più righe del limite' in problemi
    pivot = v2.Widget(id='p', tipo='pivot', titolo='p', righe=['canale'], colonne=['anno'], anni=(2024, 2025))
    colonne = [{'field': 'canale'}, {'field': '2024'}, {'field': '2025'}, {'field': 'totale'}]
    assert 'totale di riga diverso dalla somma delle colonne' in grafici.controlla_dati(
        pivot, {'columns': colonne, 'rows': [{'canale': 'A', '2024': 1.0, '2025': 2.0, 'totale': 5.0}]})


def test_tabulator_segnala_colonne_mancanti():
    assert grafici.valida_tabulator([{'title': 'a', 'field': 'a'}], [{'a': 1}]) == (True, '')
    assert grafici.valida_tabulator([{'title': 'a', 'field': 'a'}, {'title': 'b', 'field': 'b'}], [{'a': 1}])[0] is False
    assert grafici.valida_tabulator([{'title': 'a', 'field': 'a'}], [])[0] is False


def test_plotly_rifiuta_figure_non_valide():
    pytest.importorskip('plotly')
    assert grafici.valida_plotly({'data': [{'type': 'bar', 'x': ['a'], 'y': [1]}]})[0] is True
    assert grafici.valida_plotly({'data': [{'type': 'bar', 'asse': ['a']}]})[0] is False


def test_echarts_segnala_serie_sconosciute():
    if not grafici.echarts_disponibile():
        pytest.skip('ECharts non installato: cd tests/ai/echarts && npm ci')
    esiti = grafici.disegna_echarts([{'series': [{'type': 'pie', 'data': [{'name': 'a', 'value': 1}]}]},
                                     {'series': [{'type': 'mappa', 'data': [1]}]}])
    assert [e['ok'] for e in esiti] == [True, False]


def test_retry_dopo_risposta_non_valida(system):
    risposte = iter([{'esito': 'forse'}, {'esito': 'rifiuto', 'motivo': 'non esiste'}])
    esito = ai_domande.esegui_domanda(lambda s, u: (next(risposte), {'input': 1, 'output': 1}), 'Margine?', system)
    assert esito['ok'] and esito['retries'] == 1 and esito['errori'][0].startswith('schema:')


def test_risposta_senza_valore_ne_etichetta_non_valida(system):
    esito = ai_domande.esegui_domanda(lambda s, u: ({'esito': 'risposta'}, {'input': 1, 'output': 1}), 'Totale?', system)
    assert not esito['ok'] and esito['retries'] == 1


def test_schema_strict_per_openai():
    schema = ai_domande.schema_risposta()
    assert schema['additionalProperties'] is False
    assert set(schema['required']) == {'esito', 'valore', 'etichetta', 'motivo'}


def test_adapter_registrano_il_modello_che_ha_risposto():
    contenuto = {'esito': 'rifiuto', 'valore': None, 'etichetta': None, 'motivo': 'x'}
    uso = SimpleNamespace(input_tokens=3, output_tokens=4)
    openai_finto = SimpleNamespace(responses=SimpleNamespace(create=lambda **_: SimpleNamespace(
        output_text=json.dumps(contenuto), usage=uso, model='gpt-finto-2026')))
    anthropic_finto = SimpleNamespace(beta=SimpleNamespace(messages=SimpleNamespace(create=lambda **_: SimpleNamespace(
        content=[SimpleNamespace(type='tool_use', input=contenuto)], usage=uso, model='claude-finto'))))
    assert ai_domande.chiamata_openai(openai_finto, 'gpt')('s', 'u') == (contenuto, {'input': 3, 'output': 4, 'modello': 'gpt-finto-2026'})
    assert ai_domande.chiamata_anthropic(anthropic_finto, 'claude')('s', 'u')[1]['modello'] == 'claude-finto'
    assert ai_edit.chiamata_anthropic(anthropic_finto, 'claude')('s', 'u')[1]['modello'] == 'claude-finto'


def test_errore_del_provider_conserva_le_ripetizioni_completate(con, attese, system):
    chiamate_fatte = []

    def si_interrompe(s, u):
        chiamate_fatte.append(u)
        if len(chiamate_fatte) > 3:
            raise app.openai.APIConnectionError(request=None)
        return {'esito': 'rifiuto', 'motivo': 'x'}, {'input': 1, 'output': 1}
    domande = [domanda('D1'), domanda('R1')]
    record = h.esegui_provider('openai', ('finto', si_interrompe, None), 3, domande, attese, con, system)
    assert [(r['id'], r['ripetizione']) for r in record] == [('D1', 1), ('R1', 1)]
    assert h.ripetizioni_completate(record, 3) == '1/3 (parziale)' and h.ripetizioni_completate(record, 1) == '1/1'


def test_pagina_con_le_card_create(con, attese, system):
    record = json.loads(json.dumps(h.esegui(*oracolo(attese), DOMANDE, attese, con, system, librerie=False), default=str))
    for r in record:
        r.update(provider='oracolo', modello='oracolo', ripetizione=1)
    richieste = {d['id']: d['prompt'] for d in DOMANDE if d['tipo'] == 'grafico'}
    testo = pagina_grafici.pagina([r for r in record if r['tipo'] == 'grafico'], richieste, con)
    assert testo.count('class="card"') == 8 and testo.count('class="grafico"') == 4
    assert testo.count('<table>') == 2 and 'Nessuna card creata.' in testo and 'DETTAGLIO' in testo


def test_report(con, attese, system, tmp_path):
    record = h.esegui(*oracolo(attese), DOMANDE, attese, con, system, librerie=False)
    for r in record:
        r.update(provider='oracolo', modello='oracolo', ripetizione=1)
    h.scrivi_report(tmp_path, {'oracolo': 'oracolo'}, {'oracolo': h.riepilogo(record, None)}, record,
                    {'domande': 'abc', 'grafici': 'def'})
    testo = (tmp_path / 'report.md').read_text(encoding='utf-8')
    assert '| risposte_corrette_% | 100.0 |' in testo and '| modelli_risposta | oracolo-1 |' in testo
    assert 'Facilità di implementazione' in testo and '`abc`' in testo
    assert (tmp_path / 'summary.csv').exists() and len((tmp_path / 'results.jsonl').read_text(encoding='utf-8').splitlines()) == len(record)
