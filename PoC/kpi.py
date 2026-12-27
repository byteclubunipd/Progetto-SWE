"""Catalogo degli indicatori e calcolo della scheda KPI.

Specifica: README della PoC, sezione "Progettazione della scheda KPI". Le formule sono quelle della
documentazione del dataset di Ergon ("Indicatori calcolati"). Tutti i calcoli avvengono qui, nel
backend: il frontend riceve valori già calcolati e si limita a formattarli.
"""
from dataclasses import dataclass
from pathlib import Path

FATTURATO_NETTO = '''
    SUM(COALESCE(f.ven_lordo, 0)
        - (COALESCE(f.ven_incondizionato, 0) + COALESCE(f.ven_offerta, 0)
           + COALESCE(f.ven_canvass, 0) + COALESCE(f.ven_finanziari, 0))
        - (COALESCE(f.res_lordo, 0)
           - (COALESCE(f.res_incondizionato, 0) + COALESCE(f.res_offerta, 0)
              + COALESCE(f.res_canvass, 0) + COALESCE(f.res_finanziari, 0))))
'''


@dataclass(frozen=True)
class Indicatore:
    sql: str  # espressione aggregata sulle righe di dwh.fact_fatturato (alias f)
    unita: str  # EUR, PERCENTUALE, KG, CONTEGGIO
    decimali: int
    verso: int  # +1 se un aumento è favorevole, -1 se è sfavorevole

    @property
    def percentuale(self):
        return self.unita == 'PERCENTUALE'


CATALOGO = {
    'fatturato_netto': Indicatore(FATTURATO_NETTO, 'EUR', 0, 1),
    'margine_medio_perc': Indicatore(
        f'({FATTURATO_NETTO} - SUM(COALESCE(f.costo_medio, 0))) / NULLIF({FATTURATO_NETTO}, 0) * 100',
        'PERCENTUALE', 1, 1,
    ),
    'quantita_peso': Indicatore(
        'SUM(COALESCE(f.ven_quantita_pe, 0) - COALESCE(f.res_quantita_pe, 0) + COALESCE(f.oma_quantita_pe, 0))',
        'KG', 0, 1,
    ),
    'nr_intestatari': Indicatore('COUNT(DISTINCT f.sk_id_intestatario)', 'CONTEGGIO', 0, 1),
    'nr_articoli': Indicatore('COUNT(DISTINCT f.sk_id_articolo)', 'CONTEGGIO', 0, 1),  # RFOB4.16
}

# Mese come intero AAAAMM. Nel database di Ergon `anno` è SMALLINT: senza CAST anno * 100 va in overflow.
MESE_SQL = 'CAST(cal.anno AS INTEGER) * 100 + cal.mese'

DA_FATTO = f'''
    FROM dwh.fact_fatturato f
    JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
    WHERE {MESE_SQL} BETWEEN ? AND ?
'''


# --- Mesi come interi AAAAMM -------------------------------------------------

def mese_da_testo(testo):
    anno, mese = testo.split('-')
    return int(anno) * 100 + int(mese)


def mese_in_testo(mese):
    return f'{mese // 100:04d}-{mese % 100:02d}'


def sposta_mesi(mese, quanti):
    indice = (mese // 100) * 12 + (mese % 100 - 1) + quanti
    return (indice // 12) * 100 + indice % 12 + 1


def numero_mesi(da, a):
    return (a // 100 - da // 100) * 12 + (a % 100 - da % 100) + 1


def intervallo(widget, anno_min, anno_max):
    """Intervallo richiesto dal widget, come (da, a) in AAAAMM: `periodo`, altrimenti `anni`."""
    if widget.periodo:
        return mese_da_testo(widget.periodo.da), mese_da_testo(widget.periodo.a)
    inizio, fine = widget.anni or (anno_min, anno_max)
    return inizio * 100 + 1, fine * 100 + 12


_ultimo_mese = {}


def ultimo_mese_disponibile(con, database: Path):
    """Ultimo mese con dati (per il dataset di Ergon novembre 2026). Calcolato una volta per file."""
    chiave = (str(database), database.stat().st_mtime_ns)
    if chiave not in _ultimo_mese:
        _ultimo_mese[chiave] = con.execute(
            f'SELECT MAX({MESE_SQL}) FROM dwh.fact_fatturato f '
            'JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id'
        ).fetchone()[0]
    return _ultimo_mese[chiave]


# --- Calcolo -----------------------------------------------------------------

def valore(con, indicatore, da, a):
    """Valore dell'indicatore nell'intervallo; `None` se non ci sono righe, anche per i conteggi."""
    risultato, righe = con.execute(f'SELECT {indicatore.sql}, COUNT(*) {DA_FATTO}', [da, a]).fetchone()
    return None if not righe or risultato is None else float(risultato)


def trend(con, indicatore, da, a):
    """Valore mese per mese; i mesi senza righe valgono `None`, non zero."""
    righe = con.execute(f'''
        SELECT {MESE_SQL} AS mese, {indicatore.sql}
        {DA_FATTO}
        GROUP BY 1
    ''', [da, a]).fetchall()
    valori = {mese: v for mese, v in righe}
    mesi = []
    mese = da
    while mese <= a:
        v = valori.get(mese)
        mesi.append({'mese': mese_in_testo(mese), 'valore': None if v is None else round(float(v), 2)})
        mese = sposta_mesi(mese, 1)
    return mesi


def confronto(indicatore, ac, ap, periodo_ap):
    """Variazione rispetto all'anno precedente, con le regole di calcolo e i casi limite del README.

    % Delta = (AC - AP) / |AP| × 100, come concordato con Ergon (VE_2026-12-23, D78).
    """
    esito = {'periodo': periodo_ap, 'valore': None if ap is None else round(ap, 2),
             'delta': None, 'delta_percentuale': None, 'stato': None}
    if ac is None or ap is None:
        return esito
    delta = ac - ap
    esito['delta'] = round(delta, 2)
    if indicatore.percentuale:
        calcolabile = True  # differenza in punti percentuali: valida anche con AP zero o negativo
    else:
        # Valore assoluto al denominatore (D78): con AP negativo il segno della percentuale
        # resta quello di AC - AP. Con AP zero la percentuale non esiste.
        calcolabile = ap != 0
        if calcolabile:
            esito['delta_percentuale'] = round(delta / abs(ap) * 100, 2)
    if calcolabile:
        segno = 0 if round(delta, 2) == 0 else (1 if delta > 0 else -1)
        esito['stato'] = {1: 'favorevole', -1: 'sfavorevole', 0: 'neutro'}[segno * indicatore.verso]
    return esito


def dati_kpi(con, widget, da, a, ultimo_mese):
    """Risposta della scheda KPI nel formato del contratto di `POST /db/widget-data`."""
    indicatore = CATALOGO[widget.misura]
    # I mesi dopo l'ultimo disponibile non hanno dati: il periodo effettivo si ferma lì,
    # così il confronto con l'anno precedente avviene a parità di mesi.
    a = min(a, ultimo_mese) if ultimo_mese else a
    risposta = {
        'tipo': 'kpi',
        'misura': widget.misura,
        'unita': indicatore.unita,
        'decimali': indicatore.decimali,
        'periodo': {'da': mese_in_testo(da), 'a': mese_in_testo(max(a, da))},
        'valore': None,
    }
    if a < da:  # periodo interamente successivo ai dati disponibili
        if widget.confronto:
            risposta['confronto'] = confronto(indicatore, None, None, None)
        if widget.trend:
            risposta['trend'] = []
        return risposta
    ac = valore(con, indicatore, da, a)
    risposta['valore'] = None if ac is None else round(ac, 2)
    if widget.confronto:
        if numero_mesi(da, a) > 12:  # AC e AP si sovrapporrebbero
            risposta['confronto'] = confronto(indicatore, ac, None, None)
        else:
            da_ap, a_ap = sposta_mesi(da, -12), sposta_mesi(a, -12)
            ap = valore(con, indicatore, da_ap, a_ap)
            risposta['confronto'] = confronto(
                indicatore, ac, ap, {'da': mese_in_testo(da_ap), 'a': mese_in_testo(a_ap)})
            if widget.trend:
                # Andamento dello stesso periodo nell'anno precedente, da mostrare sullo sfondo.
                risposta['confronto']['trend'] = trend(con, indicatore, da_ap, a_ap)
    if widget.trend:
        risposta['trend'] = trend(con, indicatore, da, a)
        precedente = risposta.get('confronto', {}).get('trend')
        if precedente:
            # Variazione mese per mese, con le stesse regole della variazione sul periodo.
            for corrente, passato in zip(risposta['trend'], precedente):
                variazione = confronto(indicatore, corrente['valore'], passato['valore'], None)
                corrente['confronto'] = {k: variazione[k] for k in ('delta', 'delta_percentuale', 'stato')}
    return risposta
