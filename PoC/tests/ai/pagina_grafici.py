"""Pagina HTML con le card create dai provider in una valutazione, per controllarle a occhio.

Uso (dalla cartella PoC, senza chiamare LLM):
    python tests/ai/pagina_grafici.py out/valutazione_ai/<data-ora>
Scrive grafici.html nella stessa cartella. I dati delle card sono ricalcolati con dati_widget su acme.duckdb;
ECharts viene caricato dalla stessa CDN di ai/ai.html, quindi serve la connessione a internet.
"""
import argparse
import html
import json
import sys
from pathlib import Path

import duckdb
import yaml

RADICE = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(RADICE))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import app  # noqa: E402
import dashboard_v2 as v2  # noqa: E402
import grafici  # noqa: E402

ECHARTS = 'https://cdn.jsdelivr.net/npm/echarts@6.1.0/dist/echarts.min.js'
STILE = '''body{font-family:system-ui,sans-serif;margin:24px;color:#222}
.card{border:1px solid #ccc;border-radius:6px;padding:12px;margin:12px 0}
.ok{color:#1a7f37}.ko{color:#c62828}.grafico{width:640px;height:360px}
table{border-collapse:collapse}td,th{border:1px solid #ddd;padding:3px 8px;text-align:right}
.valore{font-size:28px;font-weight:600}.nota{color:#555;font-size:13px}'''


def tabella_html(colonne, righe):
    testa = ''.join(f"<th>{html.escape(str(c['title']))}</th>" for c in colonne)
    corpo = ''.join('<tr>' + ''.join(f"<td>{html.escape(str(r.get(c['field'], '')))}</td>" for c in colonne) + '</tr>'
                    for r in righe)
    return f'<table><tr>{testa}</tr>{corpo}</table>'


def contenuto_card(numero, widget, dati):
    """HTML della card e, se va disegnata con ECharts, la sua opzione."""
    opzione = grafici.opzione_echarts(widget, dati)
    if opzione:
        return f'<div class="grafico" id="g{numero}"></div>', opzione
    tabella = grafici.tabella_tabulator(widget, dati)
    if tabella:
        return tabella_html(*tabella), None
    return f'<div class="valore">{dati["valore"]:,.2f} €</div>', None


def pagina(record, richieste, con):
    sezioni, opzioni = [], {}
    for numero, r in enumerate(record):
        esito = '<span class="ok">conforme</span>' if r['passato'] else '<span class="ko">non conforme</span>'
        problemi = '; '.join(r['problemi'])
        testa = (f"<h3>{r['id']} · {html.escape(r['provider'])} ({html.escape(r['modello'])}) · ripetizione "
                 f"{r['ripetizione']} · {esito}</h3><p>{html.escape(richieste[r['id']])}</p>")
        if problemi:
            testa += f'<p class="nota">Problemi: {html.escape(problemi)}</p>'
        if r['widget'] is None:
            corpo = '<p class="nota">Nessuna card creata.</p>'
        else:
            widget = v2.Widget(**r['widget'])
            corpo, opzione = contenuto_card(numero, widget, app.dati_widget(con, widget))
            corpo = f"<p class=\"nota\">{html.escape(json.dumps(r['widget'], ensure_ascii=False))}</p>" + corpo
            if opzione:
                opzioni[f'g{numero}'] = opzione
        sezioni.append(f'<div class="card">{testa}{corpo}</div>')
    script = json.dumps(opzioni, ensure_ascii=False).replace('</', '<\\/')
    return (f'<!DOCTYPE html><html lang="it"><head><meta charset="utf-8"><title>Grafici della valutazione AI</title>'
            f'<style>{STILE}</style><script src="{ECHARTS}"></script></head><body>'
            f'<h1>Grafici della valutazione AI</h1>{"".join(sezioni)}<script>const opzioni = {script};\n'
            'for (const [id, opzione] of Object.entries(opzioni)) echarts.init(document.getElementById(id)).setOption(opzione);'
            '</script></body></html>')


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('cartella', type=Path, help='cartella del report, con results.jsonl')
    parser.add_argument('--scenario', type=Path, default=Path(__file__).with_name('scenario_valutazione_ai.yaml'))
    argomenti = parser.parse_args()
    righe = (argomenti.cartella / 'results.jsonl').read_text(encoding='utf-8').splitlines()
    record = [r for r in map(json.loads, righe) if r['tipo'] == 'grafico']
    domande = yaml.safe_load(argomenti.scenario.read_text(encoding='utf-8'))['domande']
    richieste = {d['id']: d['prompt'] for d in domande if d['tipo'] == 'grafico'}
    con = duckdb.connect(str(app.DATABASE), read_only=True)
    try:
        testo = pagina(record, richieste, con)
    finally:
        con.close()
    (argomenti.cartella / 'grafici.html').write_text(testo, encoding='utf-8')
    print(f'Pagina: {argomenti.cartella / "grafici.html"}')


if __name__ == '__main__':
    main()
