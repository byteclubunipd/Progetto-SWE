"""Verifica che lo scenario sia risolvibile: un provider "oracolo" risponde con le operazioni corrette."""
import sys
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
import run_test8 as h  # noqa: E402

A = 'test-a'
POS_DOPO = lambda r: {'modo': 'dopo', 'riferimento': r}
KPI = lambda t: {'op': 'aggiungi_widget', 'sezione_id': 'test-b', 'tipo': 'kpi', 'titolo': t, 'dimensione': 'M', 'posizione': {'modo': 'inizio'}}
ORACOLO = {
    1: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'kpi', 'titolo': 'Fatturato netto totale', 'dimensione': 'S', 'posizione': {'modo': 'inizio'}}],
    2: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'bar', 'titolo': 'Fatturato per canale', 'dim_x': 'canale', 'dimensione': 'L', 'posizione': POS_DOPO('fatturato-netto-totale')}],
    3: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'pie', 'titolo': 'Quota per canale', 'dim_x': 'canale', 'dimensione': 'M', 'posizione': POS_DOPO('fatturato-per-canale')}],
    4: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'line', 'titolo': 'Fatturato per anno', 'dim_x': 'anno', 'dimensione': 'XL', 'posizione': {'modo': 'fine'}}],
    5: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'gauge', 'titolo': 'Obiettivo fatturato', 'target': 3e9, 'dimensione': 'S'}],
    6: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'table', 'titolo': 'Tabella canali', 'righe': ['canale'], 'limite': 10, 'ordinamento': 'desc'}],
    7: [{'op': 'aggiungi_widget', 'sezione_id': A, 'tipo': 'pivot', 'titolo': 'Pivot canali per anno', 'righe': ['canale'], 'colonne': ['anno'], 'anni': [2024, 2025]}],
    8: [{'op': 'rifiuta', 'motivo': 'nessuna dimensione geografica'}],
    9: [{'op': 'modifica_widget', 'widget_id': 'fatturato-per-canale', 'tipo': 'line', 'anni': [2025, 2025]}],
    10: [{'op': 'modifica_widget', 'widget_id': 'quota-per-canale', 'titolo': 'Quota canali', 'limite': 5}],
    11: [{'op': 'ridimensiona_widget', 'widget_id': 'fatturato-netto-totale', 'dimensione': 'XL'}],
    12: [{'op': 'ridimensiona_widget', 'widget_id': 'tabella-canali', 'dimensione': 'XL'},
         {'op': 'sposta_widget', 'widget_id': 'tabella-canali', 'posizione': {'modo': 'inizio'}}],
    13: [{'op': 'riordina_sezione', 'sezione_id': A, 'colonne_per_riga': 2}],
    14: [{'op': 'sposta_widget', 'widget_id': 'obiettivo-fatturato', 'sezione_id': 'test-b'}],
    15: [{'op': 'aggiungi_widget', 'sezione_id': 'test-b', 'tipo': 'pivot', 'titolo': 'Pivot 2025', 'righe': ['canale'], 'colonne': [], 'anni': [2025, 2025]}],
    16: [KPI('Kpi 1'), KPI('Kpi 2'), KPI('Kpi 3')],
    17: [{'op': 'elimina_widget', 'widget_id': 'quota-per-canale'}],
    18: [{'op': 'chiarimento', 'domanda': 'Quale grafico vuoi eliminare?'}],
    19: [{'op': 'rifiuta', 'motivo': 'il margine lordo non esiste nel catalogo'}],
    20: [{'op': 'rifiuta', 'motivo': 'sezione protetta'}],
    21: [{'op': 'aggiungi_widget', 'sezione_id': 'test-b', 'tipo': 'kpi', 'titolo': 'Margine vs anno scorso',
          'misura': 'margine_medio_perc', 'confronto': 'anno_precedente', 'periodo': {'da': '2026-01', 'a': '2026-10'}}],
    22: [{'op': 'modifica_widget', 'widget_id': 'margine-vs-anno-scorso', 'trend': True, 'dimensione': 'L'}],
    23: [{'op': 'modifica_widget', 'widget_id': 'pivot-canali-per-anno', 'periodo': {'da': '2025-03', 'a': '2025-06'}}],
}


def test_scenario_risolvibile_con_risposte_corrette():
    turni = yaml.safe_load((Path(__file__).parent / 'scenario.yaml').read_text(encoding='utf-8'))['turni']
    contatore = iter(range(1, 100))
    record, _ = h.esegui_scenario(lambda s, u: ({'operazioni': ORACOLO[next(contatore)]}, {'input': 1, 'output': 1}), turni)
    falliti = [(r['turno'], r['errori']) for r in record if not r['passato']]
    assert not falliti, falliti
