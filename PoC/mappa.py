"""Dati della card mappa in POST /db/widget-data: un punto per cliente con coordinate e valore.

Le coordinate vengono da `dwh.dim_anacli` (spostate di alcuni km per anonimizzazione; 0 = sconosciute).
Il valore è uno degli indicatori del catalogo KPI, calcolato per cliente nel periodo.
"""
import kpi

# Ruolo del cliente nel fatto: dove va la merce oppure chi riceve la fattura.
COLONNA_LUOGO = {'punto_consegna': 'f.sk_id_punto_consegna', 'intestatario': 'f.sk_id_intestatario'}
# Solo per gli indicatori additivi la somma per cliente coincide con il totale.
UNITA_ADDITIVE = {'EUR', 'KG'}


def coordinate_valide(lat, lon):
    return lat is not None and lon is not None and (lat, lon) != (0, 0) and -90 <= lat <= 90 and -180 <= lon <= 180


def dati_mappa(con, widget, da, a, ultimo_mese):
    indicatore = kpi.CATALOGO[widget.misura]
    luogo = widget.luogo or 'punto_consegna'
    # Come per la scheda KPI, il periodo si ferma all'ultimo mese con dati.
    a = min(a, ultimo_mese) if ultimo_mese else a
    righe = [] if a < da else con.execute(f'''
        SELECT cli.sk_id, cli.rag_soc, pr.cod_prov, cli.latitudine, cli.longitudine, {indicatore.sql} AS valore
        FROM dwh.fact_fatturato f
        JOIN dwh.dim_calendario_custom cal ON f.id_anno_mese = cal.id
        JOIN dwh.dim_anacli cli ON {COLONNA_LUOGO[luogo]} = cli.sk_id
        LEFT JOIN dwh.dim_tabprov pr ON cli.sk_id_provincia = pr.sk_id
        WHERE {kpi.MESE_SQL} BETWEEN ? AND ?
        GROUP BY ALL
        ORDER BY valore DESC NULLS LAST
    ''', [da, a]).fetchall()
    punti, esclusi = [], []
    for sk_id, nome, provincia, lat, lon, valore in righe:
        if coordinate_valide(lat, lon):
            punti.append({'id': sk_id, 'nome': nome, 'provincia': provincia, 'lat': lat, 'lon': lon,
                          'valore': None if valore is None else round(float(valore), 2)})
        else:
            esclusi.append(float(valore or 0))
    additivo = indicatore.unita in UNITA_ADDITIVE
    totale = sum(p['valore'] or 0 for p in punti) + sum(esclusi)
    return {
        'tipo': 'map',
        'misura': widget.misura,
        'unita': indicatore.unita,
        'decimali': indicatore.decimali,
        'luogo': luogo,
        'periodo': {'da': kpi.mese_in_testo(da), 'a': kpi.mese_in_testo(max(a, da))},  # come in kpi.py
        'punti': punti,
        # I clienti senza coordinate non compaiono sulla mappa: la card deve dirlo.
        'esclusi': {
            'punti': len(esclusi),
            'valore': round(sum(esclusi), 2) if additivo else None,
            'quota_percentuale': round(sum(esclusi) / totale * 100, 1) if additivo and totale > 0 else None,
        },
    }
