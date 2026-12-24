"""Dimensioni consentite per i filtri globali del PoC."""

OPZIONI = {
    'provincia': 'SELECT sk_id, des_prov FROM dwh.dim_tabprov',
    'agente': 'SELECT sk_id, des_age FROM dwh.dim_tabage',
    'linea': '''
        SELECT a.sk_id_linea, MIN(c.des_classe)
        FROM dwh.dim_anaart a
        LEFT JOIN dwh.dim_clsart c ON c.sk_id = a.sk_id_linea AND c.sk_id <> -1
        GROUP BY a.sk_id_linea
    ''',
}


def opzioni(con):
    risultato = {}
    for campo, query in OPZIONI.items():
        valori = {int(k): (str(v or '').strip() or str(k))
                  for k, v in con.execute(query).fetchall() if k not in (None, -1)}
        risultato[campo] = [{'id': k, 'nome': nome}
                            for k, nome in sorted(valori.items(), key=lambda p: p[1])]
        risultato[campo].append({'id': -1, 'nome': 'N/D'})
    return risultato


def condizioni(provincia=None, linea=None, agente=None):
    # Le sottoquery evitano moltiplicazioni delle righe della fact table.
    clausole, parametri = [], []
    for valore, colonna, dimensione, attributo in [
        (provincia, 'sk_id_punto_consegna', 'dim_anacli', 'sk_id_provincia'),
        (linea, 'sk_id_articolo', 'dim_anaart', 'sk_id_linea'),
        (agente, 'sk_id_agente', None, None),
    ]:
        if valore is None:
            continue
        if dimensione:
            expr = (f'COALESCE(f.{colonna}, -1) IN (SELECT sk_id FROM dwh.{dimensione} '
                    f'WHERE CASE WHEN sk_id = -1 THEN -1 ELSE COALESCE({attributo}, -1) END = ?)')
        else:
            expr = f'COALESCE(f.{colonna}, -1) = ?'
        clausole.append(' AND ' + expr)
        parametri.append(valore)
    return ''.join(clausole), parametri
