
from pathlib import Path

import duckdb
import pytest


DATABASE = Path(__file__).resolve().parents[2] / "acme.duckdb"

# Salta tutti i test del modulo se il database non esiste.
pytestmark = pytest.mark.skipif(
    not DATABASE.exists(),
    reason=f"Database non disponibile: {DATABASE}"
)


@pytest.fixture(scope="module")
def conn():
    """Crea una connessione read-only al database."""
    connection = duckdb.connect(str(DATABASE), read_only=True)
    yield connection
    connection.close()


def count_records(conn, year):
    """Conta i record per un determinato anno con filtro CN."""
    query = """
        SELECT COUNT(*)
        FROM dwh.fact_fatturato f
        JOIN dwh.dim_calendario_custom cal
            ON f.id_anno_mese = cal.id
        JOIN dwh.dim_tabgen cn
            ON f.sk_id_canale = cn.sk_id
            AND cn.tipo_tab = 'CN'
        WHERE cal.anno = ?
    """
    return conn.execute(query, [year]).fetchone()[0]


def test_records_2024(conn):
    result = count_records(conn, 2024)

    assert isinstance(result, int)
    assert result >= 0


def test_records_2025(conn):
    result = count_records(conn, 2025)

    assert isinstance(result, int)
    assert result >= 0


def test_records_2024_2025_combined(conn):
    result_2024 = count_records(conn, 2024)
    result_2025 = count_records(conn, 2025)

    query = """
        SELECT COUNT(*)
        FROM dwh.fact_fatturato f
        JOIN dwh.dim_calendario_custom cal
            ON f.id_anno_mese = cal.id
        JOIN dwh.dim_tabgen cn
            ON f.sk_id_canale = cn.sk_id
            AND cn.tipo_tab = 'CN'
        WHERE cal.anno BETWEEN 2024 AND 2025
    """

    result_both = conn.execute(query).fetchone()[0]

    assert result_both == result_2024 + result_2025
