import json
from types import SimpleNamespace
from pathlib import Path

import anthropic
import duckdb
import httpx2
import openai
import pytest
from fastapi.testclient import TestClient
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(RADICE))
import app as modulo

client = TestClient(modulo.app)
SPEC_PATH = Path(__file__).resolve().parents[2] / 'dashboard' / 'v2' / 'dashboard-spec.json'


def errore_http(classe, stato):
    risposta = httpx2.Response(stato, request=httpx2.Request('POST', 'https://api.example.com'))
    return classe('errore simulato', response=risposta, body=None)


class FintoAnthropic:
    def __init__(self, errore=None):
        def crea(**parametri):
            if errore:
                raise errore
            return SimpleNamespace(
                model=parametri['model'],
                content=[SimpleNamespace(type='text', text='funziona')],
                stop_reason='end_turn',
                usage=SimpleNamespace(input_tokens=10, output_tokens=2),
            )
        self.beta = SimpleNamespace(messages=SimpleNamespace(create=crea))
        self.models = SimpleNamespace(list=lambda **_: [SimpleNamespace(id='claude-opus-5-5')])


class FintoOpenAI:
    def __init__(self, errore=None):
        def crea(**parametri):
            if errore:
                raise errore
            return SimpleNamespace(
                model=parametri['model'],
                output_text='funziona',
                status='completed',
                usage=SimpleNamespace(input_tokens=10, output_tokens=2),
            )
        self.responses = SimpleNamespace(create=crea)
        self.models = SimpleNamespace(list=lambda: [SimpleNamespace(id='gpt-5-mini')])


@pytest.fixture
def chiavi(monkeypatch):
    monkeypatch.setenv('ANTHROPIC_API_KEY', 'chiave-finta')
    monkeypatch.setenv('OPENAI_API_KEY', 'chiave-finta')


def test_indirizzo_base_porta_alla_documentazione():
    risposta = client.get('/', follow_redirects=False)
    assert risposta.status_code == 307
    assert risposta.headers['location'] == '/docs'


def test_salute_non_mostra_le_chiavi(chiavi):
    risposta = client.get('/salute')
    assert risposta.status_code == 200
    assert risposta.json()['chiavi'] == {'anthropic': True, 'openai': True}
    assert 'chiave-finta' not in risposta.text


def test_cors_consente_il_frontend_locale():
    risposta = client.options(
        '/db/fatturato',
        headers={
            'Origin': 'http://localhost:5173',
            'Access-Control-Request-Method': 'GET',
        },
    )
    assert risposta.status_code == 200
    assert risposta.headers['access-control-allow-origin'] == 'http://localhost:5173'


@pytest.mark.parametrize('provider, finto', [('anthropic', FintoAnthropic), ('openai', FintoOpenAI)])
def test_prova_riuscita(monkeypatch, chiavi, provider, finto):
    monkeypatch.setattr(modulo, f'client_{provider}', lambda: finto())
    risposta = client.post(f'/llm/{provider}/prova', json={'domanda': 'ciao'})
    assert risposta.status_code == 200
    dati = risposta.json()
    assert dati['risposta'] == 'funziona'
    assert dati['token'] == {'input': 10, 'output': 2}


@pytest.mark.parametrize('provider, finto', [('anthropic', FintoAnthropic), ('openai', FintoOpenAI)])
def test_elenco_modelli(monkeypatch, chiavi, provider, finto):
    monkeypatch.setattr(modulo, f'client_{provider}', lambda: finto())
    risposta = client.get(f'/llm/{provider}/modelli')
    assert risposta.status_code == 200
    assert len(risposta.json()['modelli']) == 1


@pytest.mark.parametrize('provider, sdk, finto', [
    ('anthropic', anthropic, FintoAnthropic),
    ('openai', openai, FintoOpenAI),
])
@pytest.mark.parametrize('classe, stato, atteso', [
    ('AuthenticationError', 401, 'chiave non valida'),
    ('NotFoundError', 404, 'modello non disponibile'),
    ('RateLimitError', 429, 'limite di richieste o credito esaurito'),
    ('InternalServerError', 500, 'errore del provider'),
])
def test_errori_del_provider(monkeypatch, chiavi, provider, sdk, finto, classe, stato, atteso):
    errore = errore_http(getattr(sdk, classe), stato)
    monkeypatch.setattr(modulo, f'client_{provider}', lambda: finto(errore))
    risposta = client.post(f'/llm/{provider}/prova')
    assert risposta.status_code == 502
    assert risposta.json()['detail'] == {'provider': provider, 'errore': atteso, 'stato_http': stato}


@pytest.mark.parametrize('provider, variabile', [
    ('anthropic', 'ANTHROPIC_API_KEY'),
    ('openai', 'OPENAI_API_KEY'),
])
def test_chiave_mancante(monkeypatch, provider, variabile):
    monkeypatch.delenv(variabile, raising=False)
    risposta = client.post(f'/llm/{provider}/prova')
    assert risposta.status_code == 503
    assert variabile in risposta.json()['detail']


def test_domanda_troppo_lunga(chiavi):
    risposta = client.post('/llm/anthropic/prova', json={'domanda': 'x' * 501})
    assert risposta.status_code == 422


richiede_database = pytest.mark.skipif(
    not modulo.DATABASE.exists(), reason='Database non trovato: eseguire prima crea_database.py'
)


@richiede_database
def test_tabelle():
    risposta = client.get('/db/tabelle')
    assert risposta.status_code == 200
    assert len(risposta.json()) == 20


@richiede_database
def test_fatturato_per_canale():
    risposta = client.get('/db/fatturato', params={'anno': 2025})
    assert risposta.status_code == 200
    dati = risposta.json()
    assert dati['canali']
    assert dati['totale'] == pytest.approx(sum(c['fatturato_netto'] for c in dati['canali']))


def test_fatturato_anno_fuori_intervallo():
    assert client.get('/db/fatturato', params={'anno': 1999}).status_code == 422


@pytest.fixture
def database_pivot(monkeypatch, tmp_path):
    database = tmp_path / 'pivot.duckdb'
    con = duckdb.connect(str(database))
    con.execute('CREATE SCHEMA dwh')
    con.execute('CREATE TABLE dwh.dim_calendario_custom (id INTEGER, anno INTEGER)')
    con.execute(
        'CREATE TABLE dwh.dim_tabgen (sk_id INTEGER, tipo_tab VARCHAR, des_cod VARCHAR)'
    )
    con.execute('''
        CREATE TABLE dwh.fact_fatturato (
            id_anno_mese INTEGER,
            sk_id_canale INTEGER,
            ven_lordo DOUBLE,
            ven_incondizionato DOUBLE,
            ven_offerta DOUBLE,
            ven_canvass DOUBLE,
            ven_finanziari DOUBLE,
            res_lordo DOUBLE,
            res_incondizionato DOUBLE,
            res_offerta DOUBLE,
            res_canvass DOUBLE,
            res_finanziari DOUBLE
        )
    ''')
    con.executemany(
        'INSERT INTO dwh.dim_calendario_custom VALUES (?, ?)',
        [(1, 2023), (2, 2024), (3, 2025)],
    )
    con.executemany(
        'INSERT INTO dwh.dim_tabgen VALUES (?, ?, ?)',
        [(10, 'CN', 'Canale A'), (20, 'CN', 'Canale B'), (10, 'XX', 'Da escludere')],
    )
    records = [
        (2, 10, 100, 10, 0, 0, 0, 20, 0, 0, 0, 0),
        (2, 20, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0),
        (3, 10, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0),
        (3, 20, 120, 0, 0, 0, 0, 0, 0, 0, 0, 0),
        (1, 10, 999, 0, 0, 0, 0, 0, 0, 0, 0, 0),
    ]
    con.executemany('INSERT INTO dwh.fact_fatturato VALUES (' + ','.join('?' for _ in range(12)) + ')', records)
    con.close()
    monkeypatch.setattr(modulo, 'DATABASE', database)
    return database


def test_specifica_json_tipizzata_esegue_pivot_attesa(database_pivot):
    spec = json.loads(SPEC_PATH.read_text(encoding='utf-8'))
    risposta = client.post('/db/pivot', json=spec)
    assert risposta.status_code == 200
    risultato = risposta.json()
    assert risultato['columns'] == [
        {'title': 'Canale', 'field': 'canale'},
        {'title': '2024', 'field': '2024', 'hozAlign': 'right'},
        {'title': '2025', 'field': '2025', 'hozAlign': 'right'},
        {'title': 'Totale', 'field': 'totale', 'hozAlign': 'right'},
    ]
    assert risultato['rows'] == [
        {'canale': 'Canale A', '2024': 70.0, '2025': 200.0, 'totale': 270.0},
        {'canale': 'Canale B', '2024': 50.0, '2025': 120.0, 'totale': 170.0},
    ]
    assert risultato['chart_data'] == [
        {'canale': 'Canale A', 'anno': 2024, 'fatturato_netto': 70.0},
        {'canale': 'Canale A', 'anno': 2025, 'fatturato_netto': 200.0},
        {'canale': 'Canale B', 'anno': 2024, 'fatturato_netto': 50.0},
        {'canale': 'Canale B', 'anno': 2025, 'fatturato_netto': 120.0},
    ]
    assert risultato['grafici'] == spec['grafici']
    assert risultato['layout'] == spec['layout']


def test_pivot_senza_dimensione_colonne(database_pivot):
    spec = json.loads(SPEC_PATH.read_text(encoding='utf-8'))
    spec['pivot']['colonne'] = []
    risposta = client.post('/db/pivot', json=spec)
    assert risposta.status_code == 200
    risultato = risposta.json()
    assert risultato['columns'] == [
        {'title': 'Canale', 'field': 'canale'},
        {'title': 'Fatturato netto', 'field': 'fatturato_netto', 'hozAlign': 'right'},
    ]
    assert risultato['rows'] == [
        {'canale': 'Canale A', 'fatturato_netto': 270.0},
        {'canale': 'Canale B', 'fatturato_netto': 170.0},
    ]


@pytest.mark.parametrize('modifica', [
    lambda spec: spec['pivot'].__setitem__('righe', ['tabella_non_autorizzata']),
    lambda spec: spec['pivot']['filtri'][0].__setitem__('valore', [2025, 2024]),
    lambda spec: spec['pivot'].__setitem__('sql', 'DROP TABLE dwh.fact_fatturato'),
])
def test_pivot_rifiuta_specifiche_non_valide(database_pivot, modifica):
    spec = json.loads(SPEC_PATH.read_text(encoding='utf-8'))
    modifica(spec)
    risposta = client.post('/db/pivot', json=spec)
    assert risposta.status_code == 422
