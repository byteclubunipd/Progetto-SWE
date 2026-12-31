"""Card mappa in POST /db/widget-data: punti con coordinate, valore per cliente, clienti esclusi."""
import sys
from pathlib import Path

import duckdb
import pytest
from fastapi.testclient import TestClient

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import app as modulo
import dashboard_v2 as v2
import mappa

client = TestClient(modulo.app)

COLONNE = ['ven_lordo', 'ven_incondizionato', 'ven_offerta', 'ven_canvass', 'ven_finanziari',
           'res_lordo', 'res_incondizionato', 'res_offerta', 'res_canvass', 'res_finanziari',
           'costo_medio', 'ven_quantita_pe', 'res_quantita_pe', 'oma_quantita_pe']


@pytest.fixture
def database(monkeypatch, tmp_path):
    """Tre clienti: Torino e Bari con coordinate, il terzo senza (0, 0).

    Gennaio 2025: Torino consegna 100 fatturati a Bari (intestatario), Bari consegna 50 a sé stesso,
    il cliente senza coordinate riceve 50. Febbraio 2025: solo Torino, 30.
    """
    percorso = tmp_path / 'm.duckdb'
    con = duckdb.connect(str(percorso))
    con.execute('CREATE SCHEMA dwh')
    con.execute('CREATE TABLE dwh.dim_calendario_custom (id INTEGER, anno SMALLINT, mese SMALLINT)')
    con.execute('CREATE TABLE dwh.dim_tabprov (sk_id INTEGER, cod_prov VARCHAR, des_prov VARCHAR)')
    con.execute('CREATE TABLE dwh.dim_anacli (sk_id INTEGER, rag_soc VARCHAR, sk_id_provincia INTEGER, '
                'latitudine DOUBLE, longitudine DOUBLE)')
    con.execute('CREATE TABLE dwh.fact_fatturato (id_anno_mese INTEGER, sk_id_punto_consegna INTEGER, '
                'sk_id_intestatario INTEGER, ' + ', '.join(c + ' DOUBLE' for c in COLONNE) + ')')
    con.executemany('INSERT INTO dwh.dim_calendario_custom VALUES (?, ?, ?)', [(1, 2025, 1), (2, 2025, 2)])
    con.executemany('INSERT INTO dwh.dim_tabprov VALUES (?, ?, ?)', [(1, 'TO', 'TORINO'), (2, 'BA', 'BARI'), (3, 'ZZ', 'N/D')])
    con.executemany('INSERT INTO dwh.dim_anacli VALUES (?, ?, ?, ?, ?)', [
        (10, 'Cliente Torino', 1, 45.07, 7.69), (20, 'Cliente Bari', 2, 41.12, 16.87), (30, 'Senza posizione', 3, 0, 0)])
    for mese, consegna, intestatario, lordo in [(1, 10, 20, 100), (1, 20, 20, 50), (1, 30, 30, 50), (2, 10, 10, 30)]:
        valori = dict.fromkeys(COLONNE, 0) | {'ven_lordo': lordo, 'ven_quantita_pe': lordo / 10}
        con.execute(f'INSERT INTO dwh.fact_fatturato VALUES (?, ?, ?, {", ".join("?" for _ in COLONNE)})',
                    [mese, consegna, intestatario, *[valori[c] for c in COLONNE]])
    con.close()
    monkeypatch.setattr(modulo, 'DATABASE', percorso)


def chiedi(**campi):
    risposta = client.post('/db/widget-data', json={'id': 'm', 'tipo': 'map', 'titolo': 'M', **campi})
    assert risposta.status_code == 200, risposta.text
    return risposta.json()


def test_punti_con_valore_ed_esclusi_senza_coordinate(database):
    mappa_ = chiedi(periodo={'da': '2025-01', 'a': '2025-02'})
    assert [(p['nome'], p['provincia'], p['valore']) for p in mappa_['punti']] == [
        ('Cliente Torino', 'TO', 130.0), ('Cliente Bari', 'BA', 50.0)]
    assert mappa_['punti'][0]['lat'] == 45.07 and mappa_['punti'][0]['lon'] == 7.69
    # 50 su 230 viene dal cliente senza coordinate.
    assert mappa_['esclusi'] == {'punti': 1, 'valore': 50.0, 'quota_percentuale': 21.7}
    assert (mappa_['luogo'], mappa_['unita']) == ('punto_consegna', 'EUR')


def test_luogo_intestatario(database):
    punti = chiedi(periodo={'da': '2025-01', 'a': '2025-01'}, luogo='intestatario')['punti']
    assert [(p['nome'], p['valore']) for p in punti] == [('Cliente Bari', 150.0)]


def test_periodo_troncato_all_ultimo_mese_con_dati(database):
    mappa_ = chiedi(periodo={'da': '2025-02', 'a': '2025-12'})
    assert mappa_['periodo'] == {'da': '2025-02', 'a': '2025-02'}
    assert [p['valore'] for p in mappa_['punti']] == [30.0] and mappa_['esclusi']['punti'] == 0


def test_periodo_tutto_dopo_i_dati_non_si_inverte(database):
    # I dati finiscono a febbraio 2025: la risposta non deve dire "da giugno a febbraio".
    mappa_ = chiedi(periodo={'da': '2025-06', 'a': '2025-09'})
    assert mappa_['periodo'] == {'da': '2025-06', 'a': '2025-06'}
    assert mappa_['punti'] == [] and mappa_['esclusi']['punti'] == 0


def test_indicatore_non_additivo_senza_quota_esclusi(database):
    mappa_ = chiedi(periodo={'da': '2025-01', 'a': '2025-02'}, misura='nr_intestatari')
    assert mappa_['unita'] == 'CONTEGGIO' and mappa_['esclusi'] == {'punti': 1, 'valore': None, 'quota_percentuale': None}


def test_periodo_senza_dati(database):
    mappa_ = chiedi(periodo={'da': '2024-01', 'a': '2024-12'})
    assert mappa_['punti'] == [] and mappa_['esclusi']['punti'] == 0


@pytest.mark.parametrize('campi', [
    dict(tipo='map', confronto='anno_precedente'),
    dict(tipo='map', luogo='magazzino'),
    dict(tipo='bar', dim_x='canale', luogo='intestatario'),
])
def test_richieste_non_valide(database, campi):
    corpo = {'id': 'm', 'titolo': 'M', **campi}
    assert client.post('/db/widget-data', json=corpo).status_code == 422


def test_assistente_continua_a_rifiutare_la_mappa():
    with pytest.raises(v2.ErroreOperazione, match='map non disponibile'):
        v2.applica_ops(v2.seed(), [v2.Operazione(op='aggiungi_widget', sezione_id='test-a', tipo='map', titolo='Mappa')])


@pytest.mark.parametrize('lat, lon, valide', [
    (45.0, 7.0, True), (0, 0, False), (None, 7.0, False), (95.0, 7.0, False), (45.0, 200.0, False), (-41.3, 174.8, True)])
def test_coordinate_valide(lat, lon, valide):
    assert mappa.coordinate_valide(lat, lon) is valide
