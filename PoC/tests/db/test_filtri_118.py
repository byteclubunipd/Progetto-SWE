"""Verifica indipendente su una combinazione presente nel DWH locale."""
from pathlib import Path

from app import DashboardSpec, FATTURATO_NETTO, connessione, risultato_pivot
from filtri_dwh import opzioni


def test_filtri_dwh():
    root = Path(__file__).resolve().parents[2]
    dashboard = DashboardSpec.model_validate_json(
        (root / 'dashboard/v2/dashboard-spec.json').read_text(encoding='utf-8')
    )
    spec = dashboard.pivot
    spec.filtri[0].valore = (2025, 2025)
    con = connessione()
    try:
        base = risultato_pivot(con, spec)
        assert base['rows']
        province, line, agent = con.execute("""
            SELECT c.sk_id_provincia, a.sk_id_linea, f.sk_id_agente
            FROM dwh.fact_fatturato f
            JOIN dwh.dim_calendario_custom t ON t.id = f.id_anno_mese
            JOIN dwh.dim_anacli c ON c.sk_id = f.sk_id_punto_consegna
            JOIN dwh.dim_anaart a ON a.sk_id = f.sk_id_articolo
            WHERE t.anno = 2025 AND c.sk_id_provincia > 0
                AND a.sk_id_linea > 0 AND f.sk_id_agente > 0 LIMIT 1
        """).fetchone()
        filters = dict(provincia=province, linea=line, agente=agent)
        for name, options in opzioni(con).items():
            assert filters[name] in {o['id'] for o in options}
        filtered = risultato_pivot(con, spec, **filters)
        expected = con.execute(f"""
            SELECT cn.des_cod, ROUND({FATTURATO_NETTO}, 2)
            FROM dwh.fact_fatturato f
            JOIN dwh.dim_calendario_custom t ON t.id = f.id_anno_mese
            JOIN dwh.dim_anacli c ON c.sk_id = f.sk_id_punto_consegna
            JOIN dwh.dim_anaart a ON a.sk_id = f.sk_id_articolo
            JOIN dwh.dim_tabgen cn ON cn.sk_id = f.sk_id_canale AND cn.tipo_tab = 'CN'
            WHERE t.anno = 2025 AND c.sk_id_provincia = ?
                AND a.sk_id_linea = ? AND f.sk_id_agente = ?
            GROUP BY cn.des_cod
        """, [province, line, agent]).fetchall()
        assert expected
        actual = {r['canale']: r['2025'] for r in filtered['rows']}
        assert actual == {key: float(value) for key, value in expected}
        assert not risultato_pivot(con, spec, agente=-999999)['rows']
        assert risultato_pivot(con, spec)['rows'] == base['rows']
    finally:
        con.close()
