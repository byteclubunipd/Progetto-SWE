# PoC: database e API aziendali

Primo ambiente di sperimentazione per il capitolato C7 SmartDashboard di Ergon Informatica (issue #56):

- database relazionale creato con Python a partire dai CSV forniti dall'azienda;
- test delle chiavi API di OpenAI e Anthropic tramite FastAPI.

## Cosa non è nel repository

Il repository è pubblico, quindi alcuni file restano solo sul proprio PC e sono esclusi da `.gitignore`:

| File | Contenuto | Come ottenerlo |
|---|---|---|
| `data/` | dataset di Ergon (CSV, documentazione, SQL) | pacchetto `dataset_analisi_fatturato.zip`, da chiedere al gruppo |
| `.env` | chiavi API | da chiedere al gruppo, mai su GitHub né in chat |
| `.venv/` | ambiente Python | si crea con i comandi qui sotto |
| `*.duckdb` | database generato | si crea dallo script del PoC |

## Preparazione

Requisiti: Python 3.12 o successivo, circa 10 GB liberi su disco.

1. Estrarre il dataset in `PoC/data/`, in modo da avere:

   ```
   PoC/data/
   ├── acmeOLAP/
   ├── acmeOLAP_DWH/
   ├── docs/documentazione_dataset.html
   ├── sql/
   └── README.md
   ```

2. Copiare il modello delle chiavi e inserire i valori:

   ```bash
   cd PoC
   cp .env.example .env
   ```

   Il file `.env` deve contenere una variabile per riga, senza spazi né virgolette:

   ```env
   OPENAI_API_KEY=...
   ANTHROPIC_API_KEY=...
   ```

3. Creare l'ambiente e installare le librerie:

   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   ```

   In VS Code selezionare l'interprete `PoC/.venv/bin/python` (`Ctrl+Shift+P` → *Python: Select Interpreter*).

4. Prima di ogni commit controllare con `git status` che non compaiano file di `data/`, `.env` o `*.duckdb`.

## Creazione del database

Con l'ambiente attivo, dalla cartella `PoC`:

```bash
python crea_database.py
pytest tests/db/test_database.py
```

Lo script crea `acme.duckdb` con due schemi, uno per ciascun database di Ergon:

| Schema | Origine | Tabelle |
|---|---|---|
| `raw` | `data/acmeOLAP/` | `stattab`, `stattabagg` e le anagrafiche |
| `dwh` | `data/acmeOLAP_DWH/` | `fact_fatturato` e le dimensioni `dim_*` |

Le tabelle e i tipi delle colonne vengono letti dagli SQL di Ergon in `data/sql/`. Prima di caricare ogni CSV, lo script controlla che le colonne corrispondano allo schema. Il database viene scritto in un file temporaneo e sostituisce quello vecchio solo se il caricamento va a buon fine. Su un portatile con 8 core, il caricamento richiede circa un minuto e 3 GB di RAM, e produce un file di 1,1 GB.

I test verificano che:

- il numero di righe di ogni tabella coincida con la documentazione di Ergon;
- i codici siano testo e conservino gli zeri iniziali;
- ogni chiave di `fact_fatturato` trovi la sua riga nella dimensione;
- le colonne usate per il fatturato netto non contengano NULL, in `stattab` e in `fact_fatturato` (la formula usa comunque `COALESCE`, così un eventuale NULL vale 0 invece di escludere l'intera riga dal totale);
- il fatturato netto di ogni anno sia uguale calcolato da `raw` e da `dwh`.

Per aprire il database e scrivere query:

```bash
python -c "import duckdb; print(duckdb.connect('acme.duckdb', read_only=True).sql('SHOW ALL TABLES'))"
```

## Avvio di FastAPI

Con l'ambiente attivo, dalla cartella `PoC`:

```bash
uvicorn app:app --reload
```

Il servizio risponde su `http://127.0.0.1:8000`. La pagina `http://127.0.0.1:8000/docs` elenca gli endpoint e permette di provarli dal browser.

| Endpoint | Cosa fa | Costo |
|---|---|---|
| `GET /salute` | stato del servizio, presenza del database e delle chiavi (senza mostrarle) | gratuito |
| `GET /db/tabelle` | tabelle del database con il numero di righe | gratuito |
| `GET /db/fatturato?anno=2025` | fatturato netto per canale calcolato sul DWH | gratuito |
| `POST /db/pivot` | valida la specifica dashboard e restituisce pivot e dati aggregati per i chart | gratuito |
| `GET /llm/anthropic/modelli` | modelli disponibili con la chiave Anthropic | gratuito |
| `GET /llm/openai/modelli` | modelli disponibili con la chiave OpenAI | gratuito |
| `POST /llm/anthropic/prova` | invia una domanda breve a Claude e restituisce risposta, tempo e token | consuma credito |
| `POST /llm/openai/prova` | invia una domanda breve a OpenAI e restituisce risposta, tempo e token | consuma credito |

Per verificare che una chiave sia valida bastano gli endpoint `modelli`, che non consumano credito. Gli endpoint `prova` accettano facoltativamente un corpo `{"domanda": "..."}` di al massimo 500 caratteri.

I modelli usati sono `claude-opus-5-5` e `gpt-5-mini`. Si possono cambiare aggiungendo al file `.env` le variabili `ANTHROPIC_MODEL` e `OPENAI_MODEL`.

Se una chiave manca, l'endpoint risponde `503`. Se il provider rifiuta la richiesta, risponde `502` indicando il motivo: chiave non valida, permesso negato, modello non disponibile, limite di richieste o credito esaurito, errore del provider, tempo scaduto o connessione non riuscita.

Per i test:

```bash
pytest
```

`test_app.py` simula le risposte dei provider, quindi non consuma credito e funziona anche senza chiavi.

## Frontend PoC: chart, pivot e layout

Il frontend statico in `frontend/` confronta Apache ECharts e Plotly.js; Tabulator mostra i risultati pivot calcolati da DuckDB e GridStack rende le card trascinabili e ridimensionabili. Il file `dashboard/v2/dashboard-spec.json` definisce in modo statico e deterministico righe, colonne, misura, filtri, chart e layout iniziale. La stessa specifica viene validata con modelli Pydantic da `POST /db/pivot`; dimensioni e filtri sono allowlist e il browser riceve solo dati aggregati, mai la fact table.

Avviare il server FastAPI dalla cartella `PoC`:

```bash
uvicorn app:app --reload
```

In un secondo terminale, dalla cartella `PoC`, servire la pagina statica:

```bash
python -m http.server 5173 
```

Aprire `http://127.0.0.1:5173/frontend/index.html`, connettersi a `http://127.0.0.1:8000` e usare il pulsante **Sposta** nell'intestazione delle card per modificarne la disposizione. Il JSON della specifica è consultabile in pagina; il layout aggiornato è mostrato come anteprima, senza persistenza sul server in questa PoC. Tabulator, GridStack, ECharts e Plotly.js sono caricati da CDN con versioni fissate in `frontend/index.html`.

### Risultati della prova del 2026-11-25

| | Anthropic | OpenAI |
|---|---|---|
| Chiave | valida, 14 modelli disponibili | valida, 103 modelli disponibili |
| Modello | `claude-opus-5-5` | `gpt-5-mini` |
| Risposta a "Rispondi soltanto con la parola: funziona" | `funziona` | `funziona` |
| Tempo | 0,8 s | 4,9 s |
| Token in ingresso / in uscita | 25 / 5 | 17 / 109 |

## Il dataset

Fatturato di Acme Srl, azienda del settore caseario, con dati anonimizzati dal 2010 a novembre 2026. La documentazione completa è in `data/docs/documentazione_dataset.html`.

| Cartella | Ruolo | Contenuto |
|---|---|---|
| `acmeOLAP/` | dati di partenza, come escono dal gestionale | 10 tabelle; `stattab` ha 10.250.000 righe |
| `acmeOLAP_DWH/` | data warehouse con schema a fiocco di neve | `fact_fatturato` (10.250.000 righe) e 9 dimensioni `dim_*` |

Formato dei CSV: codifica UTF-8, separatore `;`, punto decimale, intestazione in prima riga, campo vuoto = NULL.

## Problemi e limitazioni

1. **Codici con zeri iniziali.** Codici come `003`, `05` o `C01` vanno letti come testo: se i tipi vengono dedotti in automatico diventano numeri e perdono gli zeri. I tipi vanno indicati in modo esplicito, ricavandoli dagli SQL di Ergon.
2. **SQL scritti per SQL Server.** Gli script in `data/sql/` usano `GO`, `BULK INSERT` e percorsi Windows: vanno adattati a DuckDB.
3. **Record "N/D" ripetuti.** Le chiavi mancanti puntano al record con `sk_id = -1`, che in `dim_tabgen` e `dim_clsart` è ripetuto per ogni tipo o livello. `sk_id` da solo non può quindi essere chiave primaria, e ogni join su queste tabelle deve filtrare anche per `tipo_tab` o per livello.
4. **Dimensioni dei file.** I CSV occupano circa 4,5 GB, di cui 2,1 GB per `stattab` e altrettanti per `fact_fatturato`: vanno caricati direttamente con DuckDB, senza passare da pandas, per non esaurire la memoria.
5. **Valori sintetici.** I costi unitari e i campi Capo Area, Zona Vendita, Mercato, Gruppo Acquisto e Insegna sono generati da Ergon, così come le righe oltre le 231.938 reali: i risultati delle analisi non rappresentano dati reali.
6. **Nome della variabile della chiave Anthropic.** La libreria ufficiale di Anthropic cerca la chiave in `ANTHROPIC_API_KEY`: con un altro nome, come `CLAUDE_API_KEY`, non la trova.
7. **Token di ragionamento di OpenAI.** Per una risposta di una sola parola, `gpt-5-mini` ha conteggiato 109 token in uscita e ha impiegato quasi 5 secondi, perché i token del ragionamento interno sono fatturati come output. Nel progetto andrà valutato il compromesso tra costo, tempi di risposta e qualità dei due provider.
8. **Ragionamento sempre attivo su Claude Opus 5.5.** Su questo modello il ragionamento non si può disattivare: la prova usa il livello di impegno più basso (`effort: low`) per contenere costi e tempi. Le richieste usano anche il fallback automatico lato server (`fallbacks: "default"`), che in caso di rifiuto ripete la richiesta su un altro modello.
9. **Nessuna autenticazione.** Gli endpoint `prova` consumano il credito messo a disposizione da Ergon e non richiedono login: il servizio va avviato solo in locale e non va esposto in rete.

## Test 8: modifica della dashboard con AI

Due LLM (OpenAI e Anthropic) ricevono lo stesso prompt, lo stesso schema e le stesse regole, e modificano una dashboard tipizzata (spec v2: sezioni per azienda e card `kpi`, `bar`, `line`, `pie`, `gauge`, `table`, `pivot`). Il modello sceglie tipo, parametri, dimensione (S, M, L, XL) e posizione semantica; le coordinate le calcola il server con un packer deterministico (12 colonne, nessuna sovrapposizione). La sezione `acme` è protetta (variabile `PROTECTED_SECTIONS`).

| File | Ruolo |
|---|---|
| ` tests/ai/dashboard_v2.py` | modelli Pydantic, operazioni, packer, invarianti, sezioni protette |
| `ai_edit.py` | prompt di sistema, schema strict, adapter OpenAI/Anthropic, un solo retry |
| `app.py` | `GET /dashboard/v2/seed`, `POST /ai/edit`, `POST /db/widget-data` |
| `files/config.yaml` | assunzioni A1-A4, catalogo reale, prezzi dei token (vuoti) |
| `tests/ai/` | `scenario.yaml` (23 turni: i turni 21–23 sono stati aggiunti con la scheda KPI e non fanno parte dell'esito sotto), `run_test8.py`, test "oracolo" |
| `ai/ai.html`, `ai.js` | pannello di prova con rendering per sezione |

Nel `.env` servono anche `OPENAI_MODEL` e `ANTHROPIC_MODEL` per il test automatico (nessun modello è scelto nel codice del test); scegliere due modelli di fascia equivalente.

```bash
pip install -r requirements.txt
pytest  tests/ai/test_dashboard_v2.py          # senza chiamare LLM né consumare credito
python tests/ai/run_test8.py --providers mock --repeats 1   # collauda harness e report, senza chiavi
python tests/ai/run_test8.py --providers openai,anthropic --repeats 5   # consuma credito
```

Il report finisce in `out/test8/<data-ora>/` (`report.md`, `summary.csv`, `results.jsonl`). I turni sono sequenziali (un errore iniziale può propagarsi). Il DWH ha solo le dimensioni `anno` e `canale` e nessuna colonna azienda né geografica: `azienda` è un'etichetta di sezione e la richiesta di una mappa deve essere rifiutata. Per provare a mano il pannello: avviare FastAPI, servire come sopra e aprire `http://127.0.0.1:5173/ai/ai.html`.

Ruoli, permessi e controlli sulle operazioni dell'assistente AI (#121) sono progettati in [`RUOLI_E_PERMESSI.md`](RUOLI_E_PERMESSI.md). Oggi `POST /ai/edit` non ha né utenti né permessi: l'unico controllo indipendente dal modello sono le sezioni protette.

## Valutazione delle librerie di charting, tabelle pivot e layout

Documento di valutazione per le issue [#99](https://github.com/byteclubunipd/Progetto-SWE/issues/99) (librerie di layout) e [#100](https://github.com/byteclubunipd/Progetto-SWE/issues/100) (librerie di charting), con i test delle issue [#103](https://github.com/byteclubunipd/Progetto-SWE/issues/103) e [#105](https://github.com/byteclubunipd/Progetto-SWE/issues/105). Librerie confrontate: Apache ECharts e Plotly.js (grafici e gauge), PivotSpec con Tabulator e Simple Table (tabelle e pivot), GridStack.js (layout; react-grid-layout è discusso ma non testato). Il codice di prova è in `frontend/` (`index.html`, `app.js`, `tests.js`); il test dell'assistente AI è in `tests/ai/`.

### Metodo e limiti

- **Ambiente di prova.** Backend FastAPI con DuckDB sul dataset Acme (10.250.000 righe in `fact_fatturato`); frontend statico con ECharts 6.1.0, Plotly.js 4.3.1, Tabulator 6.7.1, Simple Table (`simple-table-core` 4.3.4) e GridStack 14.1.0, caricati da CDN con versioni fissate. Tutte le librerie ricevono gli stessi dati aggregati dallo stesso endpoint.
- **Come riprodurre.** Avviare FastAPI e il server statico (sezione *Frontend PoC*), aprire la pagina, premere **Connetti e carica**, aprire **Test di valutazione** e premere **Esegui tutti i test**. Il pulsante **Scarica risultati (JSON)** salva gli esiti insieme a data, versioni e ambiente (browser, core, memoria); il file va conservato nel repository.
- **Limiti.** Gli esiti sotto riportati vengono da un solo computer e da una sola esecuzione: i tempi sono un ordine di grandezza, non un benchmark (la latenza mediana di una richiesta singola in T7 è stata di 271, 760 e 1.100 ms in tre esecuzioni diverse). I tempi di avvio dell'esportazione non verificano il contenuto dei file. La qualità visiva non è misurata da un test automatico: il giudizio è qualitativo, basato sulle funzionalità e sulle card realizzate nella PoC.

### Criteri di valutazione

| Ambito | Criteri |
|---|---|
| Grafici standard (RFOB4.1–4.3) | Disponibilità di barre, linee e torta; personalizzazione; valori coerenti con l'API (T6); cambio tema senza ricaricare (T3) |
| Gauge (RFOB4.5) | Valore, target e soglie colorate; adattamento al tema |
| Tabelle e pivot (RFOB4.6–4.7) | Totali corretti rispetto ai dati (T1a, T1b); comportamento al crescere delle righe (T2); esportazione (T4); integrazione con la specifica JSON e con DuckDB |
| Layout (#99) | Salvataggio e ripristino delle coordinate; ridimensionamento; responsività |
| Trasversali | Licenza e maturità; integrazione con un framework (non ancora scelto); supporto all'assistente AI (T8) |

### Esiti dei test T0–T7

| Test | Cosa verifica | Esito | Risultato |
|---|---|---|---|
| T0 | Versioni caricate | Info | ECharts 6.1.0, Plotly 4.3.1, Simple Table disponibile |
| T1a | Pivot DuckDB uguale a `/db/fatturato` (anno 2025) | Superato | 8 canali coincidenti |
| T1b | Totale generale della pivot di Simple Table | Superato | Pivot attiva con 9 righe (coerenti con 8 canali più i totali); il totale atteso 10.725.806.281,29 compare tra i valori delle righe pivot, non è stato rilevato nel testo disegnato |
| T2 | Pivot client-side di Simple Table al crescere delle righe | Superato fino a 100.000 | 10.000 righe: 169 ms; 100.000 righe: 779 ms (blocco massimo del thread 888 ms); 500.000 righe (solo stress): 3.300 ms (blocco massimo 3.606 ms). Soglia proposta: 2.000 ms |
| T3 | Cambio tema senza ricaricare | Superato | 452 ms andata e ritorno; resta da controllare a occhio che i quattro componenti cambino aspetto |
| T4a | Esportazione CSV di Simple Table | Superato | Avviata con `getAPI().exportToCSV()`; XLSX e PDF non risultano documentati |
| T4b | Esportazione di Tabulator | Superato | Avvio di CSV in 8 ms, XLSX in 67 ms, PDF in 67 ms (richiedono SheetJS e jsPDF) |
| T5 | Layout completo dopo uno spostamento | Superato | 4 widget su 4, con il tipo corretto per `simple-table` |
| T6 | ECharts e Plotly mostrano gli stessi valori | Superato | 8 punti per libreria; somma 2.835.208.827,21, uguale al totale dell'API |
| T7 | Latenza di `/db/fatturato` in parallelo (informativo) | Info | Vedi tabella sotto |

| Richieste parallele | Richieste | p50 | p95 | Tempo totale |
|---|---|---|---|---|
| 1 | 5 | 1.100 ms | 1.609 ms | 6.128 ms |
| 5 | 25 | 807 ms | 1.465 ms | 6.864 ms |
| 20 | 100 | 2.876 ms | 5.389 ms | 26.786 ms |

Con 20 richieste in parallelo la latenza cresce in modo evidente. Il dato riguarda il backend e non le librerie, ma pesa sull'architettura complessiva.

### Grafici standard e gauge: ECharts e Plotly.js

Entrambe le librerie realizzano barre, linee e torta con gli stessi dati (T6) e supportano personalizzazione di colori, assi, legende e tooltip. Per la gauge ECharts offre una serie dedicata con lancetta, intervalli colorati e valore; Plotly usa la traccia `indicator` in modalità `gauge+number`, con scale e soglie. In Plotly le soglie colorate di partenza erano pastello e poco leggibili sullo sfondo scuro, quindi sono state rese dipendenti dal tema. Il cambio di tema a caldo è possibile in entrambe (T3): ECharts richiede di ricreare l'istanza, Plotly aggiorna il layout.

I test non hanno evidenziato differenze funzionali rilevanti per i requisiti RFOB4.1–4.3 e RFOB4.5. Restano non misurati il peso del bundle e il supporto alle mappe (RFOB4.8), su cui ECharts ha un supporto documentato.

### Tabelle e pivot: Tabulator e Simple Table

| Aspetto | PivotSpec + Tabulator | Simple Table |
|---|---|---|
| Calcolo della pivot | DuckDB, lato server: il browser riceve solo dati aggregati | Nel browser, su righe già aggregate (pivot dalla versione 4.0) |
| Correttezza | T1a superato su 8 canali | T1b superato; totali di riga e di colonna integrati |
| Volumi | La query resta in DuckDB; il numero di righe inviate è controllato dalla specifica (`limite`) | Adatta fino a 100.000 righe (T2: 779 ms); a 500.000 il thread si blocca 3,6 s |
| Misure non additive | Corrette, perché calcolate in SQL | Da gestire: sul cubo già aggregato media e conteggi distinti non sono ricalcolabili |
| Esportazione | CSV, XLSX e PDF (avvio verificato, contenuto da verificare) | Solo CSV |
| Interfaccia pivot | Da costruire (modulo di configurazione o assistente AI) | Pannello per spostare i campi tra righe, colonne e valori, non verificato nei test |
| Tema | Cambio del foglio di stile | Temi chiaro e scuro integrati |
| Maturità e licenza | MIT, progetto consolidato | MIT dalla 4.3.2; la licenza è cambiata più volte nel 2026 e le opzioni sono state rinominate in una versione patch: servono versioni fissate e verifica del file di licenza |

La stessa pivot è descritta dalla specifica JSON `dashboard-spec.json`, validata dal backend con Pydantic prima di interrogare DuckDB; nessuna delle due librerie calcola la pivot sul fatto.

### Layout: GridStack.js

| Verifica | Esito | Come |
|---|---|---|
| Salvataggio e ripristino delle coordinate | Superato: 4 widget su 4 mantenuti | Automatico (T5 di `tests.js`) e manuale, con un riquadro «Sposta» sulla card |
| Ridimensionamento di larghezza e altezza | Superato | Manuale, con un riquadro di ridimensionamento sulla card |
| Responsività su desktop, tablet e smartphone | Superato | Manuale |

Ridimensionamento e responsività non hanno un test automatico, e i loro esiti non sono salvati da uno script: conviene allegare alla issue gli screenshot delle tre dimensioni di schermo. GridStack lavora su una griglia a 12 colonne, la stessa usata dalla specifica v2 dell'assistente AI (x, y, larghezza, altezza). Il pannello `ai/ai.html` però disegna le sezioni con una griglia CSS e non con GridStack: l'integrazione tra specifica v2 e GridStack non è ancora provata. react-grid-layout non è stato testato perché il framework non è ancora stato scelto: è la scelta naturale se si adotterà React, mentre GridStack è indipendente dal framework.

### Test T8: integrazione con l'assistente AI

T8 non valuta le librerie di rendering, ma verifica che la specifica tipizzata (sezioni per azienda e card `kpi`, `bar`, `line`, `pie`, `gauge`, `table`, `pivot`) possa essere modificata da un modello in linguaggio naturale. Il pannello `ai/ai.html` disegna tutte le tipologie di card con ECharts e Tabulator. Il test è automatico (`tests/ai/run_test8.py`): 20 turni per ripetizione, sezioni protette, rifiuti e chiarimenti, e produce un report in `out/test8/`.

Esito con `gpt-6.1-terra` (OpenAI), 5 ripetizioni da 20 turni, per un totale di 100 turni:

| Metrica | Valore |
|---|---|
| Turni superati | 99 su 100 |
| Risposte valide al primo tentativo | 99% (1 retry in tutto) |
| Errori di schema, layout non validi, violazioni delle sezioni protette | 0 |
| Latenza mediana / 95° percentile | 3.876 ms / 7.591 ms |
| Token in ingresso / in uscita | 214.594 / 18.639 |
| Stati finali distinti sulle 5 ripetizioni | 4 |

Per categoria, ogni categoria ha pass-rate 1,0 tranne l'eliminazione (0,8): l'unico turno non superato (turno 17, prima ripetizione) è un'eliminazione in cui il modello ha indicato due volte un identificatore inesistente, e lo stato è rimasto invariato. Gli stati finali variano perché a parità di richiesta il modello sceglie titoli e identificatori diversi: le verifiche del test riguardano quindi la struttura e non il testo esatto.

Il test è parziale: ha coinvolto un solo provider e un solo modello, e il costo non è stato calcolato (i prezzi in `config.yaml` sono vuoti). È strutturato per essere ampliato: `--providers openai,anthropic` confronta più provider con lo stesso scenario, e per confrontare due modelli dello stesso provider si lancia il test due volte cambiando `OPENAI_MODEL` o `ANTHROPIC_MODEL` nel `.env`, ottenendo due report separati.

### Scelta motivata

| Ambito | Scelta | Alternativa | Motivazione |
|---|---|---|---|
| Grafici e gauge | **Apache ECharts** | Plotly.js | Copre barre, linee, torta e gauge con gli stessi valori di Plotly (T6). Con una sola libreria si evita di duplicare temi, esportazioni e manutenzione; Plotly non offre, per i requisiti attuali, un vantaggio concreto che giustifichi due motori grafici |
| Tabelle e pivot | **PivotSpec + Tabulator**, con la pivot calcolata da DuckDB | Simple Table | La pivot è calcolata dove stanno i 10,25 milioni di righe ed è verificata (T1a); Tabulator esporta in CSV, XLSX e PDF e ha licenza e storia stabili. Simple Table è un'alternativa credibile (pivot corretta e veloce fino a 100.000 righe, temi e CSV integrati), ma lavora solo su un cubo già aggregato, non esporta in XLSX e PDF e ha un percorso di licenza e API meno stabile |
| Layout | **GridStack.js** | react-grid-layout | Indipendente dal framework, già verificato su coordinate, ridimensionamento e responsività. Con React react-grid-layout sarebbe da valutare |

Due considerazioni completano la scelta delle tabelle:

- **Esportazione.** L'esportazione dell'intera dashboard in PDF (RFOB6.1) non è fornita da nessuna delle librerie: servirà comunque una soluzione dedicata, per esempio lato server. Il vantaggio di Tabulator riguarda quindi soltanto l'esportazione delle singole tabelle.
- **Volumi.** Il limite osservato a 500.000 righe è rilevante solo in parte, perché l'obiettivo della dashboard è presentare dati aggregati e non tabelle di quella dimensione. Il criterio di accettazione resta quello dei 100.000 righe di T2.

Simple Table va rivalutata se Ergon richiederà che l'utente scelga i campi della pivot direttamente nell'interfaccia, su dati pre-aggregati di dimensioni contenute.

### Limiti e prossimi passi

- Mappe geografiche (RFOB4.8): sperimentate con Leaflet ed ECharts e approvate dalla proponente come mappa a bolle su OpenStreetMap (D79); la card `map` non è ancora collegata all'assistente AI (vedi *Sperimentazione delle mappe geografiche*).
- Confronto tra modelli e provider con T8, a partire da Anthropic.
- Licenza di Simple Table da verificare nel file `LICENSE` della versione che si intende adottare.

## Progettazione della scheda KPI

**Bozza** per la issue [#115](https://github.com/byteclubunipd/Progetto-SWE/issues/115). Questa parte definisce il contenuto e il comportamento della scheda (requisiti), la divisione dei compiti tra backend e frontend (architettura), la soluzione tecnica proposta, i criteri di accettazione e gli esiti del prototipo.

Riferimenti: RFOB4.4 (indicatori KPI), RFOB4.16 (indicatori minimi delle schede KPI), RFOB4.9 (configurazione dei widget), RQOB1 (desktop e tablet), RQDE1 (coerenza dei valori), RQDE3 (tema chiaro e scuro), RVOB3 (livello dati non esposto al frontend). Le formule degli indicatori sono quelle di Ergon, nella sezione *Indicatori calcolati* di `data/docs/documentazione_dataset.html`.

### Situazione di partenza

Prima di questa issue la specifica v2 prevedeva la card `kpi` in forma minima:

- mostra solo titolo e valore, senza periodo, confronto, stato o trend;
- l'unica misura è `fatturato_netto`;
- un risultato assente diventa 0 in `dati_widget` (`app.py`), quindi "nessun dato" e "valore zero" non si distinguono; vale anche per la gauge;
- `ai/ai.js` formatta ogni valore in euro senza decimali.

### Contenuto della scheda

| Campo | Obbligatorio | Descrizione |
|---|---|---|
| Titolo | Sì | Nome dell'indicatore o titolo scelto dall'utente |
| Valore | Sì | Indicatore nel periodo selezionato (AC, anno corrente, nella documentazione di Ergon) |
| Unità di misura | Sì | Euro, percentuale, quantità o conteggio; dipende dall'indicatore |
| Periodo | Sì | Periodo a cui si riferisce il valore, per esempio "gen–nov 2026" |
| Variazione | No | % Delta rispetto all'anno precedente (AP), con il periodo di confronto |
| Stato | No | Variazione favorevole, sfavorevole o neutra |
| Trend | No | Andamento mensile dell'indicatore nel periodo, con assi; se è richiesto anche il confronto, sullo sfondo in grigio tratteggiato l'andamento dello stesso periodo dell'anno precedente |

Gli indicatori sono i cinque richiesti da RFOB4.16, che coprono tutti i tipi di unità:

| Indicatore | Formula di Ergon | Unità | Un aumento è |
|---|---|---|---|
| Fatturato netto | Fatturato lordo − valore sconto − valore reso | € | favorevole |
| % margine medio ponderato | (Fatturato netto − costo medio ponderato) / fatturato netto × 100 | % | favorevole |
| Quantità (peso) | Venduto − reso + omaggio, in peso | kg | favorevole |
| Numero di intestatari | Conteggio distinto degli intestatari | conteggio | favorevole |
| Numero di articoli | Conteggio distinto degli articoli venduti | conteggio | favorevole |

I primi quattro sono stati scelti all'inizio della sperimentazione e confermati dalla proponente (D78). Il numero di articoli è stato aggiunto dopo, perché RFOB4.16 lo richiede: sul database di Ergon vale 294 a gennaio–ottobre 2026, +14,0% rispetto ai 258 dello stesso periodo del 2025.

Per altri indicatori, come la percentuale di reso, un aumento è sfavorevole: il verso va quindi definito nel catalogo per ciascun indicatore. I costi del dataset sono sintetici, perciò il margine serve a provare la scheda e non ha valore di analisi.

### Regole di calcolo

1. **Dopo l'aggregazione.** Percentuali e conteggi distinti si calcolano sull'intero periodo, mai sommando o mediando i valori mensili.
2. **Variazione.** % Delta = (AC − AP) / |AP| × 100, sui valori non arrotondati. Il valore assoluto al denominatore è stato indicato dalla proponente (VE 2026-12-23, D78): con AP negativo il segno della percentuale resta quello di AC − AP. Per gli indicatori già in percentuale si mostra la differenza AC − AP in punti percentuali.
3. **Stessi mesi.** AP usa gli stessi filtri e gli stessi mesi di AC, un anno prima. I dati del 2026 arrivano a novembre: il confronto va fatto con gennaio–novembre 2025, altrimenti risulterebbe un calo falso.
4. **Periodi oltre 12 mesi.** La variazione non si calcola, perché AC e AP si sovrapporrebbero.
5. **Stato.** Dipende dal segno di AC − AP e dal verso dell'indicatore; è neutro se la differenza è zero. Non sono previste soglie inserite a mano (D78): vedi *Confronto con un obiettivo*, sotto.

### Casi limite

| Caso | Comportamento |
|---|---|
| Valore negativo | Segno meno davanti al valore; il colore resta riservato allo stato |
| Valore zero | Si mostra `0` con l'unità: è un dato valido |
| Nessun dato nel periodo | Si mostra `—` con il testo "Nessun dato nel periodo", mai `0` |
| AP assente o zero | Valore visibile, variazione sostituita da "Confronto non disponibile" |
| AP negativo | Percentuale calcolata con il valore assoluto al denominatore (D78): con AC 5.000 € e AP −10.000 € la variazione è +150%, favorevole |
| AP zero o negativo per un indicatore in percentuale | La differenza in punti percentuali resta valida e si mostra |
| Denominatore zero (indicatori in percentuale) | Trattato come valore assente |
| Valore molto grande | Da un milione in su forma abbreviata, con il valore completo nel tooltip e accessibile da tastiera e screen reader |
| Mese senza dati nel trend | Interruzione della linea, non un punto a zero; un mese isolato tra due vuoti si mostra come punto |
| Caricamento o errore | Stati distinti da "nessun dato"; in caso di errore la scheda propone di riprovare |

I numeri seguono il formato italiano: importi e quantità senza decimali quando sono scritti per intero, percentuali con un decimale.

### Divisione dei compiti

| Componente | Compiti |
|---|---|
| Specifica della dashboard | Conserva la configurazione della scheda: indicatore, periodo, confronto e trend attivi o no. Non contiene i dati |
| Catalogo degli indicatori (backend) | Per ogni indicatore: formula SQL, unità, decimali e verso |
| Backend | Valida la specifica, interroga DuckDB, calcola valore, variazione, stato e trend |
| Frontend | Formatta i numeri, sceglie cosa mostrare in base allo spazio, applica il tema e gestisce caricamento ed errori |

Il calcolo sta nel backend per tre motivi: il livello dati non va esposto al frontend (RVOB3), la proponente consiglia l'aggregazione lato server (VE 2026-12-14, D37) e dashboard, esportazioni e assistente AI usano così gli stessi valori (RQDE1). L'assistente AI modifica solo la configurazione, non l'aspetto grafico (D39).

```
specifica della scheda → POST /db/widget-data → validazione → catalogo → DuckDB
                                                                           ↓
        scheda KPI ← formattazione e tema ← valore, variazione, stato, trend
```

### Contratto dei dati

Come deciso nel gruppo, la scheda usa `POST /db/widget-data`, lo stesso endpoint delle altre card, che calcola anche variazione, stato e trend. Il catalogo e i calcoli sono in `kpi.py`. Campi della richiesta:

| Campo | Valori | Note |
|---|---|---|
| `periodo` | `{"da": "AAAA-MM", "a": "AAAA-MM"}` | Formato anno-mese concordato nel gruppo; vale per tutte le card, pivot compresa. `anni` resta accettato, ma non insieme a `periodo` |
| `misura` | `fatturato_netto`, `margine_medio_perc`, `quantita_peso`, `nr_intestatari` | Le altre card accettano solo `fatturato_netto` |
| `confronto` | `anno_precedente` o assente | Solo `kpi` |
| `trend` | `true` o assente | Solo `kpi` |

Se il periodo va oltre l'ultimo mese con dati, il backend lo ferma a quel mese e restituisce il periodo effettivo. Così il confronto con l'anno precedente avviene a parità di mesi (K4). Esempio di risposta, con valori inventati:

```json
{
  "tipo": "kpi",
  "misura": "fatturato_netto",
  "unita": "EUR",
  "decimali": 0,
  "periodo": { "da": "2026-01", "a": "2026-11" },
  "valore": 1250000.0,
  "confronto": {
    "periodo": { "da": "2025-01", "a": "2025-11" },
    "valore": 1000000.0,
    "delta": 250000.0,
    "delta_percentuale": 25.0,
    "stato": "favorevole",
    "trend": [
      { "mese": "2025-01", "valore": 98000.0 },
      { "mese": "2025-02", "valore": 101000.0 }
    ]
  },
  "trend": [
    { "mese": "2026-01", "valore": 110000.0 },
    { "mese": "2026-02", "valore": null }
  ]
}
```

- `valore` è `null` quando non ci sono dati e `0` solo quando il risultato è zero.
- `confronto.trend` c'è solo se sono richiesti sia il confronto sia il trend: ha gli stessi mesi di `trend`, un anno prima, così i due andamenti si sovrappongono mese per mese.
- Con `confronto.trend`, ogni mese di `trend` ha anche un proprio `confronto` (`delta`, `delta_percentuale`, `stato`) rispetto allo stesso mese dell'anno precedente, calcolato con le stesse regole della variazione sul periodo. Il tooltip del grafico lo mostra senza calcolare nulla nel frontend.
- `confronto` e `trend` sono assenti se non richiesti. Se il confronto è richiesto ma non calcolabile, `delta_percentuale` e `stato` sono `null`.
- Per gli indicatori in percentuale il frontend mostra `delta`, espresso in punti percentuali, e `delta_percentuale` è `null`.
- I numeri viaggiano senza formattazione; `unita` e `decimali` dicono al frontend come mostrarli.
- Anche la gauge restituisce `valore: null` quando non ci sono dati, invece di `0`.

### Adattamento allo spazio

Le taglie sono quelle già definite in `dashboard_v2.py`:

| Taglia | Colonne × righe | Contenuto |
|---|---|---|
| S | 3 × 2 | Titolo, valore con unità, periodo |
| M | 4 × 2 | Come S, più variazione e stato |
| L, XL | 6 × 3, 12 × 3 | Come M, più trend con assi e andamento dell'anno precedente |

Se lo spazio non basta si nasconde prima il trend e poi la variazione; titolo, valore, unità e periodo restano sempre visibili. Lo stato è indicato da freccia e testo oltre che dal colore, e i colori cambiano con il tema.

### Confronto tra le soluzioni tecniche

Sono state confrontate tre soluzioni:

- **A. Solo componente UI:** testi, numeri e freccia in HTML e CSS; la sparkline è un piccolo SVG scritto dal gruppo.
- **B. Solo ECharts:** l'intera scheda, testi compresi, è disegnata da ECharts.
- **C. Mista:** testi e numeri in un componente UI, ECharts soltanto per la sparkline.

| Criterio | A. Solo UI | B. Solo ECharts | C. Mista |
|---|---|---|---|
| Testi lunghi e adattamento allo spazio | Gestiti dal browser con il CSS | Posizioni e dimensioni da calcolare nelle opzioni del grafico | Come A |
| Accessibilità | Testo reale, letto dagli screen reader; il valore completo può ricevere il focus | Il contenuto è un'immagine con una descrizione (`aria`); nessuna gestione del focus da tastiera | Come A; la sparkline è decorativa e il suo contenuto va riassunto in testo |
| Tema chiaro e scuro | CSS | Colori da passare nelle opzioni del grafico | CSS per i testi; per la sparkline si aggiornano i colori con `setOption`, senza ricreare l'istanza (verificato nel prototipo) |
| Trend | Da sviluppare: scala, interruzioni, tooltip | Già disponibile | Già disponibile |
| Coerenza con gli altri grafici | Stile da riprodurre a mano | Stessa libreria | Stessa libreria |
| Peso aggiuntivo | Circa 0,3 kB per un SVG minimo, senza tooltip | Nessuna libreria nuova | Nessuna libreria nuova |
| Codice da mantenere | Componente e sparkline | Opzioni del grafico, più complesse per i testi | Componente e opzioni della sparkline |

Controlli svolti su ECharts 6.1.0 (licenza Apache 2.0), senza realizzare la scheda:

- **Peso.** Con i soli moduli per linee, barre, torta e gauge ECharts pesa circa 201 kB compressi, contro i 383 kB della libreria completa caricata oggi dalla PoC. Serve comunque per i grafici, quindi la sparkline non aggiunge una dipendenza.
- **Mesi senza dati.** Con un valore `null` la linea si interrompe, come richiesto. Un mese isolato tra due vuoti però non si vede se i simboli sono disattivati (`showSymbol: false`): va mostrato come punto.
- **Accessibilità.** Con l'opzione `aria` il grafico riceve `role="img"` e una descrizione testuale; nel codice della libreria non risulta alcuna gestione del focus da tastiera.

Il tempo di disegno con molte schede è stato misurato con il prototipo statico (K12, sotto). Le altre valutazioni della tabella sono qualitative.

**Soluzione proposta: C, mista.** La scheda è un componente UI autonomo, che funziona anche senza grafico; la sparkline ECharts è una parte facoltativa, creata solo nelle taglie L e XL quando il trend è attivo.

- La B è esclusa perché la scheda è soprattutto testo: ECharts renderebbe più difficili adattamento e accessibilità senza un vantaggio.
- La A resta l'alternativa se la sparkline in ECharts risultasse lenta con molte schede; il prototipo non lo ha evidenziato (K12). Cambierebbe solo la parte interna della sparkline, non il contratto dei dati.
- La scelta vale con qualunque framework, quindi non dipende dalla [#97](https://github.com/byteclubunipd/Progetto-SWE/issues/97).

### Criteri di accettazione del prototipo

Il prototipo è accettato se supera tutte le verifiche. Va provato prima con dati statici, che riproducono la risposta del contratto, e poi con i dati di `POST /db/widget-data`.

| # | Verifica | Esito atteso |
|---|---|---|
| K1 | Dati statici per i quattro indicatori iniziali | Titolo, valore, unità e periodo corretti per €, %, kg e conteggio |
| K2 | Dati dinamici dal backend | Stesso componente, senza modifiche; il fatturato netto di un anno intero coincide con il `totale` di `/db/fatturato`, salvo gli arrotondamenti |
| K3 | Confronto con l'anno precedente | % Delta uguale al calcolo fatto con una query separata; punti percentuali per gli indicatori in percentuale |
| K4 | Periodo gennaio–novembre 2026 | Confronto con gennaio–novembre 2025, non con l'anno intero |
| K5 | Valore negativo, zero, assente, oltre il miliardo | Comportamento della tabella *Casi limite*; "nessun dato" distinto da `0` |
| K6 | AP assente, zero o negativo (per gli indicatori in percentuale solo assente) | Con AP assente o zero "Confronto non disponibile", con il valore ancora visibile; con AP negativo la percentuale con \|AP\| al denominatore (D78) |
| K7 | Trend con un mese vuoto e un mese isolato | Linea interrotta; mese isolato visibile come punto |
| K8 | Taglie S, M, L e XL, su desktop e tablet | Contenuto previsto per la taglia, nessun testo tagliato o sovrapposto |
| K9 | Cambio di tema senza ricaricare la pagina | Testi e sparkline adottano il tema; contrasto di almeno 4,5:1 per i testi (3:1 se grandi) e 3:1 per gli elementi grafici |
| K10 | Accessibilità | Nessuna violazione axe; valore completo raggiungibile da tastiera; stato comprensibile senza il colore |
| K11 | Caricamento ed errore del backend | Stati distinti tra loro e da "nessun dato"; possibilità di riprovare |
| K12 | Dashboard con 30 schede con trend | Tempo di disegno misurato e riportato; nessuna soglia fissata, serve a confermare la sparkline in ECharts |
| K13 | Altre card dopo la modifica dell'endpoint | Barre, linee, torta, gauge, tabella e pivot funzionano come prima; la gauge gestisce il valore assente |

K4 richiede il periodo in formato anno-mese, da applicare in modo uniforme con i filtri della [#118](https://github.com/byteclubunipd/Progetto-SWE/issues/118). Le verifiche sui calcoli (K2–K7, per la parte del backend) e K13 vanno automatizzate con `pytest`, quando possibile.

### Ordine di realizzazione

1. **Subito, con dati statici:** scheda, casi limite, trend, taglie, temi e accessibilità (K1, K5–K12). Non dipende da altre issue: bastano risposte di esempio nel formato del contratto.
2. **Dopo l'accordo sull'endpoint:** catalogo degli indicatori, estensione di `POST /db/widget-data` e confronto su anni interi (K2, K3, K13).
3. **Con il periodo in formato anno-mese, coordinato con la [#118](https://github.com/byteclubunipd/Progetto-SWE/issues/118):** confronto a parità di mesi (K4).

Finché la [#97](https://github.com/byteclubunipd/Progetto-SWE/issues/97) è aperta, il prototipo si può realizzare in JavaScript senza framework, come il resto della PoC. Fino al punto 3 il 2026 non va confrontato con il 2025 intero: la scheda mostra "Confronto non disponibile".

### Prototipo

Il frontend del prototipo è in `frontend/kpi/`, in JavaScript senza framework; il calcolo è in `kpi.py`:

| File | Contenuto |
|---|---|
| `formato.js` | Formattazione di valori, periodo, variazione e trend: funzioni senza DOM |
| `kpi.js` | Componente della scheda (`creaSchedaKpi`), con stati di caricamento, errore e nessun dato |
| `kpi.css` | Stile e colori dei due temi |
| `esempi.js` | Risposte di esempio nel formato del contratto, con valori inventati, per i casi che il dataset non contiene |
| `index.html`, `pagina.js` | Pagina di prova: una sezione con i dati reali del backend, le altre con i dati di esempio |
| `kpi.test.mjs` | Verifiche automatiche di formattazione e contrasti |
| `../../kpi.py`, `tests/ai/test_widget_kpi.py` | Catalogo, calcolo nel backend e relativi test |

#### Come provarlo

Prerequisiti: ambiente Python e database creati come nelle sezioni *Preparazione* e *Creazione del database*, e Node.js 22 o successivo per i test del frontend. Tutti i comandi si eseguono dalla cartella `PoC`.

1. **Test automatici**, senza browser né server:

   ```bash
   source .venv/bin/activate
   pytest tests/ai/test_widget_kpi.py        # calcolo nel backend, su un database di prova
   pytest                                    # tutta la PoC, per controllare che le altre card funzionino come prima
   node --test frontend/kpi/kpi.test.mjs     # formattazione e contrasti
   ```

2. **Backend**, in un primo terminale:

   ```bash
   source .venv/bin/activate
   uvicorn app:app --reload
   ```

3. **Pagina di prova**, in un secondo terminale (la porta deve essere 5173: il backend accetta richieste solo da lì):

   ```bash
   python -m http.server 5173
   ```

4. Aprire `http://127.0.0.1:5173/frontend/kpi/index.html` e controllare:
   - *K1–K4 · I cinque indicatori, con i dati reali*: i cinque indicatori su gennaio–ottobre 2026, confrontati con gennaio–ottobre 2025. Novembre è escluso perché incompleto (vedi *Ultimo mese parziale*);
   - le altre sezioni, con dati di esempio inventati, per i casi che il dataset non contiene: valori negativi, mesi senza dati, taglie, caricamento ed errore;
   - il passaggio del mouse su un mese del grafico, che mostra il valore dei due anni e la variazione di quel mese;
   - il tema: la pagina parte con quello del sistema operativo e lo segue se cambia; il pulsante in alto a destra passa all'altro tema senza ricaricare la pagina;
   - il tasto Tab sui valori abbreviati, che mostra il valore completo;
   - il pulsante **Disegna 30 schede**, che ripete la misura di K12.

Se la sezione *K1–K4* mostra "Backend non raggiungibile", il backend non è avviato o non risponde su `http://127.0.0.1:8000`; le altre sezioni funzionano comunque, perché non usano il backend.

#### Esiti del 2026-12-18

Prove svolte con Firefox 147 in modalità headless e con il database di Ergon, su un solo computer; i tempi sono un ordine di grandezza.

| # | Esito | Come |
|---|---|---|
| K1 | Superato | Test automatico: `1,25 Mln €`, `23,4%`, `482.350 kg`, `1.843`; nella pagina i quattro indicatori sono mostrati con i dati reali (la sezione con dati di esempio è stata tolta perché duplicava quella con i dati reali) |
| K2 | Superato | Test automatico; sul database di Ergon il fatturato netto del 2024 e del 2025 coincide con il `totale` di `/db/fatturato` (differenza massima 0,01 € di arrotondamento). Il componente mostra i dati del backend senza modifiche |
| K3 | Superato | Test automatico su dati costruiti a mano: % Delta, punti percentuali per il margine, stato favorevole, sfavorevole e neutro. Una variazione che arrotondata a un decimale vale 0,0 (es. +0,04%) è mostrata come "Invariato", non come favorevole |
| K4 | Superato | Chiedendo gennaio–dicembre 2026 il backend restituisce gennaio–novembre 2026, confrontato con gennaio–novembre 2025. Novembre 2026 è però incompleto: vedi *Ultimo mese parziale*, sotto |
| K5 | Superato | Test automatico e controllo visivo: `-12.450 €`, `0 €`, `—` con "Nessun dato nel periodo", `10,73 Mld €` con il valore completo `10.725.806.281 €` |
| K6 | Superato | Test automatico: AP assente o zero danno "Confronto non disponibile"; con AP negativo la variazione usa \|AP\| al denominatore (AC 120, AP −50: +340%, favorevole; AC 5.000 €, AP −10.000 €: +150%), anche nel tooltip mese per mese; con un indicatore in percentuale e AP negativo la differenza `+5,7 p.p.` resta visibile. Aggiornato il 2026-12-26 dopo D78 |
| K7 | Superato | Controllo visivo: linea interrotta nei mesi vuoti, mese isolato mostrato come punto; assi con mesi e valori, anno precedente in grigio tratteggiato con legenda; il tooltip mostra entrambi i mesi (es. "mar 2026" e "mar 2025"); riassunto testuale di entrambi gli andamenti per gli screen reader |
| K8 | Superato | A 1366, 820 e 500 px di larghezza nessun testo esce dalla scheda e non c'è scorrimento orizzontale; i titoli lunghi sono troncati con "…" e il titolo completo è nel tooltip |
| K9 | Superato | Cambio di tema senza ricaricare: i testi seguono il CSS, la sparkline cambia colore (`#2563eb` → `#60a5fa`). Test automatico dei contrasti: almeno 4,5:1 per i testi, 3:1 per le due linee del trend e per il focus, in entrambi i temi |
| K10 | Superato | axe-core 4.14.1 (WCAG 2.2 AA e best practice) a 1366 e 820 px, nei due temi: 0 violazioni. Restano da controllare a mano le frecce ▲▼■, che axe non valuta: hanno lo stesso colore del testo accanto. Il valore abbreviato è raggiungibile con il tasto Tab e mostra il valore completo; lo stato è scritto anche come testo ("Favorevole", "Sfavorevole", "Invariato") |
| K11 | Superato | Stati di caricamento, errore con "Riprova" e nessun dato distinti tra loro |
| K12 | Superato | 30 schede L con trend, anno precedente e assi: 223–324 ms in cinque misure (la prima è la più lenta). Con la sola linea del periodo corrente erano 116–216 ms |
| K13 | Superato | I test che c'erano prima della #115 passano tutti (vedi *Test*, sotto); sul database di Ergon barre, linee, torta, tabella e pivot rispondono come prima. La gauge restituisce `null` senza dati e il pannello `ai/ai.html` mostra "Nessun dato nel periodo" |

Con il database di Ergon una scheda con confronto e trend risponde in 35–70 ms.

**Ultimo mese parziale.** Il dataset è stato inviato da Ergon a novembre 2026, quindi novembre contiene solo una parte del mese: il 63% delle righe di novembre 2025 e circa metà del fatturato. Nella PoC il confronto gennaio–novembre risulta perciò più negativo del reale: per il fatturato netto −11,0%, contro −7,9% su gennaio–ottobre. Non è un errore di calcolo ma un limite del dataset di prova, che non ha una data giornaliera da cui riconoscere il mese incompleto. Per questo la pagina di prova chiede i dati reali fino a ottobre 2026. Con dati aggiornati regolarmente il problema riguarderebbe solo il mese in corso.

**Estensioni concordate con il gruppo**, tutte retrocompatibili (le richieste con `anni` funzionano come prima):

- **Pivot con `periodo`.** Anche la pivot accetta l'intervallo di mesi; serve `anni` oppure `periodo`. Il vecchio endpoint `POST /db/pivot` non cambia. Un test controlla che `anni` e il `periodo` sugli stessi anni interi diano lo stesso risultato.
- **Assistente AI.** Lo schema delle operazioni (`dashboard_v2.py`) e il prompt (`ai_edit.py`) conoscono `periodo`, le cinque misure, `confronto` e `trend`. Il prompt chiede di usare la taglia L quando attiva il trend, anche su una card esistente, perché l'andamento si vede solo nelle taglie L e XL; il turno 22 dello scenario lo verifica. Una richiesta come "aggiungi un KPI del margine rispetto all'anno scorso" diventa una card valida, mentre le misure fuori catalogo (es. margine lordo) restano rifiutate. Quando un'operazione indica `periodo` sostituisce `anni` (e viceversa); cambiando tipo da kpi a un'altra card, i campi solo-kpi vengono tolti. Un test controlla che le misure elencate nel prompt coincidano con il catalogo.
- **Pannello `ai/ai.html`.** Le card KPI usano lo stesso componente del prototipo (`creaSchedaKpi`), con gli stessi colori e lo stesso tema del sistema: valore, variazione e, nelle taglie L e XL, il grafico dell'andamento con l'anno precedente. Prima ogni KPI era mostrato come un numero in euro.
- **Test.** Test Python superati: 95 prima della #115; 112 con la prima versione della scheda; 125 con queste estensioni; 127 dopo l'unione con `develop`, che ha portato il test dei filtri, e con il test del numero di articoli. Le estensioni aggiungono operazioni e schema dell'assistente, pivot per mese, una card creata dall'assistente e calcolata da `widget-data`, e tre turni nuovi nello scenario (21–23: KPI del margine con confronto, aggiunta del trend, pivot su marzo–giugno). Il test oracolo verifica che lo scenario sia risolvibile; i turni nuovi non sono ancora stati provati con i modelli reali.

Quattro scelte di presentazione fatte dal gruppo. Il prototipo che le contiene è stato mostrato alla proponente il 2026-12-23 (D78), senza chiedere modifiche:

- **Andamento dell'anno precedente sullo sfondo, con la variazione del mese nel tooltip.** Permette di confrontare mese per mese senza leggere i numeri. È una scelta di presentazione basata sul confronto AC/AP già previsto dalla documentazione di Ergon. Quando esiste un obiettivo, la linea grigia mostrerà l'obiettivo al posto dell'anno precedente (D78).
- **Tema del sistema come predefinito**, con un pulsante per passare all'altro; i due temi hanno gli stessi controlli di contrasto.
- **Separatore delle migliaia anche con 4 cifre** (`5.000 €`, `1.843`): con le impostazioni predefinite il formato italiano scrive `5000`, incoerente accanto a `12.450`.
- **Freccia e stato separati:** la freccia indica la direzione della variazione, l'etichetta e il colore indicano se è favorevole. Con un indicatore come la percentuale di reso, una freccia verso l'alto è quindi rossa.

### Decisioni della proponente

All'incontro del 2026-12-23 la proponente ha visto il prototipo e ha risposto alle domande inviate (VE 2026-12-23, D78):

| Domanda | Risposta | Effetto sul prototipo |
|---|---|---|
| Gli indicatori iniziali vanno bene? | Sì, sono i più usati; fatturato e margine sono i fondamentali | Catalogo confermato. In seguito l'Analisi dei Requisiti ha fissato gli indicatori minimi in RFOB4.16, che comprende anche il numero di articoli: aggiunto |
| Servono soglie od obiettivi? | Un obiettivo (es. il budget mensile di fatturato) di norma è già nel gestionale e prende il posto dell'anno precedente; non serve inserirlo a mano | Nessuna soglia manuale; il contratto è predisposto per un obiettivo, vedi sotto |
| È utile il confronto con il mese precedente? | Può interessare ma non è essenziale: il riferimento è l'anno precedente, anche per la stagionalità | Resta solo `anno_precedente`; altri periodi facoltativi, non realizzati |
| Come trattare AP negativo? | Valore assoluto al denominatore | Fatto: `kpi.py`, esempi e test aggiornati |

#### Confronto con un obiettivo

Il dataset di prova non contiene budget né obiettivi (nessuna tabella o colonna in `raw` e `dwh`), quindi il confronto con l'obiettivo non è realizzato nella PoC. Il contratto lo accoglie senza modifiche alla scheda:

- `confronto` accetterà un secondo valore, `obiettivo`, accanto ad `anno_precedente`;
- la risposta mantiene la stessa forma: `confronto.valore` è l'obiettivo del periodo, `confronto.trend` l'obiettivo mese per mese, e variazione e stato si calcolano con le stesse regole;
- il frontend cambia solo l'etichetta della linea grigia e della variazione ("rispetto all'obiettivo").

Va definito, quando arriveranno i dati, da quale tabella del gestionale si legge l'obiettivo e a quale livello (mese, indicatore, eventuali filtri).

### Decisioni del gruppo

Confermati il formato anno-mese, il calcolo in `POST /db/widget-data`, l'estensione di `periodo` alla pivot e l'aggiornamento dell'assistente AI (fatti, vedi sopra; collegati alla [#118](https://github.com/byteclubunipd/Progetto-SWE/issues/118)).

## Requisito delle mappe geografiche

Analisi per la issue [#116](https://github.com/byteclubunipd/Progetto-SWE/issues/116). La sperimentazione delle librerie e il prototipo sono nella [#117](https://github.com/byteclubunipd/Progetto-SWE/issues/117).

### Che cosa intende la proponente

Nel SAL del 2026-12-14 (verbale VE_2026-12-14, decisione 40) Ergon ha chiarito che si intendono **mappe in stile Google Maps**. A partire da latitudine, longitudine e un valore numerico si mostra un marker nella posizione corrispondente. L'esempio d'uso è il responsabile della logistica che vede:

- le consegne della giornata;
- la distribuzione dei clienti sul territorio;
- il mezzo che servirà ciascun punto.

Le mappe sono un requisito da sviluppare **tra gli ultimi**.

### Dati geografici disponibili

Misure fatte sul database della PoC, anno 2025 (`dwh`):

| Dato | Dove | Copertura |
|---|---|---|
| Latitudine e longitudine | `dim_anacli`, collegata a `fact_fatturato` come punto di consegna (`sk_id_punto_consegna`) o intestatario (`sk_id_intestatario`) | 2.363 clienti su 4.226 (2.240 in Italia). Nel 2025: 835 punti di consegna attivi su 1.493, pari al **57%** del fatturato netto; per intestatario il 60% |
| Provincia | `dim_anacli` → `dim_tabprov` (150 province) | **89%** del fatturato netto 2025; il resto ha provincia "N/D" |
| Regione e paese | `dim_anacli` | Clienti soprattutto in Italia, ma anche esteri (Germania, Gran Bretagna, Francia, …) |
| Zona di vendita | `fact_fatturato` → `dim_tabzone` | Presente su ogni riga del fatto |

Nella documentazione del dataset il valore 0 indica coordinate sconosciute. Una query che unisce fatto e clienti per un anno impiega 25–35 ms.

### Limiti del dataset

- **Coordinate approssimate.** Per anonimizzare i clienti, latitudine e longitudine sono spostate casualmente di alcuni km. Vanno bene per una vista nazionale o regionale, non per lo zoom a livello di strada.
- **Niente dati di logistica.** Il fatto è aggregato per mese: non ci sono consegne giornaliere, date di consegna né mezzi. L'esempio di Ergon non si può riprodurre con questo dataset. Si può mostrare la distribuzione dei clienti sul territorio, con un indicatore come valore (fatturato netto, quantità). Secondo la proponente questi dati potrebbero arrivare in futuro (D79): vedi *Predisposizione per la logistica*, sotto.
- **Coordinate mancanti.** Il 43% del fatturato 2025 viene da punti di consegna senza coordinate. Può capitare anche nei dati reali (D79): i clienti senza coordinate sono un dato mancante, e la mappa lo dice con una nota "N punti senza posizione, X% del valore", per non far sembrare completi dati che non lo sono.
- **Assistente AI.** Prima della #117 `dashboard_v2.py` e il prompt dell'assistente dicevano che non esistono dimensioni geografiche. Con la #117 le coordinate sono collegate alla card `map` del backend; l'assistente continua a rifiutare le mappe, ma il motivo è che il collegamento non è ancora stato deciso, non la mancanza di dati (vedi *Card `map` nel backend*).

### Tipi di mappa

| Tipo | Che cosa mostra | Dati necessari | Pertinenza |
|---|---|---|---|
| Marker o bolle | Un punto per cliente; la dimensione o il colore della bolla dipende dal valore | Latitudine, longitudine, valore | È quella richiesta da Ergon |
| Marker raggruppati (clustering) | I punti vicini si uniscono in un unico simbolo con il numero di punti, che si separa con lo zoom | Come sopra | Necessaria con centinaia di punti: 835 punti attivi nel 2025 si sovrappongono nella vista nazionale |
| Mappa di densità (heatmap) | Dove si concentrano clienti o valore | Come sopra | Utile per la distribuzione sul territorio; non mostra i singoli clienti |
| Coropletica per regione o provincia | Ogni area è colorata in base al valore | Codice di provincia o regione e i confini delle aree (GeoJSON) | Copre l'89% del fatturato contro il 57% delle coordinate, ma la proponente l'ha esclusa: gli utenti non la usano (D79). Non prevista |

Per tutte le mappe a marker va scelto lo **sfondo** (le "tile" della cartina). OpenStreetMap è gratuito, ma chiede di citare la fonte e ha limiti d'uso sui propri server. Google Maps richiede una chiave API e, oltre una soglia, è a pagamento. Lo sfondo comporta anche richieste a un servizio esterno dal browser dell'utente. La proponente ha approvato OpenStreetMap (D79).

### Requisiti dei dati per la mappa

Per la card della mappa nella specifica della dashboard servono:

- la **posizione**: punto di consegna oppure intestatario, a scelta dell'utente (confermato con Ergon: servono entrambe);
- il **valore**: uno degli indicatori del catalogo KPI (fatturato netto, quantità, …), aggregato per punto nel periodo scelto;
- il **periodo**, nel formato anno-mese già usato dalle altre card;
- il numero di punti esclusi perché senza coordinate, e la quota di valore che rappresentano.

### Domande

Per Ergon:

1. Le coordinate ci sono per tutti i punti di consegna?

   Perché: nel dataset solo 2.363 clienti su 4.226 hanno latitudine e longitudine; gli altri hanno 0, cioè "sconosciuta". Tradotto in soldi, i punti senza coordinate valgono il 43% del fatturato 2025. Una mappa a marker mostrerebbe quindi poco più di metà del lavoro dell'azienda.

   Cosa cambia:
   - se nei dati reali le coordinate ci sono quasi sempre, il problema riguarda solo il dataset di prova;
   - se mancano davvero, la mappa deve avvisare ("N punti senza posizione, X% del valore") e conviene affiancarle una mappa per provincia, che copre l'89%.

2. Arriveranno dati di logistica, o per ora basta la distribuzione dei clienti?

   Perché: l'esempio di Ergon era il responsabile della logistica che vede le consegne del giorno e il mezzo che servirà ogni punto. Il dataset però è aggregato per mese: non ha consegne giornaliere, date di consegna né mezzi. Con questi dati si può mostrare solo dove sono i clienti e quanto valgono, per esempio una bolla grande per chi fattura di più.

   Cosa cambia:
   - se i dati di logistica arriveranno da altre tabelle, la mappa va progettata per accoglierli (filtro per giorno, colore per mezzo);
   - se no, ci si limita alla distribuzione dei clienti, che è molto più semplice.
   
3. Il punto sulla mappa è il punto di consegna o l'intestatario?

   Perché: sono due cose diverse. L'intestatario è chi riceve la fattura, per esempio la sede di una catena di supermercati. Il punto di consegna è dove arriva fisicamente la merce, cioè il singolo negozio o magazzino. Un intestatario può avere molti punti di consegna sparsi sul territorio.

   Cosa cambia:
   - per la logistica ha senso il punto di consegna;
   - per un commerciale che guarda i clienti ha più senso l'intestatario.

   La copertura è simile (57% contro 60%), ma la mappa risultante è diversa.

4. Per lo sfondo va bene OpenStreetMap, o serve Google Maps?

   Perché: sotto i marker serve una cartina con strade e città, fatta di "tile" (tessere) scaricate da un servizio esterno. Ergon ha detto "in stile Google Maps", ma non è chiaro se intendesse proprio Google.
   - OpenStreetMap: gratuito, ma obbliga a citare la fonte e i suoi server pubblici hanno limiti d'uso. Per un prodotto vero servirebbe un fornitore di tile o un server proprio.
   - Google Maps: serve una chiave API e oltre una certa soglia si paga. Qualcuno deve sostenere quel costo: il cliente, Ergon o noi.

   In entrambi i casi il browser dell'utente fa richieste a un servizio esterno, cosa che a un'azienda può interessare per la privacy.

   Cosa cambia: la scelta della libreria nella #117. Leaflet e MapLibre funzionano con OpenStreetMap; Google ha una sua libreria.

5. Una mappa per provincia o regione vi è utile come complemento?

   Perché: è un tipo di mappa diverso da quello chiesto. Invece dei marker, ogni provincia è colorata in base al valore: più scura dove si fattura di più. Non l'hanno chiesta, ma con questo dataset copre l'89% del fatturato contro il 57% delle coordinate, e non ha bisogno di una cartina esterna, quindi niente tile né chiavi API.

   Cosa cambia: se dicono di sì, è una card in più da prevedere, ed è anche la più facile da realizzare, perché ECharts la supporta già. Se dicono di no, ci si concentra sui marker.

### Risposte della proponente

Le domande sono state poste all'incontro del 2026-12-23 (VE 2026-12-23, D79):

| # | Domanda | Risposta | Effetto |
|---|---|---|---|
| 1 | Le coordinate ci sono per tutti i punti di consegna? | Può capitare che manchino anche nei dati reali | I clienti senza coordinate sono trattati come dato mancante: esclusi dalla mappa e segnalati con numero e quota di valore (già nel prototipo) |
| 2 | Arriveranno dati di logistica? | Potrebbero arrivare in futuro, il gruppo ne deve tenere conto | La card va progettata per accoglierli, vedi sotto; per ora si mostra la distribuzione dei clienti |
| 3 | Punto di consegna o intestatario? | Servono entrambi | Il campo `luogo` della card resta a scelta dell'utente (già nel prototipo) |
| 4 | OpenStreetMap o Google Maps? | OpenStreetMap va bene; i clienti sono abituati a Google Maps, ma la scelta è adatta al progetto | Sfondo OpenStreetMap approvato |
| 5 | Una mappa per provincia o regione è utile? | No: è presente in diversi strumenti di BI, ma gli utenti non la usano | Non prevista; la mappa ECharts resta solo come termine di confronto del prototipo |

Decisione: la mappa a bolle con sfondo OpenStreetMap è approvata; i clienti senza coordinate sono un dato mancante; la mappa colorata per provincia o regione non è prevista.

### Predisposizione per la logistica

Con dati di consegna giornalieri la card resterebbe la stessa, con alcune aggiunte compatibili con il contratto attuale:

- il **periodo per giorno**, oltre che per mese, per mostrare le consegne di una giornata;
- un **attributo del punto** usato per il colore della bolla, ad esempio il mezzo, accanto al valore che ne decide la dimensione, con una legenda;
- una **posizione per consegna** invece che per cliente, se le consegne avranno coordinate proprie.

Con migliaia di consegne al giorno il raggruppamento dei punti resta necessario; oltre le decine di migliaia di punti va rivalutata MapLibre (vedi *Libreria consigliata*).

Per il gruppo, ancora aperto: quando collegare la card `map` al catalogo della PoC e all'assistente AI. Data la priorità bassa decisa nel SAL, si propone di farlo quando si svilupperà il requisito.

## Sperimentazione delle mappe geografiche

Sperimentazione per la issue [#117](https://github.com/byteclubunipd/Progetto-SWE/issues/117), a partire dall'analisi del requisito (sezione precedente, #116). Le mappe hanno priorità bassa (VE_2026-12-14, decisione 40): il prototipo è volutamente minimo.

### Librerie candidate

Dati presi dal registro npm e dai file distribuiti dalla CDN jsDelivr il 2026-12-19. Le dimensioni sono quelle dei file per il browser, compressi con gzip.

| Libreria | Versione | Licenza | Peso (gzip) | Sfondo cartografico | Raggruppamento dei punti | Note |
|---|---|---|---|---|---|---|
| **Leaflet** + **Leaflet.markercluster** | 1.9.4 + 2.0.0 | BSD-2-Clause + MIT | 44 kB + 10 kB | Tile raster (es. OpenStreetMap) | Sì, con il plugin | Leaflet 1.9.4 è del 2023; la 2.0 è in beta (2.0.0-beta.6, dicembre 2026). markercluster 2.0 (novembre 2026) supporta entrambe e rende i gruppi accessibili da tastiera |
| **Apache ECharts** (componente `geo`) | 6.1.0 | Apache-2.0 | 0 aggiuntivi (già usata) + confini | No: solo confini da GeoJSON | No | Disegna confini e punti su una proiezione semplice, senza strade né città. Ha zoom e trascinamento |
| ECharts + `echarts-extension-leaflet` | 1.2.2 | MIT | 4 kB + Leaflet | Tramite Leaflet | No | Estensione di terzi, ultima versione dell'aprile 2024: compatibilità con ECharts 6 non garantita |
| **MapLibre GL JS** | 6.23.0 | BSD-3-Clause | 263 kB + 140 kB (worker) | Tile vettoriali, WebGL | Sì, integrato | Adatta a decine di migliaia di punti e a stili personalizzati, tema scuro compreso; serve uno stile vettoriale da un fornitore |
| **OpenLayers** | 10.11.0 | BSD-2-Clause | 291 kB | Raster e vettoriali | Sì, integrato | La più completa (proiezioni, formati GIS); più complessa da usare |

Confini per la mappa ECharts: regioni ISTAT al 1° gennaio 2026, rielaborate da openpolis e distribuite con licenza CC-BY 4.0. La versione TopoJSON pesa circa 100 kB, quella GeoJSON 2,7 MB; la conversione usa `topojson-client` 3.1.0 (ISC). Il file è scaricato da un commit preciso del repository `guglielmo/geojson-italy` (`ba3347d`, 16 agosto 2026), non dal ramo `main`, così non può cambiare senza che ce ne accorgiamo.

**ECharts copre i casi d'uso?** Solo in parte. Mostra punti, valori, tooltip e zoom sui confini delle regioni. Non ha uno sfondo stradale, quindi non è la mappa "in stile Google Maps" chiesta da Ergon, e non raggruppa i punti, che con centinaia di clienti si sovrappongono. Sarebbe adatta alla mappa coropletica per regione o provincia, che però la proponente ha escluso (D79).

### Card `map` nel backend

`POST /db/widget-data` accetta `tipo: "map"`, con lo stesso endpoint e lo stesso periodo delle altre card. Il calcolo è in `mappa.py`.

| Campo della richiesta | Obbligatorio | Descrizione |
|---|---|---|
| `misura` | No | Uno degli indicatori del catalogo KPI; predefinito `fatturato_netto`. La pagina di prova non offre il numero di intestatari: per ogni punto vale quasi sempre 1 (nel 2025 solo 1 punto di consegna su 1.493 ha due intestatari) |
| `luogo` | No | `punto_consegna` (predefinito) o `intestatario`: quale cliente del fatto dà la posizione |
| `periodo` o `anni` | No | Come per le altre card; il periodo si ferma all'ultimo mese con dati |

```json
{
  "tipo": "map", "misura": "fatturato_netto", "unita": "EUR", "decimali": 0,
  "luogo": "punto_consegna", "periodo": { "da": "2026-01", "a": "2026-10" },
  "punti": [{ "id": 123, "nome": "…", "provincia": "VR", "lat": 45.4, "lon": 11.0, "valore": 38555826.0 }],
  "esclusi": { "punti": 604, "valore": 941000000.0, "quota_percentuale": 43.2 }
}
```

- Se il periodo richiesto è tutto successivo ai dati, `periodo` non si inverte: `a` vale almeno `da`, come per la scheda KPI, e i punti sono vuoti.
- `esclusi` conta i clienti senza coordinate (0, 0 o fuori intervallo). `valore` e `quota_percentuale` ci sono solo per gli indicatori sommabili (fatturato, quantità); per percentuali e conteggi distinti sono `null`.
- I clienti senza coordinate sono un dato mancante (D79): non compaiono tra i `punti` ma sono sempre contati in `esclusi`.
- L'assistente AI continua a rifiutare le mappe: la card c'è nel backend, ma collegarla all'assistente è una decisione del gruppo (sezione precedente). Il messaggio di rifiuto non dice più che mancano i dati geografici.

### Prototipo

| File | Contenuto |
|---|---|
| `mappa.py` | Calcolo della card `map` |
| `frontend/mappe/formato-mappa.js` | Funzioni pure: raggio delle bolle, avviso sui punti esclusi, tooltip, riassunto per i lettori di schermo |
| `frontend/mappe/mappa-leaflet.js` | Mappa Leaflet: sfondo OpenStreetMap, bolle, raggruppamento |
| `frontend/mappe/mappa-echarts.js` | Mappa ECharts: confini delle regioni e bolle |
| `frontend/mappe/index.html`, `pagina.js` | Pagina di prova: le stesse risposte disegnate con le due librerie, con filtri su indicatore, posizione e periodo |
| `frontend/mappe/mappe.test.mjs`, `tests/ai/test_widget_mappa.py` | Test del frontend e del backend |

Per provarlo: backend e server statico come nella sezione *Come provarlo* della scheda KPI, poi `http://127.0.0.1:5173/frontend/mappe/index.html`. Test: `pytest tests/ai/test_widget_mappa.py` e `node --test frontend/mappe/mappe.test.mjs`.

La dimensione della bolla segue la radice quadrata del valore, così l'**area** è proporzionale al valore. I punti con valore nullo o negativo hanno il raggio minimo e restano visibili.

### Risultati

Misure con Firefox 147 headless, finestra 1366 × 1000, dati reali gennaio–ottobre 2026 (749 punti di consegna con coordinate, 604 senza).

| Verifica | Leaflet + markercluster | ECharts |
|---|---|---|
| Risposta del backend | 59–96 ms (749 punti, circa 90 kB) | stessa risposta |
| Disegno dei 749 punti reali | 33–63 ms | 33–47 ms |
| Disegno di 10.000 punti generati | circa 250 ms, con o senza raggruppamento | 282 ms |
| Zoom di un livello con 10.000 punti | 31–64 ms | non misurato |
| Tooltip | Nome, provincia (nascosta se non disponibile), valore completo; il nome è inserito come testo, non come HTML | Uguale; il testo è codificato con `echarts.format.encodeHTML` |
| Zoom e spostamento | Mouse, pulsanti, tastiera (frecce, + e −) | Rotella e trascinamento |
| Raggruppamento | Sì; i gruppi si aprono con il clic o con Invio e si sciolgono dallo zoom 10 | No |
| Aggiornamento dei dati | Cambiando indicatore, posizione o periodo si ridisegnano solo i punti, la mappa resta | Uguale, con `setOption` |
| Selezione di un'area | Clic su un gruppo: zoom sui suoi punti | Non provata |
| Tema chiaro e scuro | Tile invertite con un filtro CSS (vedi limiti) | Colori dal tema, senza ricaricare |
| Accessibilità (axe-core 4.14.1) | Nessuna violazione in entrambi i temi; i gruppi sono pulsanti con etichetta ("10 punti di consegna") | Nessuna violazione; la mappa è nascosta ai lettori di schermo e sostituita da un riassunto testuale |

Il riassunto testuale, comune alle due mappe, indica il numero di punti, i tre valori più alti e i clienti esclusi.

### Limiti riscontrati

- **Sfondo OpenStreetMap.** Approvato dalla proponente (D79). I server di OpenStreetMap vanno bene per un prototipo, ma la loro politica d'uso non ne consente un uso intenso: per un prodotto serve un fornitore di tile (a pagamento o ospitato in proprio). È anche una richiesta a un servizio esterno dal browser dell'utente.
- **Tema scuro.** OpenStreetMap ha solo tile chiare: il prototipo le inverte con un filtro CSS, soluzione provvisoria. Una mappa scura vera richiede tile scure da un fornitore oppure MapLibre con uno stile scuro. Anche i colori dei gruppi (verde, giallo, arancio) e i pulsanti dello zoom sono quelli predefiniti, non seguono il tema.
- **Coordinate approssimate.** Lo zoom di Leaflet è limitato al livello 12, perché le coordinate sono spostate di alcuni km.
- **Clienti esteri.** Alcuni clienti sono in altri paesi: nella mappa ECharts compaiono fuori dai confini disegnati, che sono solo quelli italiani.
- **Mappa coropletica** (non prevista, D79). Per memoria: le province del dataset si collegano ai confini ISTAT con la sigla (`cod_prov` = `prov_acr`); le regioni no, perché i nomi sono scritti diversamente ("EMILIA ROMAGNA" contro "Emilia-Romagna") e servirebbe una tabella di corrispondenza.
- **MapLibre e OpenLayers** sono stati valutati solo sui dati, senza prototipo: con i volumi del dataset (meno di 2.500 clienti con coordinate) Leaflet basta, e pesano 5–8 volte di più.

### Libreria consigliata

**Leaflet + Leaflet.markercluster** per la mappa a marker richiesta da Ergon. La proponente ha approvato la mappa a bolle con sfondo OpenStreetMap (D79):

- è l'unica tra le provate con sfondo cartografico e raggruppamento dei punti, i due elementi necessari alla mappa "in stile Google Maps";
- pesa circa 54 kB compressi, contro i 400 kB di MapLibre;
- ha licenze permissive, nessuna dipendenza, e gruppi accessibili da tastiera;
- regge 10.000 punti in circa 250 ms, quattro volte i clienti con coordinate dell'intero dataset.

ECharts resta la libreria dei grafici, ma non serve per le mappe: la mappa coropletica, l'unico caso in cui sarebbe stata utile, non è prevista (D79). MapLibre va rivalutata se serviranno tile vettoriali, un tema scuro curato o molti più punti, ad esempio con l'arrivo delle consegne giornaliere della logistica (D79).

Resta da scegliere, quando si svilupperà il requisito, il fornitore delle tile per il prodotto finale: i server pubblici di OpenStreetMap vanno bene solo per il prototipo.
