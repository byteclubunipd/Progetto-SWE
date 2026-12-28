import duckdb
import pytest
from pydantic import ValidationError
from typing import get_args
from fastapi.testclient import TestClient
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(RADICE))
import ai_edit
import app as modulo
import dashboard_v2 as v2

client = TestClient(modulo.app)


def op(**campi):
    return v2.Operazione(**campi)


def aggiungi(stato, sezione='test-a', **campi):
    nuovo, esito = v2.applica_ops(stato, [op(op='aggiungi_widget', sezione_id=sezione, **campi)])
    return nuovo


def sez(stato, sid):
    return next(s for s in stato.sezioni if s.id == sid)


def test_seed_valido_e_senza_sovrapposizioni():
    stato = v2.seed()
    for s in stato.sezioni:
        v2.controlla_layout(s)
    assert {s.id for s in stato.sezioni} == {'acme', 'test-a', 'test-b'}


def test_aggiungi_ogni_tipo_supportato_e_layout_valido():
    stato = v2.seed()
    specifiche = [
        dict(tipo='kpi', titolo='Totale'), dict(tipo='bar', titolo='Barre', dim_x='canale'),
        dict(tipo='line', titolo='Linea', dim_x='anno'), dict(tipo='pie', titolo='Torta', dim_x='canale'),
        dict(tipo='gauge', titolo='Gauge', target=3e9), dict(tipo='table', titolo='Tab', righe=['canale'], limite=10),
        dict(tipo='pivot', titolo='Pivot', righe=['canale'], colonne=['anno'], anni=[2024, 2025]),
    ]
    for s in specifiche:
        stato = aggiungi(stato, dimensione='L', **s)
    a = sez(stato, 'test-a')
    assert len(a.widget) == 7
    v2.controlla_layout(a)
    assert all(w.layout.x + w.layout.w <= 12 for w in a.widget)


def test_mappa_non_disponibile():
    with pytest.raises(v2.ErroreOperazione, match='map non disponibile'):
        aggiungi(v2.seed(), tipo='map', titolo='Mappa')


def test_posizione_dopo_e_inizio():
    stato = aggiungi(v2.seed(), tipo='kpi', titolo='Kpi', dimensione='S')
    stato = aggiungi(stato, tipo='bar', titolo='Barre', dim_x='canale',
                     posizione=v2.Posizione(modo='dopo', riferimento='kpi'))
    stato = aggiungi(stato, tipo='pie', titolo='Torta', dim_x='canale', posizione=v2.Posizione(modo='inizio'))
    assert [w.id for w in sez(stato, 'test-a').widget] == ['torta', 'kpi', 'barre']


def test_tre_kpi_affiancati():
    stato = v2.seed()
    for i in range(3):
        stato = aggiungi(stato, 'test-b', tipo='kpi', titolo=f'Kpi {i}', dimensione='M')
    layout = [(w.layout.x, w.layout.y) for w in sez(stato, 'test-b').widget]
    assert layout == [(0, 0), (4, 0), (8, 0)]


def test_modifica_cambio_tipo_e_ridimensiona():
    stato = aggiungi(v2.seed(), tipo='bar', titolo='Barre', dim_x='canale')
    stato, _ = v2.applica_ops(stato, [op(op='modifica_widget', widget_id='barre', tipo='line', anni=[2025, 2025])])
    w = sez(stato, 'test-a').widget[0]
    assert (w.tipo, w.anni) == ('line', (2025, 2025))
    stato, _ = v2.applica_ops(stato, [op(op='ridimensiona_widget', widget_id='barre', dimensione='XL')])
    assert sez(stato, 'test-a').widget[0].layout.w == 12


def test_sposta_tra_sezioni_e_riordina_due_per_riga():
    stato = aggiungi(v2.seed(), tipo='gauge', titolo='Gauge', target=1e9)
    stato = aggiungi(stato, tipo='kpi', titolo='Kpi')
    stato, _ = v2.applica_ops(stato, [op(op='sposta_widget', widget_id='gauge', sezione_id='test-b')])
    assert [w.id for w in sez(stato, 'test-b').widget] == ['gauge']
    stato = aggiungi(stato, tipo='kpi', titolo='Altro kpi')
    stato, _ = v2.applica_ops(stato, [op(op='riordina_sezione', sezione_id='test-a', colonne_per_riga=2)])
    assert all(w.layout.w == 6 for w in sez(stato, 'test-a').widget)


def test_elimina_widget_e_sezione():
    stato = aggiungi(v2.seed(), tipo='kpi', titolo='Kpi')
    stato, _ = v2.applica_ops(stato, [op(op='elimina_widget', widget_id='kpi'), op(op='elimina_sezione', sezione_id='test-b')])
    assert not sez(stato, 'test-a').widget and all(s.id != 'test-b' for s in stato.sezioni)


@pytest.mark.parametrize('operazione', [
    dict(op='elimina_sezione', sezione_id='acme'),
    dict(op='elimina_widget', widget_id='barre-canali'),
    dict(op='aggiungi_widget', sezione_id='acme', tipo='kpi', titolo='X'),
    dict(op='sposta_widget', widget_id='barre-canali', sezione_id='test-a'),
    dict(op='rinomina_sezione', sezione_id='acme', titolo='Hack'),
])
def test_sezioni_protette_non_modificabili(operazione):
    with pytest.raises(v2.ErroreOperazione, match='protetta'):
        v2.applica_ops(v2.seed(), [op(**operazione)])


def test_sposta_verso_sezione_protetta_rifiutato():
    stato = aggiungi(v2.seed(), tipo='kpi', titolo='Kpi')
    with pytest.raises(v2.ErroreOperazione, match='protetta'):
        v2.applica_ops(stato, [op(op='sposta_widget', widget_id='kpi', sezione_id='acme')])


def test_atomicita_se_una_operazione_fallisce_non_cambia_nulla():
    stato = v2.seed()
    prima = v2.hash_stato(stato)
    with pytest.raises(v2.ErroreOperazione):
        v2.applica_ops(stato, [op(op='aggiungi_widget', sezione_id='test-a', tipo='kpi', titolo='Ok'),
                               op(op='aggiungi_widget', sezione_id='test-a', tipo='gauge', titolo='Senza target')])
    assert v2.hash_stato(stato) == prima


def test_rifiuta_e_chiarimento_non_cambiano_lo_stato():
    stato = v2.seed()
    for o in (op(op='rifiuta', motivo='no'), op(op='chiarimento', domanda='quale?')):
        nuovo, esito = v2.applica_ops(stato, [o, op(op='elimina_sezione', sezione_id='test-a')])
        assert v2.hash_stato(nuovo) == v2.hash_stato(stato) and esito


def test_stato_client_con_sezione_protetta_alterata_rifiutato():
    stato = v2.seed()
    stato.sezioni[0].widget.clear()
    with pytest.raises(v2.ErroreOperazione, match='protetta'):
        v2.verifica_stato_cliente(stato)


def test_schema_strict_per_i_provider():
    schema = ai_edit.schema_operazioni()
    assert schema['additionalProperties'] is False
    op_schema = schema['$defs']['Operazione']
    assert op_schema['additionalProperties'] is False and set(op_schema['required']) == set(op_schema['properties'])
    assert 'default' not in str(schema)


def test_schema_conosce_i_campi_della_scheda_kpi():
    schema = ai_edit.schema_operazioni()
    campi = schema['$defs']['Operazione']['properties']
    assert {'periodo', 'confronto', 'trend', 'misura'} <= set(campi)
    misure = next(x for x in campi['misura']['anyOf'] if 'enum' in x)['enum']
    assert set(misure) == set(get_args(v2.Misura))
    periodo = schema['$defs']['Periodo']
    assert periodo['additionalProperties'] is False and set(periodo['required']) == {'da', 'a'}


def test_prompt_elenca_tutte_le_misure_del_catalogo():
    system = ai_edit.costruisci_system(v2.seed())
    assert {'fatturato_netto', *ai_edit.MISURE_KPI} == set(get_args(v2.Misura))
    for misura in get_args(v2.Misura):
        assert misura in system
    assert 'anno_precedente' in system and 'AAAA-MM' in system


def test_aggiungi_kpi_con_misura_periodo_confronto_e_trend():
    stato = aggiungi(v2.seed(), tipo='kpi', titolo='Margine', misura='margine_medio_perc', confronto='anno_precedente',
                     trend=True, periodo={'da': '2026-01', 'a': '2026-10'})
    w = sez(stato, 'test-a').widget[0]
    assert (w.misura, w.confronto, w.trend) == ('margine_medio_perc', 'anno_precedente', True)
    assert w.periodo.model_dump() == {'da': '2026-01', 'a': '2026-10'} and w.anni is None


def test_modifica_periodo_sostituisce_anni_e_viceversa():
    stato = aggiungi(v2.seed(), tipo='pivot', titolo='P', righe=['canale'], anni=[2024, 2025])
    stato, _ = v2.applica_ops(stato, [op(op='modifica_widget', widget_id='p', periodo={'da': '2025-03', 'a': '2025-06'})])
    w = sez(stato, 'test-a').widget[0]
    assert w.anni is None and w.periodo.da == '2025-03'
    stato, _ = v2.applica_ops(stato, [op(op='modifica_widget', widget_id='p', anni=[2025, 2025])])
    w = sez(stato, 'test-a').widget[0]
    assert w.periodo is None and w.anni == (2025, 2025)


def test_cambio_tipo_da_kpi_toglie_i_campi_solo_kpi():
    stato = aggiungi(v2.seed(), tipo='kpi', titolo='K', misura='nr_intestatari', confronto='anno_precedente', trend=True)
    stato, _ = v2.applica_ops(stato, [op(op='modifica_widget', widget_id='k', tipo='bar', dim_x='canale')])
    w = sez(stato, 'test-a').widget[0]
    assert (w.tipo, w.misura, w.confronto, w.trend) == ('bar', 'fatturato_netto', None, None)


@pytest.mark.parametrize('campi, messaggio', [
    (dict(tipo='bar', titolo='B', dim_x='canale', confronto='anno_precedente'), 'solo per kpi'),
    (dict(tipo='line', titolo='L', dim_x='anno', misura='quantita_peso'), 'solo per kpi'),
    (dict(tipo='kpi', titolo='K', anni=[2025, 2025], periodo={'da': '2025-01', 'a': '2025-02'}), 'non entrambi'),
])
def test_operazioni_non_valide_sui_nuovi_campi(campi, messaggio):
    with pytest.raises(v2.ErroreOperazione, match=messaggio):
        aggiungi(v2.seed(), **campi)


def test_periodo_non_valido_rifiutato_dallo_schema():
    with pytest.raises(ValidationError):
        op(op='aggiungi_widget', sezione_id='test-a', tipo='kpi', titolo='K', periodo={'da': '2025-13', 'a': '2025-12'})


def test_retry_corregge_una_risposta_non_valida():
    chiamate = []

    def finta(system, utente):
        chiamate.append(utente)
        if len(chiamate) == 1:
            return {'operazioni': [{'op': 'aggiungi_widget', 'sezione_id': 'test-a', 'tipo': 'gauge', 'titolo': 'G'}]}, {'input': 5, 'output': 5}
        return {'operazioni': [{'op': 'aggiungi_widget', 'sezione_id': 'test-a', 'tipo': 'gauge', 'titolo': 'G', 'target': 1e9}]}, {'input': 5, 'output': 5}

    esito = ai_edit.esegui_modifica(finta, 'aggiungi una gauge', v2.seed())
    assert esito['ok'] and esito['retries'] == 1 and 'target' in chiamate[1]
    assert esito['usage'] == {'input': 10, 'output': 10}


def test_fallimento_dopo_il_retry_lascia_lo_stato_invariato():
    stato = v2.seed()
    esito = ai_edit.esegui_modifica(lambda s, u: ({'operazioni': [{'op': 'elimina_sezione', 'sezione_id': 'acme'}]}, {'input': 1, 'output': 1}), 'cancella acme', stato)
    assert not esito['ok'] and esito['stato_nuovo'] is stato and any('protetta' in e for e in esito['errori'])


def test_endpoint_ai_edit_con_provider_finto(monkeypatch):
    monkeypatch.setattr(modulo, 'chiamata_provider', lambda p: (lambda s, u: (
        {'operazioni': [{'op': 'aggiungi_widget', 'sezione_id': 'test-a', 'tipo': 'kpi', 'titolo': 'Totale'}]}, {'input': 1, 'output': 1})))
    modulo._richieste_ai.clear()
    r = client.post('/ai/edit', json={'provider': 'openai', 'prompt': 'aggiungi un kpi'})
    assert r.status_code == 200 and r.json()['ok']
    assert r.json()['stato_nuovo']['sezioni'][1]['widget'][0]['id'] == 'totale'


def test_endpoint_rifiuta_stato_con_protetta_alterata():
    modulo._richieste_ai.clear()
    stato = v2.seed().model_dump(mode='json', exclude_none=True)
    stato['sezioni'][0]['widget'] = []
    assert client.post('/ai/edit', json={'provider': 'openai', 'prompt': 'x', 'stato': stato}).status_code == 422


def test_rate_limit(monkeypatch):
    monkeypatch.setattr(modulo, 'LIMITE_RICHIESTE_AI', 2)
    modulo._richieste_ai.clear()
    monkeypatch.setattr(modulo, 'chiamata_provider', lambda p: (lambda s, u: ({'operazioni': [{'op': 'rifiuta', 'motivo': 'x'}]}, {'input': 1, 'output': 1})))
    codici = [client.post('/ai/edit', json={'provider': 'openai', 'prompt': 'x'}).status_code for _ in range(3)]
    assert codici == [200, 200, 429]


@pytest.fixture
def database(monkeypatch, tmp_path):
    percorso = tmp_path / 'w.duckdb'
    con = duckdb.connect(str(percorso))
    con.execute('CREATE SCHEMA dwh')
    con.execute('CREATE TABLE dwh.dim_calendario_custom (id INTEGER, anno INTEGER, mese INTEGER)')
    con.execute('CREATE TABLE dwh.dim_tabgen (sk_id INTEGER, tipo_tab VARCHAR, des_cod VARCHAR)')
    colonne = ['ven_lordo', 'ven_incondizionato', 'ven_offerta', 'ven_canvass', 'ven_finanziari',
               'res_lordo', 'res_incondizionato', 'res_offerta', 'res_canvass', 'res_finanziari']
    con.execute(f"CREATE TABLE dwh.fact_fatturato (id_anno_mese INTEGER, sk_id_canale INTEGER, {', '.join(c + ' DOUBLE' for c in colonne)})")
    con.executemany('INSERT INTO dwh.dim_calendario_custom VALUES (?, ?, ?)', [(1, 2024, 3), (2, 2025, 3)])
    con.executemany('INSERT INTO dwh.dim_tabgen VALUES (?, ?, ?)', [(10, 'CN', 'A'), (20, 'CN', 'B')])
    for ym, ch, lordo in [(1, 10, 100), (2, 10, 200), (2, 20, 50)]:
        con.execute('INSERT INTO dwh.fact_fatturato VALUES (?, ?, ?, ' + ', '.join('0' for _ in range(9)) + ')', [ym, ch, lordo])
    con.close()
    monkeypatch.setattr(modulo, 'DATABASE', percorso)


@pytest.mark.parametrize('widget, atteso', [
    (dict(tipo='kpi', titolo='K', anni=[2025, 2025]), {'valore': 250.0}),
    (dict(tipo='gauge', titolo='G', target=500, anni=[2025, 2025]), {'valore': 250.0, 'target': 500.0}),
])
def test_widget_data_kpi_e_gauge(database, widget, atteso):
    r = client.post('/db/widget-data', json={'id': 'w', **widget})
    assert r.status_code == 200 and atteso.items() <= r.json().items()


def test_widget_data_grafico_tabella_e_pivot(database):
    barre = client.post('/db/widget-data', json={'id': 'w', 'tipo': 'bar', 'titolo': 'B', 'dim_x': 'canale', 'anni': [2025, 2025]}).json()
    assert barre['righe'] == [{'canale': 'A', 'fatturato_netto': 200.0}, {'canale': 'B', 'fatturato_netto': 50.0}]
    tab = client.post('/db/widget-data', json={'id': 'w', 'tipo': 'table', 'titolo': 'T', 'righe': ['canale'], 'ordinamento': 'asc', 'limite': 1}).json()
    assert tab['righe'] == [{'canale': 'B', 'fatturato_netto': 50.0}]
    pivot = client.post('/db/widget-data', json={'id': 'w', 'tipo': 'pivot', 'titolo': 'P', 'righe': ['canale'], 'colonne': ['anno'], 'anni': [2024, 2025]}).json()
    assert pivot['rows'][0] == {'canale': 'A', '2024': 100.0, '2025': 200.0, 'totale': 300.0}


def test_widget_data_mappa_con_campi_non_validi_rifiutata(database):
    # La mappa è disponibile in widget-data (tests/ai/test_widget_mappa.py), ma confronto e trend restano solo per kpi.
    assert client.post('/db/widget-data', json={'id': 'w', 'tipo': 'map', 'titolo': 'M', 'trend': True}).status_code == 422
