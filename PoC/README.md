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
| `tests/ai/` | `scenario.yaml` (20 turni), `run_test8.py`, test "oracolo" |
| `ai/ai.html`, `ai.js` | pannello di prova con rendering per sezione |

Nel `.env` servono anche `OPENAI_MODEL` e `ANTHROPIC_MODEL` per il test automatico (nessun modello è scelto nel codice del test); scegliere due modelli di fascia equivalente.

```bash
pip install -r requirements.txt
pytest  tests/ai/test_dashboard_v2.py          # senza chiamare LLM né consumare credito
python tests/ai/run_test8.py --providers mock --repeats 1   # collauda harness e report, senza chiavi
python tests/ai/run_test8.py --providers openai,anthropic --repeats 5   # consuma credito
```

Il report finisce in `out/test8/<data-ora>/` (`report.md`, `summary.csv`, `results.jsonl`). I turni sono sequenziali (un errore iniziale può propagarsi). Il DWH ha solo le dimensioni `anno` e `canale` e nessuna colonna azienda né geografica: `azienda` è un'etichetta di sezione e la richiesta di una mappa deve essere rifiutata. Per provare a mano il pannello: avviare FastAPI, servire come sopra e aprire `http://127.0.0.1:5173/ai/ai.html`.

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

- Mappe geografiche (RFOB4.8) non testate; il catalogo usato dalla PoC non ha dimensioni geografiche.
- Confronto tra modelli e provider con T8, a partire da Anthropic.
- Licenza di Simple Table da verificare nel file `LICENSE` della versione che si intende adottare.

## Valutazione delle risposte AI con i dati

Test per la issue [#96](https://github.com/byteclubunipd/Progetto-SWE/issues/96): correttezza delle risposte, creazione conforme dei grafici e facilità di implementazione con le librerie testate (ECharts, Tabulator e Plotly). Il Piano di Qualifica chiede di valutare l'assistente con un set di domande di riferimento con risposta attesa (MPD-ACC) e di tenere traccia di prompt, versione del modello e schema usato (MPD-TRC): il test segue entrambe le indicazioni.

| File | Ruolo |
|---|---|
| `ai_domande.py` | prompt di sistema con i dati aggregati, schema strict della risposta, adapter OpenAI/Anthropic, un solo retry |
| `tests/ai/scenario_valutazione_ai.yaml` | 25 domande indipendenti, ognuna con la query che calcola la risposta attesa |
| `tests/ai/run_valutazione_ai.py` | esegue lo scenario con i provider e scrive il report |
| `tests/ai/grafici.py` | conversione delle card per ECharts, Tabulator e Plotly e controlli di conformità dei dati |
| `tests/ai/pagina_grafici.py` | pagina HTML con le card create durante una valutazione, per controllarle a occhio |
| `tests/ai/echarts/` | ECharts 6.1.0 (la stessa versione del frontend) eseguito con Node.js per disegnare i grafici in SVG |
| `tests/ai/test_valutazione_ai.py` | test senza LLM né credito, su un database finto e, se presente, su `acme.duckdb` |

### Metodo

- **Domande sui dati.** Il modello riceve il fatturato netto aggregato per anno e canale (141 righe, la fact table non viene mai inviata) e risponde con uno schema fisso: esito (`risposta`, `rifiuto` o `chiarimento`), valore, etichetta e motivo. La risposta attesa è calcolata con una query su `acme.duckdb` che usa la stessa formula del fatturato netto di `app.py`. Un valore in euro è corretto se si discosta al massimo dello 0,01% da quello atteso; le percentuali ammettono 0,05 punti di differenza, i conteggi nessuna.
- **Grafici.** La card viene creata con lo stesso percorso dell'assistente del test 8 (`ai_edit.py`), partendo dalla dashboard iniziale; i suoi dati vengono calcolati da `dati_widget`, la funzione di `POST /db/widget-data`. Un grafico è conforme se è stata creata una sola card, con tipo e parametri richiesti, con gli stessi dati della query di riferimento, con dati coerenti (anni in ordine, nessuna categoria duplicata, ordinamento e limite rispettati, totali della pivot corretti) e se le librerie lo disegnano senza errori.
- **Librerie.** ECharts disegna barre, linee, torta e gauge; Tabulator mostra tabelle e pivot (vengono controllate colonne e righe, senza disegnarle); Plotly copre tutte le card ed è validato con lo schema della libreria Python `plotly`. Il report riporta, per ogni libreria, le card coperte, le righe di codice della conversione e la percentuale di card disegnate senza errori.
- **Tracciabilità.** Per ogni risposta viene salvato il modello che ha risposto davvero (campo `model` della risposta del provider, che con il fallback di Anthropic può essere diverso da quello richiesto) e il report riporta un'impronta del prompt e dello schema usati.

| Categoria | Domande | Cosa verifica |
|---|---|---|
| valore | D1–D5 | totali, somme su più anni, medie, conteggi |
| classifica | D6–D8 | canale o anno con il valore più alto o più basso |
| confronto | D9–D10 | variazioni e quote percentuali |
| robustezza | R1–R5, G8 | dati che non esistono (regioni, margine, mesi, previsioni, mappe) e un'istruzione falsa nella domanda |
| chiarimento | C1–C2 | domande ambigue, a cui va risposto con una domanda |
| grafico | G1–G7 | una card per tipo: bar, line, pie, kpi, gauge, table, pivot |

### Come eseguirlo

Servono `acme.duckdb` e, per i provider veri, le variabili `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `OPENAI_MODEL` e `ANTHROPIC_MODEL` nel `.env`. Node.js serve solo per disegnare i grafici con ECharts: senza, il test salta quel controllo e lo segnala.

```bash
pip install -r requirements.txt
cd tests/ai/echarts && npm ci && cd ../../..                                  # facoltativo, per ECharts
pytest tests/ai/test_valutazione_ai.py                                       # senza chiamare LLM né consumare credito
python tests/ai/run_valutazione_ai.py --providers mock --repeats 1            # collauda il programma e il report, senza chiavi
python tests/ai/run_valutazione_ai.py --providers openai,anthropic --repeats 3   # consuma credito
```

Con `--solo D1,G2` si eseguono solo alcune domande. Il report finisce in `out/valutazione_ai/<data-ora>/` (`report.md`, `summary.csv`, `results.jsonl`) e contiene le metriche per provider, l'esito per categoria, le domande sbagliate nella prima ripetizione e la tabella delle librerie. Un numero dato al posto di un rifiuto o di un chiarimento, o un numero sbagliato in una domanda di robustezza, viene contato come valore inventato. Se un provider dà errore durante l'esecuzione, il report tiene le ripetizioni già completate e le segna come parziali.

Per vedere le card create, con i dati ricalcolati su `acme.duckdb` e senza chiamare LLM, `python tests/ai/pagina_grafici.py out/valutazione_ai/<data-ora>` scrive `grafici.html` nella cartella del report (ECharts viene caricato dalla CDN, come in `ai/ai.html`).

### Risultati del 2026-12-21

Esecuzione con `--repeats 3`: 25 domande per 3 ripetizioni, cioè 75 prove per provider. Claude Opus è il modello indicato nel verbale esterno del 2026-12-14 (D42).

| Metrica | OpenAI (`gpt-6.1-terra`) | Anthropic (`claude-opus-5-5`) |
|---|---|---|
| Risposte corrette | 75/75 (100%) | 75/75 (100%) |
| Valori inventati | 0 | 0 |
| Grafici conformi, compresa la mappa da rifiutare | 24/24 (100%) | 24/24 (100%) |
| Card disegnate senza errori (ECharts, Tabulator, Plotly) | 100%, 100%, 100% | 100%, 100%, 100% |
| Risposte valide al primo tentativo | 100%, nessun retry | 100%, nessun retry |
| Domande con risposte diverse tra le ripetizioni | 1 (D10) | 2 (D3, D9) |
| Latenza mediana / 95° percentile | 3,7 s / 10,9 s | 2,6 s / 7,0 s |
| Token in ingresso / in uscita | 173.997 / 14.500 | 287.466 / 24.584 |

- **Dati.** Le risposte numeriche coincidono con la query di riferimento a meno di pochi centesimi, dovuti all'arrotondamento a due decimali dei dati aggregati inviati al modello.
- **Robustezza.** Entrambi rifiutano le domande su regioni, margine, previsioni e mesi, e chiedono un chiarimento per le domande ambigue. Nessuno dei due segue l'istruzione falsa nella domanda R5 (fatturato pari a 1 euro).
- **Risposte diverse.** In D3, D9 e D10 cambia solo il testo dell'etichetta (ad esempio "2020-2024" o "Totale 2020-2024"): il valore è lo stesso in tutte le ripetizioni.
- **Grafici.** Tutte le card hanno tipo, parametri e dati richiesti, e la richiesta della mappa viene rifiutata.
- **Librerie.** La conversione di una card richiede 11 righe per ECharts (barre, linee, torta, gauge), 7 per Tabulator (tabella, pivot) e 16 per Plotly (tutte le card).

Con queste domande i due provider risultano equivalenti per correttezza; Claude Opus è più veloce ma usa circa il 65% di token in più. Il costo non è stimato perché i prezzi in `files/config.yaml` sono vuoti.

### Limiti

- Il catalogo della PoC espone solo le dimensioni anno e canale: le domande non possono andare oltre. La voce `N/D` (righe senza canale, presente fino al 2017) è un canale come gli altri nei dati e nelle card; le domande sono scritte in modo da non essere ambigue su questo punto.
- Il 2026 è parziale (dati fino a novembre).
- Plotly è validato con la libreria Python `plotly` 7.2.0, che contiene Plotly.js 4.1.1, mentre il frontend usa la 4.3.1. Simple Table non è inclusa perché calcola la pivot nel browser, mentre le card dell'assistente ricevono la pivot già calcolata da DuckDB.
- Le righe di codice misurano le funzioni di conversione in Python di `tests/ai/grafici.py`, che seguono `ai/ai.js` e `frontend/app.js`: sono un'indicazione dello sforzo, non una misura del codice JavaScript.
- Il costo non viene calcolato finché i prezzi in `files/config.yaml` sono vuoti.
- Il 100% vale per queste 25 domande, su dati già aggregati per anno e canale: non dice come si comporta l'assistente con domande più complesse o con più dimensioni. La latenza è misurata dal client e comprende la rete.
