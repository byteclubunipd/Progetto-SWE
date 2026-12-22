"""Card della dashboard convertite per ECharts, Tabulator e Plotly, con i controlli di conformità dei dati.

Le conversioni seguono ai/ai.js (ECharts e Tabulator) e frontend/app.js (Plotly).
"""
import json
import math
import shutil
import subprocess
from pathlib import Path

CARTELLA_ECHARTS = Path(__file__).resolve().parent / 'echarts'
MISURA = 'fatturato_netto'


def serie(dati):
    dimensione = dati['dimensioni'][0]
    return [str(r[dimensione]) for r in dati['righe']], [r[MISURA] for r in dati['righe']]


# ---------------------------------------------------------------- conversioni
def opzione_echarts(widget, dati):
    if widget.tipo == 'gauge':
        return {'series': [{'type': 'gauge', 'min': 0, 'max': dati['target'], 'data': [{'value': dati['valore']}]}]}
    if widget.tipo not in ('bar', 'line', 'pie'):
        return None
    x, y = serie(dati)
    if widget.tipo == 'pie':
        return {'tooltip': {}, 'series': [{'type': 'pie', 'radius': '65%',
                                           'data': [{'name': n, 'value': v} for n, v in zip(x, y)]}]}
    return {'tooltip': {}, 'xAxis': {'type': 'category', 'data': x}, 'yAxis': {'type': 'value'},
            'series': [{'type': widget.tipo, 'data': y}]}


def tabella_tabulator(widget, dati):
    if widget.tipo == 'pivot':
        return dati['columns'], dati['rows']
    if widget.tipo != 'table':
        return None
    colonne = [{'title': d, 'field': d} for d in dati['dimensioni']]
    return colonne + [{'title': 'Fatturato netto', 'field': MISURA}], dati['righe']


def figura_plotly(widget, dati):
    if widget.tipo == 'kpi':
        traccia = {'type': 'indicator', 'mode': 'number', 'value': dati['valore']}
    elif widget.tipo == 'gauge':
        traccia = {'type': 'indicator', 'mode': 'gauge+number', 'value': dati['valore'],
                   'gauge': {'axis': {'range': [0, dati['target']]}}}
    elif widget.tipo in ('table', 'pivot'):
        colonne, righe = tabella_tabulator(widget, dati)
        traccia = {'type': 'table', 'header': {'values': [c['title'] for c in colonne]},
                   'cells': {'values': [[r.get(c['field']) for r in righe] for c in colonne]}}
    else:
        x, y = serie(dati)
        traccia = {'pie': {'type': 'pie', 'labels': x, 'values': y},
                   'bar': {'type': 'bar', 'x': x, 'y': y},
                   'line': {'type': 'scatter', 'mode': 'lines+markers', 'x': x, 'y': y}}[widget.tipo]
    return {'data': [traccia], 'layout': {'title': {'text': widget.titolo}}}


# ---------------------------------------------------------------- controlli
def numero(v):
    return isinstance(v, (int, float)) and not isinstance(v, bool) and math.isfinite(v)


def controlla_dati(widget, dati):
    """Problemi dei dati della card rispetto ai suoi parametri (lista vuota = conforme)."""
    t, problemi = widget.tipo, []
    if t in ('kpi', 'gauge'):
        if not numero(dati.get('valore')):
            problemi.append('valore non numerico')
        if t == 'gauge' and not (numero(dati.get('target')) and dati['target'] > 0):
            problemi.append('gauge senza target positivo')
        return problemi
    if t == 'pivot':
        if not dati['rows']:
            problemi.append('pivot vuota')
        valori = [c['field'] for c in dati['columns'] if c['field'] not in (*widget.righe, 'totale')]
        if widget.colonne and any(abs(sum(r[c] for c in valori) - r['totale']) > 0.01 * len(valori) for r in dati['rows']):
            problemi.append('totale di riga diverso dalla somma delle colonne')
        return problemi
    chiavi = [tuple(str(r[d]) for d in dati['dimensioni']) for r in dati['righe']]
    valori = [r[MISURA] for r in dati['righe']]
    if not chiavi:
        problemi.append('nessun dato')
    if len(set(chiavi)) != len(chiavi):
        problemi.append('categorie duplicate')
    if not all(numero(v) for v in valori):
        problemi.append('valori non numerici')
    if widget.dim_x == 'anno' and chiavi != sorted(chiavi, key=lambda k: int(k[0])):
        problemi.append('anni non in ordine cronologico')
    if t == 'pie' and any(v < 0 for v in valori if numero(v)):
        problemi.append('torta con valori negativi')
    if widget.ordinamento and valori != sorted(valori, reverse=widget.ordinamento == 'desc'):
        problemi.append(f'ordinamento {widget.ordinamento} non rispettato')
    if widget.limite and len(chiavi) > widget.limite:
        problemi.append('più righe del limite')
    return problemi


def valida_tabulator(colonne, righe):
    campi = [c.get('field') for c in colonne]
    if not righe:
        return False, 'tabella vuota'
    if None in campi or len(set(campi)) != len(campi):
        return False, 'colonne senza campo o duplicate'
    if any(c not in r for r in righe for c in campi):
        return False, 'righe senza alcune colonne'
    return True, ''


def valida_plotly(figura):
    try:
        import plotly.graph_objects as go
    except ImportError:
        return None, 'plotly non installato'
    try:
        go.Figure(figura)
        return True, ''
    except ValueError as e:
        return False, str(e).splitlines()[0][:200]


def echarts_disponibile():
    return shutil.which('node') is not None and (CARTELLA_ECHARTS / 'node_modules' / 'echarts').is_dir()


def disegna_echarts(opzioni):
    """Disegna le opzioni in SVG con ECharts su Node.js; None se Node o ECharts non sono installati."""
    if not opzioni or not echarts_disponibile():
        return None
    r = subprocess.run(['node', 'render_echarts.mjs'], input=json.dumps(opzioni), capture_output=True,
                       text=True, encoding='utf-8', timeout=120, cwd=CARTELLA_ECHARTS)
    if r.returncode != 0:
        raise RuntimeError(f'render_echarts.mjs: {r.stderr.strip()[:400]}')
    return json.loads(r.stdout)
