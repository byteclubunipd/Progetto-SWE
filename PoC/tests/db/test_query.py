import duckdb
from pathlib import Path

conn = duckdb.connect(Path(__file__).resolve().parents[2] / 'acme.duckdb', read_only=True)

# Test 2024 data
query_2024 = """
SELECT count(*)
FROM dwh.fact_fatturato f
JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
WHERE cal.anno = 2024
"""
result_2024 = conn.execute(query_2024).fetchone()
print(f"2024 records with CN filter: {result_2024[0]}")

# Test 2025 data
query_2025 = """
SELECT count(*)
FROM dwh.fact_fatturato f
JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
WHERE cal.anno = 2025
"""
result_2025 = conn.execute(query_2025).fetchone()
print(f"2025 records with CN filter: {result_2025[0]}")

# Test 2024-2025 combined
query_both = """
SELECT count(*)
FROM dwh.fact_fatturato f
JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
JOIN dwh.dim_tabgen cn ON f.sk_id_canale = cn.sk_id AND cn.tipo_tab = 'CN'
WHERE cal.anno BETWEEN 2024 AND 2025
"""
result_both = conn.execute(query_both).fetchone()
print(f"2024-2025 records with CN filter: {result_both[0]}")

conn.close()
