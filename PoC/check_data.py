import duckdb
from pathlib import Path

CARTELLA = Path(__file__).resolve().parent

conn = duckdb.connect(CARTELLA / 'acme.duckdb', read_only=True)
query = """
SELECT cn.des_cod AS canale, 2025 as anno, 
        SUM(COALESCE(f.ven_lordo, 0)
        - (COALESCE(f.ven_incondizionato, 0) + COALESCE(f.ven_offerta, 0)
           + COALESCE(f.ven_canvass, 0) + COALESCE(f.ven_finanziari, 0))
        - (COALESCE(f.res_lordo, 0)
           - (COALESCE(f.res_incondizionato, 0) + COALESCE(f.res_offerta, 0)
              + COALESCE(f.res_canvass, 0) + COALESCE(f.res_finanziari, 0)))) AS fatturato_netto
        FROM dwh.fact_fatturato f
        JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
        JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
        WHERE cal.anno = 2025
        GROUP BY cn.des_cod
"""
print(conn.execute(query).fetchall())
