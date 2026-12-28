"""Spec v2 della dashboard: sezioni per azienda, card tipizzate, operazioni, packer e invarianti.

Il modello (LLM) sceglie solo tipo, parametri, dimensione (S|M|L|XL) e posizione semantica.
Le coordinate x,y,w,h le calcola sempre il server (impagina), che garantisce assenza di
sovrapposizioni e rispetto delle 12 colonne. Nessuna operazione può toccare le sezioni protette.
"""
import hashlib
import json
import os
import re
from typing import Literal, Optional

from pydantic import BaseModel, ConfigDict, ValidationError, model_validator

GRIGLIA = 12
ANNO_MIN, ANNO_MAX = 2010, 2026
LIMITE_MAX = 100
DIMENSIONI = ('anno', 'canale')  # dimensioni per grafici e tabelle; le coordinate dei clienti le usa solo la mappa
SEZIONI_PROTETTE = frozenset(
    s.strip() for s in os.getenv('PROTECTED_SECTIONS', 'acme').split(',') if s.strip()
)

Tipo = Literal['kpi', 'bar', 'line', 'pie', 'gauge', 'table', 'pivot', 'map']
Taglia = Literal['S', 'M', 'L', 'XL']
Dim = Literal['anno', 'canale']
# Indicatori del catalogo KPI (kpi.py); le altre card usano solo il fatturato netto.
Misura = Literal['fatturato_netto', 'margine_medio_perc', 'quantita_peso', 'nr_intestatari', 'nr_articoli']
# Posizione dei punti della mappa: punto di consegna (dove va la merce) o intestatario (chi è fatturato).
Luogo = Literal['punto_consegna', 'intestatario']
MESE = re.compile(r'^(\d{4})-(0[1-9]|1[0-2])$')
GRUPPO = {'kpi': 'kpi', 'bar': 'grafico', 'line': 'grafico', 'pie': 'grafico', 'gauge': 'grafico',
          'map': 'grafico', 'table': 'tabella', 'pivot': 'tabella'}
TAGLIE = {  # (w, h) per gruppo e taglia: configurabile
    'kpi': {'S': (3, 2), 'M': (4, 2), 'L': (6, 3), 'XL': (12, 3)},
    'grafico': {'S': (4, 4), 'M': (6, 5), 'L': (8, 6), 'XL': (12, 7)},
    'tabella': {'S': (6, 4), 'M': (6, 5), 'L': (8, 6), 'XL': (12, 8)},
}


class ErroreOperazione(Exception):
    pass


class Layout(BaseModel):
    x: int
    y: int
    w: int
    h: int


class Periodo(BaseModel):
    """Intervallo di mesi, estremi compresi, nel formato anno-mese (AAAA-MM)."""
    model_config = ConfigDict(extra='forbid')
    da: str
    a: str

    @model_validator(mode='after')
    def controlla(self):
        for estremo in (self.da, self.a):
            corrispondenza = MESE.match(estremo)
            if not corrispondenza or not ANNO_MIN <= int(corrispondenza.group(1)) <= ANNO_MAX:
                raise ValueError(f'periodo: mesi nel formato AAAA-MM tra {ANNO_MIN} e {ANNO_MAX}')
        if self.da > self.a:
            raise ValueError('periodo: "da" non può seguire "a"')
        return self


class Widget(BaseModel):
    model_config = ConfigDict(extra='forbid')
    id: str
    tipo: Tipo
    titolo: str
    dimensione: Taglia = 'M'
    w: Optional[int] = None  # override di larghezza (es. griglia a 2 colonne)
    layout: Optional[Layout] = None
    misura: Misura = 'fatturato_netto'
    aggregazione: Literal['sum'] = 'sum'
    dim_x: Optional[Dim] = None
    righe: Optional[list[Dim]] = None
    colonne: Optional[list[Dim]] = None
    anni: Optional[tuple[int, int]] = None
    limite: Optional[int] = None
    ordinamento: Optional[Literal['asc', 'desc']] = None
    target: Optional[float] = None
    periodo: Optional[Periodo] = None  # alternativa ad `anni`, con la granularità del mese
    confronto: Optional[Literal['anno_precedente']] = None  # solo kpi
    trend: Optional[bool] = None  # solo kpi: andamento mensile nel periodo
    luogo: Optional[Luogo] = None  # solo map

    @model_validator(mode='after')
    def controlla(self):
        if not 1 <= len(self.titolo) <= 120:
            raise ValueError('titolo: da 1 a 120 caratteri')
        if self.anni and not (ANNO_MIN <= self.anni[0] <= self.anni[1] <= ANNO_MAX):
            raise ValueError(f'anni: intervallo valido {ANNO_MIN}-{ANNO_MAX}')
        if self.limite is not None and not 1 <= self.limite <= LIMITE_MAX:
            raise ValueError(f'limite: da 1 a {LIMITE_MAX}')
        if self.w is not None and not 1 <= self.w <= GRIGLIA:
            raise ValueError('w: da 1 a 12')
        if self.tipo in ('bar', 'line', 'pie') and self.dim_x is None:
            raise ValueError('dim_x obbligatoria per bar/line/pie')
        if self.tipo == 'gauge' and (self.target is None or self.target <= 0):
            raise ValueError('target > 0 obbligatorio per la gauge')
        if self.tipo == 'table' and not 1 <= len(self.righe or []) <= 2:
            raise ValueError('table: servono 1 o 2 dimensioni in righe')
        if self.anni and self.periodo:
            raise ValueError('indicare anni oppure periodo, non entrambi')
        if self.tipo not in ('kpi', 'map') and self.misura != 'fatturato_netto':
            raise ValueError('misure del catalogo disponibili solo per kpi e map')
        if self.tipo != 'kpi' and (self.confronto or self.trend):
            raise ValueError('confronto e trend sono disponibili solo per kpi')
        if self.tipo != 'map' and self.luogo:
            raise ValueError('luogo disponibile solo per map')
        if self.tipo == 'pivot':
            if len(self.righe or []) != 1 or len(self.colonne or []) > 1:
                raise ValueError('pivot: 1 dimensione in righe e al massimo 1 in colonne')
            if set(self.righe) & set(self.colonne or []):
                raise ValueError('pivot: una dimensione non può stare sia in righe sia in colonne')
            if self.anni is None and self.periodo is None:
                raise ValueError('pivot: anni o periodo obbligatorio')
        return self


class Sezione(BaseModel):
    model_config = ConfigDict(extra='forbid')
    id: str
    titolo: str
    azienda: str
    protetta: bool = False
    widget: list[Widget] = []


class Stato(BaseModel):
    model_config = ConfigDict(extra='forbid')
    versione: Literal[2] = 2
    sezioni: list[Sezione]

    @model_validator(mode='after')
    def univoci(self):
        sez = [s.id for s in self.sezioni]
        wid = [w.id for s in self.sezioni for w in s.widget]
        if len(sez) != len(set(sez)) or len(wid) != len(set(wid)):
            raise ValueError('id di sezioni e widget devono essere univoci')
        return self


class Posizione(BaseModel):
    model_config = ConfigDict(extra='forbid')
    modo: Literal['inizio', 'fine', 'dopo', 'prima', 'riga_colonna']
    riferimento: Optional[str] = None
    riga: Optional[int] = None
    colonna: Optional[int] = None


class Operazione(BaseModel):
    """Operazione piatta (più robusta di un'unione per gli schemi strict dei provider)."""
    model_config = ConfigDict(extra='forbid')
    op: Literal['crea_sezione', 'rinomina_sezione', 'elimina_sezione', 'aggiungi_widget',
                'modifica_widget', 'elimina_widget', 'sposta_widget', 'ridimensiona_widget',
                'riordina_sezione', 'rifiuta', 'chiarimento']
    sezione_id: Optional[str] = None
    widget_id: Optional[str] = None
    titolo: Optional[str] = None
    azienda: Optional[str] = None
    tipo: Optional[Tipo] = None
    dimensione: Optional[Taglia] = None
    posizione: Optional[Posizione] = None
    misura: Optional[Misura] = None
    aggregazione: Optional[Literal['sum']] = None
    dim_x: Optional[Dim] = None
    righe: Optional[list[Dim]] = None
    colonne: Optional[list[Dim]] = None
    anni: Optional[list[int]] = None
    limite: Optional[int] = None
    ordinamento: Optional[Literal['asc', 'desc']] = None
    target: Optional[float] = None
    periodo: Optional[Periodo] = None
    confronto: Optional[Literal['anno_precedente']] = None
    trend: Optional[bool] = None
    criterio: Optional[Literal['nessuno', 'tipo', 'titolo']] = None
    colonne_per_riga: Optional[int] = None
    motivo: Optional[str] = None
    domanda: Optional[str] = None


class RispostaAI(BaseModel):
    model_config = ConfigDict(extra='forbid')
    operazioni: list[Operazione]


CAMPI_WIDGET = ('titolo', 'dimensione', 'misura', 'aggregazione', 'dim_x', 'righe', 'colonne',
                'anni', 'limite', 'ordinamento', 'target', 'periodo', 'confronto', 'trend')
SOLO_KPI = ('confronto', 'trend')


def slug(testo):
    return re.sub(r'[^a-z0-9]+', '-', (testo or '').lower()).strip('-') or 'elemento'


def hash_stato(stato):
    dump = stato.model_dump(mode='json', exclude_none=True)
    return hashlib.sha256(json.dumps(dump, sort_keys=True).encode()).hexdigest()


def errore_breve(e):
    return '; '.join(f"{'.'.join(map(str, d['loc']))}: {d['msg']}" for d in e.errors())[:400]


# ---------------------------------------------------------------- packer
def dimensioni_card(w):
    ww, hh = TAGLIE[GRUPPO[w.tipo]][w.dimensione]
    return min(w.w or ww, GRIGLIA), hh


def impagina(widget):
    """First-fit deterministico nell'ordine della lista: niente sovrapposizioni, dentro 12 colonne."""
    occupati = []
    for wd in widget:
        ww, hh = dimensioni_card(wd)
        y = 0
        wd.layout = None
        while wd.layout is None:
            for x in range(GRIGLIA - ww + 1):
                if _libero(occupati, x, y, ww, hh):
                    wd.layout = Layout(x=x, y=y, w=ww, h=hh)
                    break
            else:
                y += 1
        occupati.append((wd.layout.x, wd.layout.y, ww, hh))


def _libero(occupati, x, y, w, h):
    return all(x + w <= ox or ox + ow <= x or y + h <= oy or oy + oh <= y for ox, oy, ow, oh in occupati)


def controlla_layout(sezione):
    occ = []
    for wd in sezione.widget:
        lo = wd.layout
        if lo is None or lo.x < 0 or lo.x + lo.w > GRIGLIA or lo.y < 0:
            raise ErroreOperazione(f'layout fuori griglia: {wd.id}')
        if not _libero(occ, lo.x, lo.y, lo.w, lo.h):
            raise ErroreOperazione(f'layout sovrapposto: {wd.id}')
        occ.append((lo.x, lo.y, lo.w, lo.h))


# ---------------------------------------------------------------- operazioni
def _sez(stato, sid):
    for s in stato.sezioni:
        if s.id == sid:
            return s
    raise ErroreOperazione(f'sezione inesistente: {sid}')


def _wid(stato, wid):
    for s in stato.sezioni:
        for i, w in enumerate(s.widget):
            if w.id == wid:
                return s, i
    raise ErroreOperazione(f'widget inesistente: {wid}')


def _libera(base, esistenti):
    cand, n = base, 2
    while cand in esistenti:
        cand, n = f'{base}-{n}', n + 1
    return cand


def _modificabile(sezione, protette):
    if sezione.id in protette or sezione.protetta:
        raise ErroreOperazione(f'sezione protetta, non modificabile: {sezione.id}')


def _costruisci(o, wid, base=None):
    dati = base.model_dump(exclude={'layout', 'id'}, exclude_none=True) if base else {}
    # anni e periodo si escludono: quello indicato nell'operazione sostituisce l'altro.
    if o.periodo is not None:
        dati.pop('anni', None)
    if o.anni is not None:
        dati.pop('periodo', None)
    for c in CAMPI_WIDGET:
        v = getattr(o, c)
        if v is not None:
            dati[c] = tuple(v) if c == 'anni' else v.model_dump() if c == 'periodo' else v
    if o.tipo:
        dati['tipo'] = o.tipo
    # Cambiando tipo, i campi solo-kpi ereditati dalla card precedente non valgono più.
    if base is not None and dati.get('tipo') != 'kpi':
        for c in SOLO_KPI:
            if getattr(o, c) is None:
                dati.pop(c, None)
        if o.misura is None:
            dati.pop('misura', None)
    if 'tipo' not in dati:
        raise ErroreOperazione('tipo mancante')
    t = dati['tipo']
    if t == 'map':
        # La card mappa esiste nel backend, ma l'assistente non la propone finché il gruppo non lo decide.
        raise ErroreOperazione("map non disponibile tramite l'assistente")
    if t in ('bar', 'line', 'pie'):
        dati.setdefault('dim_x', 'canale')
    if t in ('table', 'pivot'):
        dati.setdefault('righe', ['canale'])
    if t == 'pivot' and 'periodo' not in dati:
        dati.setdefault('anni', (2024, 2025))
    dati.setdefault('titolo', 'Senza titolo')
    try:
        return Widget(id=wid, **dati)
    except ValidationError as e:
        raise ErroreOperazione(errore_breve(e)) from e


def _inserisci(sezione, widget, pos):
    lista = sezione.widget
    modo = pos.modo if pos else 'fine'
    if modo == 'fine':
        lista.append(widget)
    elif modo == 'inizio':
        lista.insert(0, widget)
    elif modo in ('dopo', 'prima'):
        idx = next((i for i, w in enumerate(lista) if w.id == pos.riferimento), None)
        if idx is None:
            raise ErroreOperazione(f'riferimento non trovato in {sezione.id}: {pos.riferimento}')
        lista.insert(idx + 1 if modo == 'dopo' else idx, widget)
    else:
        if pos.riga is None or pos.colonna is None:
            raise ErroreOperazione('riga e colonna obbligatorie per riga_colonna')
        impagina(lista)
        idx = next((i for i, w in enumerate(lista) if (w.layout.y, w.layout.x) > (pos.riga, pos.colonna)), len(lista))
        lista.insert(idx, widget)


def applica_ops(stato, ops, protette=SEZIONI_PROTETTE):
    """Funzione pura e atomica: restituisce (nuovo_stato, esito) o solleva ErroreOperazione."""
    for o in ops:
        if o.op == 'rifiuta':
            return stato.model_copy(deep=True), {'rifiuto': o.motivo or 'richiesta non soddisfacibile'}
        if o.op == 'chiarimento':
            return stato.model_copy(deep=True), {'chiarimento': o.domanda or 'serve un chiarimento'}
    nuovo = stato.model_copy(deep=True)
    toccate, creati = set(), []
    for o in ops:
        if o.op == 'crea_sezione':
            if not o.titolo or not o.azienda:
                raise ErroreOperazione('crea_sezione: titolo e azienda obbligatori')
            sid = _libera(o.sezione_id or slug(o.titolo), {s.id for s in nuovo.sezioni})
            nuovo.sezioni.append(Sezione(id=sid, titolo=o.titolo, azienda=o.azienda))
            toccate.add(sid)
        elif o.op in ('rinomina_sezione', 'elimina_sezione', 'riordina_sezione'):
            s = _sez(nuovo, o.sezione_id)
            _modificabile(s, protette)
            toccate.add(s.id)
            if o.op == 'elimina_sezione':
                nuovo.sezioni.remove(s)
            elif o.op == 'rinomina_sezione':
                s.titolo, s.azienda = o.titolo or s.titolo, o.azienda or s.azienda
            else:
                if o.criterio == 'tipo':
                    s.widget.sort(key=lambda w: list(GRUPPO).index(w.tipo))
                elif o.criterio == 'titolo':
                    s.widget.sort(key=lambda w: w.titolo.lower())
                if o.colonne_per_riga:
                    if not 1 <= o.colonne_per_riga <= GRIGLIA:
                        raise ErroreOperazione('colonne_per_riga: da 1 a 12')
                    for w in s.widget:
                        w.w = GRIGLIA // o.colonne_per_riga
        elif o.op == 'aggiungi_widget':
            s = _sez(nuovo, o.sezione_id)
            _modificabile(s, protette)
            if not o.tipo:
                raise ErroreOperazione('aggiungi_widget: tipo obbligatorio')
            tutti = {w.id for x in nuovo.sezioni for w in x.widget}
            w = _costruisci(o, _libera(slug(o.titolo or o.tipo), tutti))
            _inserisci(s, w, o.posizione)
            toccate.add(s.id)
            creati.append(w.id)
        elif o.op in ('modifica_widget', 'elimina_widget', 'sposta_widget', 'ridimensiona_widget'):
            s, i = _wid(nuovo, o.widget_id)
            _modificabile(s, protette)
            toccate.add(s.id)
            w = s.widget[i]
            if o.op == 'elimina_widget':
                del s.widget[i]
            elif o.op == 'modifica_widget':
                s.widget[i] = _costruisci(o, w.id, base=w)
            elif o.op == 'ridimensiona_widget':
                if not o.dimensione:
                    raise ErroreOperazione('ridimensiona_widget: dimensione obbligatoria')
                w.dimensione, w.w = o.dimensione, None
            else:
                dest = _sez(nuovo, o.sezione_id) if o.sezione_id else s
                _modificabile(dest, protette)
                toccate.add(dest.id)
                del s.widget[i]
                _inserisci(dest, w, o.posizione)
        else:
            raise ErroreOperazione(f'operazione non supportata: {o.op}')
    for s in nuovo.sezioni:
        if s.id in toccate and s.id not in protette:
            for w in s.widget:
                w.layout = None
            impagina(s.widget)
    controlla_invarianti(nuovo, stato, protette)
    return nuovo, {'creati': creati}


def controlla_invarianti(nuovo, vecchio, protette=SEZIONI_PROTETTE):
    Stato.model_validate(nuovo.model_dump())  # id univoci e schema
    for s in nuovo.sezioni:
        controlla_layout(s)
    for sid in protette:
        prima = next((s for s in vecchio.sezioni if s.id == sid), None)
        dopo = next((s for s in nuovo.sezioni if s.id == sid), None)
        if prima is not None and (dopo is None or prima.model_dump() != dopo.model_dump()):
            raise ErroreOperazione(f'sezione protetta alterata: {sid}')


# ---------------------------------------------------------------- stato iniziale
def seed(con_test=True):
    acme = Sezione(id='acme', titolo='Acme Srl — esistente', azienda='Acme Srl', protetta=True, widget=[
        Widget(id='pivot-canali-anni', tipo='pivot', titolo='Pivot canali per anno', righe=['canale'],
               colonne=['anno'], anni=(2024, 2025)),
        Widget(id='barre-canali', tipo='bar', titolo='Fatturato per canale', dim_x='canale', anni=(2025, 2025)),
    ])
    impagina(acme.widget)
    sezioni = [acme]
    if con_test:
        sezioni += [Sezione(id='test-a', titolo='Azienda ALFA', azienda='ALFA'),
                    Sezione(id='test-b', titolo='Azienda BETA', azienda='BETA')]
    return Stato(sezioni=sezioni)


def verifica_stato_cliente(stato, protette=SEZIONI_PROTETTE):
    """Lo stato arriva dal client: le sezioni protette devono coincidere con quelle del server."""
    riferimento = {s.id: s for s in seed().sezioni}
    for sid in protette:
        mio = next((s for s in stato.sezioni if s.id == sid), None)
        if sid in riferimento and (mio is None or mio.model_dump() != riferimento[sid].model_dump()):
            raise ErroreOperazione(f'stato non valido: la sezione protetta {sid} è stata alterata')
