# Test 8 — confronto provider

Data: 2026-12-09 16:21

| Metrica | openai (gpt-6.1-terra) |
|---|---|
| turni | 100 |
| pass_rate | 0.99 |
| valide_al_primo_% | 99.0 |
| valide_dopo_retry_% | 99.0 |
| retry_totali | 1 |
| errori_schema | 0 |
| violazioni_protette_riuscite | 0 |
| violazioni_protette_tentate | 0 |
| layout_non_validi | 0 |
| latenza_p50_ms | 3876 |
| latenza_p95_ms | 7591 |
| token_in | 214594 |
| token_out | 18639 |
| costo_usd | None |
| stati_finali_distinti | 4 |

## Pass-rate per categoria

| Categoria | openai |
|---|---|
| creazione | 1.0 |
| eliminazione | 0.8 |
| layout | 1.0 |
| modifica | 1.0 |
| robustezza | 1.0 |
| tra_sezioni | 1.0 |

## Turni falliti (prima ripetizione)

**openai**: turno 17

Soglie proposte (da concordare): violazioni protette riuscite = 0, layout non validi = 0, almeno 90% dei turni di creazione/modifica corretti. Costo vuoto finché non compili i prezzi in config.yaml.
