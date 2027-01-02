import os
from uuid import uuid4
import time
import threading
from collections import defaultdict, deque
from pathlib import Path
from typing import Literal, Optional

import anthropic
import duckdb
import openai
from dotenv import load_dotenv
from fastapi import Depends, FastAPI, HTTPException, Query, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse, RedirectResponse
from pydantic import BaseModel, ConfigDict, Field, ValidationError, model_validator

import filtri_dwh
import permessi
import ai_edit
import ai_permessi
import dashboard_v2 as v2
import kpi
import mappa

CARTELLA = Path(__file__).resolve().parent

load_dotenv(CARTELLA / '.env')

percorso_database = Path(os.getenv('DATABASE_PATH') or 'acme.duckdb').expanduser()
DATABASE = percorso_database if percorso_database.is_absolute() else CARTELLA / percorso_database
ORIGINI_CONSENTITE = [
    origine.strip()
    for origine in os.getenv(
        'CORS_ORIGINS',
        'http://localhost:5173,http://127.0.0.1:5173',
    ).split(',')
    if origine.strip()
]
MODELLO_ANTHROPIC = os.getenv('ANTHROPIC_MODEL') or 'claude-opus-5-5'
MODELLO_OPENAI = os.getenv('OPENAI_MODEL') or 'gpt-5-mini'
TIMEOUT = 60.0

WIDGET_TABELLA = {'pivot-table', 'simple-table'}

FATTURATO_NETTO = kpi.FATTURATO_NETTO  # formula unica, condivisa con il catalogo KPI

app = FastAPI(title='PoC SmartDashboard', version='0.1.0')
app.add_middleware(
    CORSMiddleware,
    allow_origins=ORIGINI_CONSENTITE,
    allow_methods=['*'],
    allow_headers=['*'],
)


Dimensione = Literal['anno', 'canale']
MISURA = 'fatturato_netto'
LIMITE_RIGHE_PIVOT = 500
LIMITE_COLONNE_PIVOT = 50


class ModelloStrict(BaseModel):
    model_config = ConfigDict(extra='forbid')


class Prova(BaseModel):
    domanda: str = Field(default='Rispondi soltanto con la parola: funziona', max_length=500)


class FiltroAnno(ModelloStrict):
    campo: Literal['anno']
    operatore: Literal['between']
    valore: tuple[int, int]

    @model_validator(mode='after')
    def controlla_intervallo(self):
        inizio, fine = self.valore
        if inizio < 2010 or fine > 2026 or inizio > fine:
            raise ValueError('Il filtro anno deve essere compreso tra 2010 e 2026.')
        return self


class PivotSpec(ModelloStrict):
    righe: list[Dimensione] = Field(min_length=1, max_length=1)
    colonne: list[Dimensione] = Field(default_factory=list, max_length=1)
    misura: Literal['fatturato_netto'] = MISURA
    aggregazione: Literal['sum'] = 'sum'
    filtri: list[FiltroAnno] = Field(min_length=1, max_length=1)
    limite: int = Field(default=100, ge=1, le=LIMITE_RIGHE_PIVOT)

    @model_validator(mode='after')
    def controlla_dimensioni(self):
        if set(self.righe) & set(self.colonne):
            raise ValueError('Una dimensione non può comparire sia nelle righe sia nelle colonne.')
        return self


class ChartSpec(ModelloStrict):
    id: Literal['echarts-chart', 'plotly-chart']
    renderer: Literal['echarts', 'plotly']
    tipo: Literal['bar', 'line', 'pie', 'gauge'] = 'bar'
    x: Literal['canale']
    y: Literal['fatturato_netto'] = MISURA
    titolo: str = Field(min_length=1, max_length=120)

    @model_validator(mode='after')
    def controlla_renderer(self):
        renderer_atteso = 'echarts' if self.id == 'echarts-chart' else 'plotly'
        if self.renderer != renderer_atteso:
            raise ValueError('Renderer e identificativo del grafico non corrispondono.')
        return self


class LayoutWidget(ModelloStrict):
    id: Literal['pivot-table', 'simple-table', 'echarts-chart', 'plotly-chart']
    tipo: Literal['table', 'chart']
    x: int = Field(ge=0, le=11)
    y: int = Field(ge=0, le=1000)
    w: int = Field(ge=1, le=12)
    h: int = Field(ge=1, le=20)

    @model_validator(mode='after')
    def controlla_tipo_widget(self):
        tipo_atteso = 'table' if self.id in WIDGET_TABELLA else 'chart'
        if self.tipo != tipo_atteso:
            raise ValueError('Tipo e identificativo del widget non corrispondono.')
        if self.x + self.w > 12:
            raise ValueError('Il widget supera il numero di colonne della griglia.')
        return self


class LayoutSpec(ModelloStrict):
    colonne: Literal[12] = 12
    widget: list[LayoutWidget] = Field(min_length=2, max_length=4)

    @model_validator(mode='after')
    def controlla_widget_univoci(self):
        ids = [widget.id for widget in self.widget]
        if len(ids) != len(set(ids)) or 'pivot-table' not in ids:
            raise ValueError('Il layout deve avere widget univoci e includere pivot-table.')
        return self


class DashboardSpec(ModelloStrict):
    versione: Literal[1] = 1
    pivot: PivotSpec
    grafici: list[ChartSpec] = Field(min_length=1, max_length=2)
    layout: LayoutSpec

    @model_validator(mode='after')
    def controlla_riferimenti(self):
        chart_ids = [chart.id for chart in self.grafici]
        if len(chart_ids) != len(set(chart_ids)):
            raise ValueError('Ogni renderer può comparire una sola volta.')
        dimensions = set(self.pivot.righe + self.pivot.colonne)
        for chart in self.grafici:
            if chart.x not in dimensions:
                raise ValueError('Gli assi del grafico devono essere dimensioni presenti nella pivot.')
        # Check that all chart IDs and 'pivot-table' are present in the layout
        expected = set(chart_ids) | {'pivot-table'}
        actual = {widget.id for widget in self.layout.widget}
        if not expected.issubset(actual):
            raise ValueError('Il layout deve contenere almeno la tabella pivot e i grafici configurati.')
        return self


def connessione():
    if not DATABASE.exists():
        raise HTTPException(503, 'Database non trovato: eseguire prima crea_database.py')
    return duckdb.connect(str(DATABASE), read_only=True)


def risultato_pivot(con, spec, mesi=None, *, provincia=None, linea=None, agente=None):
    extra, valori = filtri_dwh.condizioni(provincia, linea, agente)
    dimensioni_sql = {'anno': 'cal.anno', 'canale': 'cn.des_cod'}
    dimensioni = spec.righe + spec.colonne
    select_dimensioni = ', '.join(
        f'{dimensioni_sql[nome]} AS {nome}' for nome in dimensioni
    )
    group_by = ', '.join(dimensioni_sql[nome] for nome in dimensioni)
    if mesi is None:
        filtro, intervallo = 'cal.anno BETWEEN ? AND ?', list(spec.filtri[0].valore)
    else:
        filtro, intervallo = f'{kpi.MESE_SQL} BETWEEN ? AND ?', list(mesi)
    query = f'''
        SELECT {select_dimensioni}, {FATTURATO_NETTO} AS {MISURA}
        FROM dwh.fact_fatturato f
        JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
        JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
        WHERE {filtro} {extra}
        GROUP BY {group_by}
        ORDER BY {group_by}
        LIMIT ?
    '''
    righe = con.execute(
        query,
        [*intervallo, *valori, LIMITE_RIGHE_PIVOT * LIMITE_COLONNE_PIVOT + 1],
    ).fetchall()
    if len(righe) > LIMITE_RIGHE_PIVOT * LIMITE_COLONNE_PIVOT:
        raise HTTPException(422, 'Risultato pivot troppo ampio; restringere il filtro.')

    indici_righe = list(range(len(spec.righe)))
    indici_colonne = list(range(len(spec.righe), len(dimensioni)))
    chiavi_righe = list(dict.fromkeys(tuple(row[i] for i in indici_righe) for row in righe))
    chiavi_colonne = sorted(
        {tuple(row[i] for i in indici_colonne) for row in righe},
    ) if indici_colonne else [()]
    if len(chiavi_righe) > spec.limite:
        raise HTTPException(422, 'Numero di righe pivot superiore al limite richiesto.')
    if len(chiavi_colonne) > LIMITE_COLONNE_PIVOT:
        raise HTTPException(422, 'Numero di colonne pivot superiore al limite consentito.')

    colonne = [
        {'title': nome.replace('_', ' ').title(), 'field': nome}
        for nome in spec.righe
    ]
    for chiave in chiavi_colonne:
        if indici_colonne:
            nome_colonna = ' / '.join(str(value) for value in chiave)
            colonne.append({'title': nome_colonna, 'field': nome_colonna, 'hozAlign': 'right'})
        else:
            colonne.append({'title': 'Fatturato netto', 'field': MISURA, 'hozAlign': 'right'})
    if indici_colonne:
        colonne.append({'title': 'Totale', 'field': 'totale', 'hozAlign': 'right'})

    valori_pivot = {}
    for row in righe:
        chiave_riga = tuple(row[i] for i in indici_righe)
        chiave_colonna = tuple(row[i] for i in indici_colonne)
        valori_pivot[(chiave_riga, chiave_colonna)] = float(row[-1] or 0)

    righe_pivot = []
    for chiave_riga in chiavi_righe:
        record = {nome: valore for nome, valore in zip(spec.righe, chiave_riga)}
        valori = []
        for chiave_colonna in chiavi_colonne:
            importo = valori_pivot.get((chiave_riga, chiave_colonna), 0)
            valori.append(importo)
            if indici_colonne:
                record[' / '.join(str(value) for value in chiave_colonna)] = round(importo, 2)
            else:
                record[MISURA] = round(importo, 2)
        if indici_colonne:
            record['totale'] = round(sum(valori), 2)
        righe_pivot.append(record)

    chart_data = [
        {
            **{nome: row[i] for i, nome in enumerate(dimensioni)},
            MISURA: round(float(row[-1] or 0), 2),
        }
        for row in righe
    ]
    return {'columns': colonne, 'rows': righe_pivot, 'chart_data': chart_data}


def chiave(nome):
    valore = os.getenv(nome)
    if not valore:
        raise HTTPException(503, f'{nome} mancante nel file .env')
    return valore


def client_anthropic():
    return anthropic.Anthropic(api_key=chiave('ANTHROPIC_API_KEY'), timeout=TIMEOUT)


def client_openai():
    return openai.OpenAI(api_key=chiave('OPENAI_API_KEY'), timeout=TIMEOUT)


def errore_provider(provider, errore):
    if isinstance(errore, (anthropic.AuthenticationError, openai.AuthenticationError)):
        tipo = 'chiave non valida'
    elif isinstance(errore, (anthropic.PermissionDeniedError, openai.PermissionDeniedError)):
        tipo = 'permesso negato'
    elif isinstance(errore, (anthropic.NotFoundError, openai.NotFoundError)):
        tipo = 'modello non disponibile'
    elif isinstance(errore, (anthropic.RateLimitError, openai.RateLimitError)):
        tipo = 'limite di richieste o credito esaurito'
    elif isinstance(errore, (anthropic.APIStatusError, openai.APIStatusError)):
        tipo = 'errore del provider'
    elif isinstance(errore, (anthropic.APITimeoutError, openai.APITimeoutError)):
        tipo = 'tempo scaduto'
    else:
        tipo = 'connessione non riuscita'
    return HTTPException(502, {
        'provider': provider,
        'errore': tipo,
        'stato_http': getattr(errore, 'status_code', None),
    })


ERRORI_PROVIDER = (anthropic.APIError, openai.APIError)


@app.get('/', include_in_schema=False)
def inizio():
    return RedirectResponse('/docs')


@app.get('/salute')
def salute():
    return {
        'stato': 'ok',
        'database': DATABASE.exists(),
        'chiavi': {
            'anthropic': bool(os.getenv('ANTHROPIC_API_KEY')),
            'openai': bool(os.getenv('OPENAI_API_KEY')),
        },
    }


@app.get('/db/tabelle')
def tabelle():
    con = connessione()
    try:
        elenco = con.execute(
            "SELECT schema_name, table_name FROM duckdb_tables() ORDER BY schema_name, table_name"
        ).fetchall()
        return [
            {
                'schema': schema,
                'tabella': tabella,
                'righe': con.execute(f'SELECT count(*) FROM {schema}.{tabella}').fetchone()[0],
            }
            for schema, tabella in elenco
        ]
    finally:
        con.close()


@app.get('/db/fatturato')
def fatturato(anno: int = Query(2025, ge=2010, le=2026)):
    con = connessione()
    try:
        righe = con.execute(f'''
            SELECT cn.des_cod AS canale, ROUND({FATTURATO_NETTO}, 2) AS fatturato_netto
            FROM dwh.fact_fatturato f
            JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
            JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
            WHERE cal.anno = ?
            GROUP BY cn.des_cod
            ORDER BY fatturato_netto DESC
        ''', [anno]).fetchall()
    finally:
        con.close()
    if not righe:
        raise HTTPException(404, f'Nessun dato per il {anno}')
    return {
        'anno': anno,
        'totale': round(sum(valore for _, valore in righe), 2),
        'canali': [{'canale': canale, 'fatturato_netto': valore} for canale, valore in righe],
    }


@app.post('/db/pivot')
def pivot(dashboard: DashboardSpec, provincia: Optional[int] = None,
          linea: Optional[int] = None, agente: Optional[int] = None):
    con = connessione()
    try:
        risultato = risultato_pivot(con, dashboard.pivot, provincia=provincia, linea=linea, agente=agente)
    finally:
        con.close()
    return {
        **risultato,
        'grafici': [chart.model_dump() for chart in dashboard.grafici],
        'layout': dashboard.layout.model_dump(),
    }


@app.get('/llm/anthropic/modelli')
def modelli_anthropic():
    try:
        return {'modelli': [modello.id for modello in client_anthropic().models.list(limit=100)]}
    except ERRORI_PROVIDER as errore:
        raise errore_provider('anthropic', errore)


@app.get('/llm/openai/modelli')
def modelli_openai():
    try:
        return {'modelli': sorted(modello.id for modello in client_openai().models.list())}
    except ERRORI_PROVIDER as errore:
        raise errore_provider('openai', errore)


@app.post('/llm/anthropic/prova')
def prova_anthropic(prova: Prova = Prova()):
    client = client_anthropic()
    inizio = time.perf_counter()
    try:
        risposta = client.beta.messages.create(
            model=MODELLO_ANTHROPIC,
            max_tokens=1024,
            output_config={'effort': 'low'},
            betas=['server-side-fallback-2026-07-01'],
            fallbacks='default',
            messages=[{'role': 'user', 'content': prova.domanda}],
        )
    except ERRORI_PROVIDER as errore:
        raise errore_provider('anthropic', errore)
    testo = ''.join(blocco.text for blocco in risposta.content if blocco.type == 'text')
    return {
        'provider': 'anthropic',
        'modello': risposta.model,
        'risposta': testo,
        'motivo_fine': risposta.stop_reason,
        'secondi': round(time.perf_counter() - inizio, 2),
        'token': {
            'input': risposta.usage.input_tokens,
            'output': risposta.usage.output_tokens,
        },
    }


@app.post('/llm/openai/prova')
def prova_openai(prova: Prova = Prova()):
    client = client_openai()
    inizio = time.perf_counter()
    try:
        risposta = client.responses.create(
            model=MODELLO_OPENAI,
            input=prova.domanda,
            max_output_tokens=1024,
        )
    except ERRORI_PROVIDER as errore:
        raise errore_provider('openai', errore)
    return {
        'provider': 'openai',
        'modello': risposta.model,
        'risposta': risposta.output_text,
        'motivo_fine': risposta.status,
        'secondi': round(time.perf_counter() - inizio, 2),
        'token': {
            'input': risposta.usage.input_tokens,
            'output': risposta.usage.output_tokens,
        },
    }


# ---------------------------------------------------------------- Test 8: dashboard v2 e modifica con LLM
LIMITE_RICHIESTE_AI = int(os.getenv('AI_RATE_LIMIT_PER_MINUTE') or 10)
_richieste_ai = defaultdict(deque)
_blocco_rate = threading.Lock()


def controlla_rate_limit(origine):
    adesso = time.monotonic()
    with _blocco_rate:
        coda = _richieste_ai[origine]
        while coda and adesso - coda[0] > 60:
            coda.popleft()
        if len(coda) >= LIMITE_RICHIESTE_AI:
            raise HTTPException(429, 'Troppe richieste a /ai/edit: riprovare tra un minuto.')
        coda.append(adesso)


def chiamata_provider(provider, schema=None):
    """Restituisce la funzione chiama(system, utente) del provider (sostituibile nei test)."""
    if provider == 'anthropic':
        return ai_edit.chiamata_anthropic(client_anthropic(), MODELLO_ANTHROPIC, schema)
    return ai_edit.chiamata_openai(client_openai(), MODELLO_OPENAI, schema)


class RichiestaAI(ModelloStrict):
    provider: Literal['openai', 'anthropic']
    prompt: str = Field(min_length=1, max_length=1000)
    stato: Optional[v2.Stato] = None
    dashboard_id: Optional[str] = Field(default=None, min_length=1, max_length=80)
    versione: Optional[int] = Field(default=None, ge=1)


@app.get('/dashboard/v2/seed')
def seed_v2():
    return v2.seed().model_dump(mode='json', exclude_none=True)


@app.post('/ai/edit')
def ai_edit_endpoint(richiesta: RichiestaAI, request: Request):
    if permessi.utenti_di_prova_attivi():
        return modifica_ai(richiesta, utente_corrente(request))
    if richiesta.dashboard_id is not None or richiesta.versione is not None:
        raise HTTPException(401, 'Modalità utenti di prova disattivata.')
    controlla_rate_limit(request.client.host if request.client else 'locale')
    stato = richiesta.stato or v2.seed()
    try:
        v2.verifica_stato_cliente(stato)
    except v2.ErroreOperazione as errore:
        raise HTTPException(422, str(errore))
    chiama = chiamata_provider(richiesta.provider)
    try:
        esito = ai_edit.esegui_modifica(chiama, richiesta.prompt, stato)
    except ERRORI_PROVIDER as errore:
        raise errore_provider(richiesta.provider, errore)
    esito['stato_nuovo'] = esito['stato_nuovo'].model_dump(mode='json', exclude_none=True)
    return esito


DIMENSIONI_WIDGET_SQL = {'anno': 'cal.anno', 'canale': 'cn.des_cod'}


def dati_widget(con, widget):
    """Dati aggregati di un widget validato: gli identificatori SQL vengono solo da allowlist."""
    da, a = kpi.intervallo(widget, v2.ANNO_MIN, v2.ANNO_MAX)
    if widget.tipo == 'kpi':
        return kpi.dati_kpi(con, widget, da, a, kpi.ultimo_mese_disponibile(con, DATABASE))
    if widget.tipo == 'map':
        return mappa.dati_mappa(con, widget, da, a, kpi.ultimo_mese_disponibile(con, DATABASE))
    if widget.tipo == 'gauge':
        # Come per la scheda KPI, "nessun dato" è null e non 0.
        valore = kpi.valore(con, kpi.CATALOGO['fatturato_netto'], da, a)
        return {'tipo': 'gauge', 'valore': None if valore is None else round(valore, 2), 'target': widget.target}
    dal = f'''
        FROM dwh.fact_fatturato f
        JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
        JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
        WHERE {kpi.MESE_SQL} BETWEEN ? AND ?
    '''
    if widget.tipo == 'pivot':
        # Il filtro sugli anni serve solo a validare la spec; il periodo effettivo è quello in mesi.
        spec = PivotSpec(
            righe=widget.righe, colonne=widget.colonne or [],
            filtri=[{'campo': 'anno', 'operatore': 'between', 'valore': [da // 100, a // 100]}],
            limite=min(widget.limite or 100, LIMITE_RIGHE_PIVOT),
        )
        return {'tipo': 'pivot', **risultato_pivot(con, spec, (da, a))}
    dimensioni = [widget.dim_x] if widget.tipo in ('bar', 'line', 'pie') else list(widget.righe)
    sql_dim = [DIMENSIONI_WIDGET_SQL[d] for d in dimensioni]
    ordine = f'{MISURA} {"ASC" if widget.ordinamento == "asc" else "DESC"}' if (
        widget.ordinamento or widget.tipo in ('table', 'pie')
    ) else ', '.join(sql_dim)
    righe = con.execute(f'''
        SELECT {', '.join(f'{s} AS {d}' for s, d in zip(sql_dim, dimensioni))}, ROUND({FATTURATO_NETTO}, 2) AS {MISURA}
        {dal} GROUP BY {', '.join(sql_dim)} ORDER BY {ordine} LIMIT ?
    ''', [da, a, widget.limite or v2.LIMITE_MAX]).fetchall()
    return {
        'tipo': widget.tipo,
        'dimensioni': dimensioni,
        'righe': [{**dict(zip(dimensioni, r[:-1])), MISURA: float(r[-1] or 0)} for r in righe],
    }


@app.post('/db/widget-data')
def widget_data(widget: v2.Widget):
    con = connessione()
    try:
        return dati_widget(con, widget)
    finally:
        con.close()


@app.get('/db/filtri')
def opzioni_filtri():
    con = connessione()
    try:
        return filtri_dwh.opzioni(con)
    finally:
        con.close()


# ---------------------------------------------------------------- #121: ruoli e permessi (utenti di prova)
# Specifica in RUOLI_E_PERMESSI.md. Le dashboard stanno sul server; l'utente arriva dall'intestazione
# X-Utente-Prova, accettata solo con UTENTI_DI_PROVA=1. Ogni endpoint passa da permessi.autorizza.
archivio = permessi.archivio_di_prova()
registro = ai_permessi.Registro()


def utente_corrente(request: Request):
    utente = permessi.utente_da_intestazione(request.headers.get(permessi.INTESTAZIONE))
    if utente is None:
        raise HTTPException(401, 'Utente non autenticato.')
    return utente


def dashboard_autorizzata(utente, dashboard_id, azione):
    dashboard = archivio.trova(dashboard_id)
    try:
        permessi.autorizza(utente, azione, dashboard)
    except permessi.Negato as negato:
        raise HTTPException(negato.codice, str(negato))
    return dashboard


def descrivi_dashboard(dashboard, utente):
    return {
        'id': dashboard.id,
        'proprietario': dashboard.proprietario,
        'versione': dashboard.versione,
        'modificabile': permessi.puo_modificare(utente, dashboard),
    }


class RichiestaOperazioni(ModelloStrict):
    versione: int = Field(ge=1)
    operazioni: list[v2.Operazione] = Field(min_length=1, max_length=20)


class RichiestaVisibilita(ModelloStrict):
    utenti: list[str] = []
    gruppi: list[str] = []


@app.get('/dashboards')
def elenco_dashboard(utente: permessi.Utente = Depends(utente_corrente)):
    return [descrivi_dashboard(d, utente) for d in archivio.tutte() if permessi.puo_vedere(utente, d)]


@app.get('/dashboards/{dashboard_id}')
def leggi_dashboard(dashboard_id: str, utente: permessi.Utente = Depends(utente_corrente)):
    with archivio.lock:
        dashboard = dashboard_autorizzata(utente, dashboard_id, 'vedere')
        return {**descrivi_dashboard(dashboard, utente),
                'stato': dashboard.stato.model_dump(mode='json', exclude_none=True)}


@app.get('/dashboards/{dashboard_id}/widget/{widget_id}/dati')
def dati_widget_dashboard(dashboard_id: str, widget_id: str, utente: permessi.Utente = Depends(utente_corrente)):
    with archivio.lock:
        dashboard = dashboard_autorizzata(utente, dashboard_id, 'vedere')
        widget = next((w for s in dashboard.stato.sezioni for w in s.widget if w.id == widget_id), None)
    if widget is None:
        raise HTTPException(404, 'Card non trovata.')
    con = connessione()
    try:
        return dati_widget(con, widget)
    finally:
        con.close()


@app.post('/dashboards/{dashboard_id}/operazioni')
def modifica_dashboard(dashboard_id: str, richiesta: RichiestaOperazioni,
                       utente: permessi.Utente = Depends(utente_corrente)):
    """Modifica manuale, con le stesse operazioni dell'assistente AI. Atomica: tutte o nessuna."""
    if any(o.op in ('rifiuta', 'chiarimento') for o in richiesta.operazioni):
        raise HTTPException(422, 'rifiuta e chiarimento non sono operazioni di modifica.')
    with archivio.lock, registro.tentativo(utente, dashboard_id, ops=richiesta.operazioni):
        dashboard = dashboard_autorizzata(utente, dashboard_id, 'modificare')
        if richiesta.versione != dashboard.versione:
            raise HTTPException(409, f'La dashboard è stata modificata nel frattempo (versione attuale '
                                     f'{dashboard.versione}): ricaricarla prima di salvare.')
        try:
            nuovo, _ = v2.applica_ops(dashboard.stato, richiesta.operazioni)
        except (v2.ErroreOperazione, ValueError, KeyError) as errore:
            raise HTTPException(422, str(errore))
        dashboard.stato = nuovo
        dashboard.versione += 1
        return {**descrivi_dashboard(dashboard, utente),
                'stato': dashboard.stato.model_dump(mode='json', exclude_none=True)}


@app.put('/dashboards/{dashboard_id}/visibilita')
def imposta_visibilita(dashboard_id: str, richiesta: RichiestaVisibilita,
                       utente: permessi.Utente = Depends(utente_corrente)):
    """Sostituisce gli utenti e i gruppi a cui la dashboard è visibile (UC 07)."""
    sconosciuti = sorted(set(richiesta.utenti) - set(permessi.UTENTI))
    if sconosciuti:
        raise HTTPException(422, f'Utenti sconosciuti: {", ".join(sconosciuti)}')
    with archivio.lock, registro.tentativo(utente, dashboard_id, azione='modifica_visibilita'):
        dashboard = dashboard_autorizzata(utente, dashboard_id, 'gestire_visibilita')
        dashboard.utenti = set(richiesta.utenti)
        dashboard.gruppi = set(richiesta.gruppi)
        return {**descrivi_dashboard(dashboard, utente),
                'utenti': sorted(dashboard.utenti), 'gruppi': sorted(dashboard.gruppi)}


def modifica_ai(r, utente):
    if r.stato is not None or r.dashboard_id is None or r.versione is None:
        raise HTTPException(422, 'Specificare dashboard_id e versione, senza stato.')
    did = r.dashboard_id
    info = dict(id=uuid4().hex, provider=r.provider,
                modello=MODELLO_OPENAI if r.provider == 'openai' else MODELLO_ANTHROPIC)
    with archivio.lock, registro.tentativo(utente, did, info):
        d = dashboard_autorizzata(utente, did, 'vedere')
        ai_permessi.verifica(d, r.versione)
        controlla_rate_limit(('utente', utente.id))
        modificabile = permessi.puo_modificare(utente, d)
        system = ai_permessi.istruzioni(d.stato, modificabile)

    # Mai tenere il lock durante una chiamata di rete.
    try:
        chiama = chiamata_provider(r.provider, ai_permessi.schema(modificabile))
        grezzo, _ = chiama(system, r.prompt)
    except (HTTPException, ValueError, *ERRORI_PROVIDER) as exc:
        with archivio.lock:
            registro.scrivi(utente, did, 'rifiutata_non_valida', info, motivo='Errore provider')
        if isinstance(exc, HTTPException):
            raise
        if isinstance(exc, ERRORI_PROVIDER):
            raise errore_provider(r.provider, exc)
        raise HTTPException(502, 'Risposta del modello non valida.') from exc

    ops = []
    with archivio.lock, registro.tentativo(utente, did, info, ops):
        d = dashboard_autorizzata(utente, did, 'vedere')
        ai_permessi.verifica(d, r.versione)
        return ai_permessi.prepara(registro, utente, d, info, grezzo, ops)


class DecisioneAI(ModelloStrict):
    proposta_id: str
    conferma: bool = Field(strict=True)


@app.post('/ai/conferma')
def conferma_ai(r: DecisioneAI, utente: permessi.Utente = Depends(utente_corrente)):
    with archivio.lock:
        registro.pulisci()
        p = registro.proposte.get(r.proposta_id)
        if not p or p.utente != utente.id:
            raise HTTPException(404, 'Proposta non trovata.')
        del registro.proposte[r.proposta_id]
        with registro.tentativo(utente, p.dashboard, p.richiesta, p.operazioni):
            d = dashboard_autorizzata(utente, p.dashboard, 'modificare')
            if r.conferma:
                ai_permessi.verifica(d, p.versione)
                d.stato = ai_permessi.applica(d, p.operazioni)
                d.versione += 1
            esito = 'eseguita' if r.conferma else 'annullata'
            registro.scrivi(utente, d.id, esito, p.richiesta, p.operazioni)
            return {'esito': esito, 'versione': d.versione}


@app.get('/ai/registro')
def registro_operazioni(utente: permessi.Utente = Depends(utente_corrente)):
    if utente.ruolo != 'gestione':
        raise HTTPException(403, 'Registro riservato alla gestione.')
    with archivio.lock:
        return list(registro.voci)


@app.get('/ai/prova', include_in_schema=False)
def pagina_prova():
    if not permessi.utenti_di_prova_attivi():
        raise HTTPException(404)
    return FileResponse(CARTELLA / 'frontend' / 'ruoli-ai.html')
