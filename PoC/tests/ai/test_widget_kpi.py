"""Calcolo della scheda KPI in POST /db/widget-data (criteri K2, K3, K4, K6, K13 del README)."""
import sys
from pathlib import Path

import duckdb
import pytest
from fastapi.testclient import TestClient

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import app as modulo
import kpi

client = TestClient(modulo.app)

COLONNE = ['ven_lordo', 'ven_incondizionato', 'ven_offerta', 'ven_canvass', 'ven_finanziari',
           'res_lordo', 'res_incondizionato', 'res_offerta', 'res_canvass', 'res_finanziari',
           'costo_medio', 'ven_quantita_pe', 'res_quantita_pe', 'oma_quantita_pe']


def mese_id(anno, mese):
    return anno * 100 + mese


@pytest.fixture
def database(monkeypatch, tmp_path):
    """Dati da gennaio 2024 a novembre 2025 (come il dataset reale, che finisce a novembre).

    Ogni mese ha una riga per il canale A: fatturato lordo 100 nel 2024 e 120 nel 2025,
    costo medio 30, peso 10 kg, intestatari 1 e 2, articoli 101 e 102 (più il 103 nel 2025). Febbraio 2025 non ha righe;
    a marzo 2024 c'è un reso che rende il fatturato netto negativo per quel mese.
    """
    percorso = tmp_path / 'k.duckdb'
    con = duckdb.connect(str(percorso))
    con.execute('CREATE SCHEMA dwh')
    con.execute('CREATE TABLE dwh.dim_calendario_custom (id INTEGER, anno SMALLINT, mese SMALLINT)')
    con.execute('CREATE TABLE dwh.dim_tabgen (sk_id INTEGER, tipo_tab VARCHAR, des_cod VARCHAR)')
    con.execute('CREATE TABLE dwh.fact_fatturato (id_anno_mese INTEGER, sk_id_canale INTEGER, '
                'sk_id_intestatario INTEGER, sk_id_articolo INTEGER, ' + ', '.join(c + ' DOUBLE' for c in COLONNE) + ')')
    con.execute("INSERT INTO dwh.dim_tabgen VALUES (10, 'CN', 'A')")
    for anno in (2024, 2025, 2026):
        for mese in range(1, 13):
            con.execute('INSERT INTO dwh.dim_calendario_custom VALUES (?, ?, ?)', [mese_id(anno, mese), anno, mese])
    for anno, lordo in ((2024, 100), (2025, 120)):
        for mese in range(1, 13):
            if (anno, mese) == (2025, 2) or (anno == 2025 and mese == 12):
                continue
            valori = dict.fromkeys(COLONNE, 0)
            valori.update(ven_lordo=lordo, costo_medio=30, ven_quantita_pe=10)
            if (anno, mese) == (2024, 3):
                valori['res_lordo'] = 150  # netto del mese: 100 - 150 = -50
            for intestatario in (1, 2):
                if intestatario == 2:
                    valori = dict.fromkeys(COLONNE, 0)
                # Articolo 101 per l'intestatario 1 e 102 per il 2; nel 2025 l'intestatario 2 compra anche il 103.
                articoli = (100 + intestatario,) + ((103,) if (anno, intestatario) == (2025, 2) else ())
                for articolo in articoli:
                    con.execute(f'INSERT INTO dwh.fact_fatturato VALUES (?, 10, ?, ?, {", ".join("?" for _ in COLONNE)})',
                                [mese_id(anno, mese), intestatario, articolo, *[valori[c] for c in COLONNE]])
    con.close()
    monkeypatch.setattr(modulo, 'DATABASE', percorso)


def chiedi(**campi):
    risposta = client.post('/db/widget-data', json={'id': 'k', 'tipo': 'kpi', 'titolo': 'K', **campi})
    assert risposta.status_code == 200, risposta.text
    return risposta.json()


def test_k2_valore_uguale_al_totale_degli_altri_widget(database):
    scheda = chiedi(periodo={'da': '2024-01', 'a': '2024-12'})
    barre = client.post('/db/widget-data', json={'id': 'b', 'tipo': 'bar', 'titolo': 'B', 'dim_x': 'canale',
                                                  'periodo': {'da': '2024-01', 'a': '2024-12'}}).json()
    assert scheda['valore'] == sum(r['fatturato_netto'] for r in barre['righe']) == 1200 - 150
    assert (scheda['unita'], scheda['decimali']) == ('EUR', 0)


def test_k3_variazione_e_stato_rispetto_all_anno_precedente(database):
    scheda = chiedi(periodo={'da': '2025-03', 'a': '2025-05'}, confronto='anno_precedente')
    assert scheda['valore'] == 360
    # AP: marzo 2024 (-50) + aprile e maggio 2024 (100 + 100) = 150
    assert scheda['confronto'] == {'periodo': {'da': '2024-03', 'a': '2024-05'}, 'valore': 150.0,
                                   'delta': 210.0, 'delta_percentuale': 140.0, 'stato': 'favorevole'}


def test_k4_periodo_oltre_i_dati_confrontato_a_parita_di_mesi(database):
    scheda = chiedi(periodo={'da': '2025-01', 'a': '2025-12'}, confronto='anno_precedente')
    assert scheda['periodo'] == {'da': '2025-01', 'a': '2025-11'}
    assert scheda['confronto']['periodo'] == {'da': '2024-01', 'a': '2024-11'}
    assert scheda['valore'] == 120 * 10
    assert scheda['confronto']['valore'] == 100 * 11 - 150


def test_k5_nessun_dato_e_null_anche_per_i_conteggi(database):
    for misura in kpi.CATALOGO:
        scheda = chiedi(misura=misura, periodo={'da': '2025-02', 'a': '2025-02'})
        assert scheda['valore'] is None, misura
    assert chiedi(periodo={'da': '2026-01', 'a': '2026-06'})['valore'] is None


def test_k6_ap_negativo_usa_il_valore_assoluto_e_ap_assente_non_da_percentuale(database):
    # Marzo 2025: AC 120, AP -50. (120 - (-50)) / |-50| = +340%, con stato favorevole (D78).
    negativo = chiedi(periodo={'da': '2025-03', 'a': '2025-03'}, confronto='anno_precedente')['confronto']
    assert negativo['valore'] == -50 and negativo['delta'] == 170
    assert negativo['delta_percentuale'] == pytest.approx(340.0) and negativo['stato'] == 'favorevole'
    assente = chiedi(periodo={'da': '2024-01', 'a': '2024-01'}, confronto='anno_precedente')
    assert assente['valore'] == 100  # il valore resta, il confronto no: gennaio 2023 non ha dati
    assert assente['confronto']['valore'] is None and assente['confronto']['stato'] is None


def test_percentuale_in_punti_e_conteggio_distinto(database):
    margine = chiedi(misura='margine_medio_perc', periodo={'da': '2025-01', 'a': '2025-01'}, confronto='anno_precedente')
    assert margine['unita'] == 'PERCENTUALE'
    assert margine['valore'] == pytest.approx(75.0)  # (120 - 30) / 120
    assert margine['confronto']['delta'] == pytest.approx(5.0)  # 2024: (100 - 30) / 100 = 70
    assert margine['confronto']['delta_percentuale'] is None and margine['confronto']['stato'] == 'favorevole'
    intestatari = chiedi(misura='nr_intestatari', periodo={'da': '2025-01', 'a': '2025-11'})
    assert intestatari['valore'] == 2  # conteggio distinto sul periodo, non somma dei mesi
    assert chiedi(misura='quantita_peso', periodo={'da': '2025-01', 'a': '2025-03'})['valore'] == 20


def test_numero_di_articoli_distinti_rfob4_16(database):
    articoli = chiedi(misura='nr_articoli', periodo={'da': '2025-01', 'a': '2025-11'}, confronto='anno_precedente')
    assert articoli['unita'] == 'CONTEGGIO' and articoli['valore'] == 3  # distinti sul periodo, non somma dei mesi
    assert articoli['confronto']['valore'] == 2 and articoli['confronto']['delta_percentuale'] == pytest.approx(50.0)
    assert chiedi(misura='nr_articoli', periodo={'da': '2025-02', 'a': '2025-02'})['valore'] is None


def test_stato_neutro_e_periodo_oltre_dodici_mesi(database):
    peso = chiedi(misura='quantita_peso', periodo={'da': '2025-01', 'a': '2025-01'}, confronto='anno_precedente')
    assert peso['confronto']['stato'] == 'neutro'
    lungo = chiedi(periodo={'da': '2024-01', 'a': '2025-06'}, confronto='anno_precedente')['confronto']
    assert lungo == {'periodo': None, 'valore': None, 'delta': None, 'delta_percentuale': None, 'stato': None}


def test_trend_dell_anno_precedente_allineato_per_mese(database):
    scheda = chiedi(periodo={'da': '2025-01', 'a': '2025-03'}, confronto='anno_precedente', trend=True)
    assert [m['mese'] for m in scheda['confronto']['trend']] == ['2024-01', '2024-02', '2024-03']
    assert [m['valore'] for m in scheda['confronto']['trend']] == [100.0, 100.0, -50.0]
    assert len(scheda['trend']) == len(scheda['confronto']['trend'])
    # Variazione del singolo mese: gennaio 120 contro 100; febbraio 2025 senza dati; marzo con AP negativo.
    assert scheda['trend'][0]['confronto'] == {'delta': 20.0, 'delta_percentuale': 20.0, 'stato': 'favorevole'}
    assert scheda['trend'][1]['confronto'] == {'delta': None, 'delta_percentuale': None, 'stato': None}
    assert scheda['trend'][2]['confronto'] == {'delta': 170.0, 'delta_percentuale': 340.0, 'stato': 'favorevole'}
    solo_confronto = chiedi(periodo={'da': '2025-01', 'a': '2025-03'}, confronto='anno_precedente')
    assert 'trend' not in solo_confronto['confronto']


def test_k7_trend_con_mesi_vuoti(database):
    scheda = chiedi(periodo={'da': '2025-01', 'a': '2025-12'}, trend=True)
    mesi = scheda['trend']
    assert [m['mese'] for m in mesi][:3] == ['2025-01', '2025-02', '2025-03'] and len(mesi) == 11
    assert mesi[1]['valore'] is None and mesi[0]['valore'] == 120.0


def test_campi_facoltativi_assenti_se_non_richiesti(database):
    scheda = chiedi(anni=[2024, 2024])
    assert 'confronto' not in scheda and 'trend' not in scheda and scheda['periodo'] == {'da': '2024-01', 'a': '2024-12'}


@pytest.mark.parametrize('campi', [
    dict(periodo={'da': '2025-13', 'a': '2025-12'}),
    dict(periodo={'da': '2025-05', 'a': '2025-01'}),
    dict(anni=[2025, 2025], periodo={'da': '2025-01', 'a': '2025-02'}),
    dict(tipo='bar', dim_x='canale', misura='margine_medio_perc'),
    dict(tipo='bar', dim_x='canale', confronto='anno_precedente'),
])
def test_richieste_non_valide(database, campi):
    corpo = {'id': 'k', 'tipo': 'kpi', 'titolo': 'K', **campi}
    assert client.post('/db/widget-data', json=corpo).status_code == 422


def pivot(**campi):
    corpo = {'id': 'p', 'tipo': 'pivot', 'titolo': 'P', 'righe': ['canale'], 'colonne': ['anno'], **campi}
    return client.post('/db/widget-data', json=corpo)


def test_pivot_con_periodo_per_mese(database):
    # Da novembre 2024 a gennaio 2025: 100 + 100 nel 2024, 120 nel 2025.
    righe = pivot(periodo={'da': '2024-11', 'a': '2025-01'}).json()['rows']
    assert righe == [{'canale': 'A', '2024': 200.0, '2025': 120.0, 'totale': 320.0}]


def test_pivot_con_anni_come_prima(database):
    # Retrocompatibilità: anni e periodo sugli stessi anni interi danno lo stesso risultato.
    con_anni = pivot(anni=[2024, 2025]).json()
    con_periodo = pivot(periodo={'da': '2024-01', 'a': '2025-12'}).json()
    assert con_anni == con_periodo
    assert con_anni['rows'][0]['2024'] == 1050.0  # 12 mesi da 100, meno il reso di marzo (150)


def test_pivot_senza_anni_ne_periodo_rifiutata(database):
    assert pivot().status_code == 422


def test_scheda_creata_dall_assistente_funziona_con_il_backend(database):
    # La card prodotta da un'operazione dell'assistente è accettata e calcolata da widget-data.
    import dashboard_v2 as v2
    operazione = v2.Operazione(op='aggiungi_widget', sezione_id='test-a', tipo='kpi', titolo='Margine',
                               misura='margine_medio_perc', confronto='anno_precedente', trend=True,
                               periodo={'da': '2025-01', 'a': '2025-03'})
    stato, _ = v2.applica_ops(v2.seed(), [operazione])
    widget = next(s for s in stato.sezioni if s.id == 'test-a').widget[0]
    scheda = client.post('/db/widget-data', json=widget.model_dump(mode='json', exclude_none=True)).json()
    assert scheda['misura'] == 'margine_medio_perc' and scheda['confronto']['delta'] is not None
    assert len(scheda['trend']) == 3


def test_k13_gauge_senza_dati_restituisce_null(database):
    gauge = client.post('/db/widget-data', json={'id': 'g', 'tipo': 'gauge', 'titolo': 'G', 'target': 500,
                                                  'periodo': {'da': '2025-02', 'a': '2025-02'}}).json()
    assert gauge == {'tipo': 'gauge', 'valore': None, 'target': 500.0}


def test_mesi():
    assert kpi.sposta_mesi(202601, -12) == 202501
    assert kpi.sposta_mesi(202501, -1) == 202412
    assert kpi.sposta_mesi(202412, 1) == 202501
    assert kpi.numero_mesi(202501, 202512) == 12 and kpi.numero_mesi(202412, 202501) == 2
