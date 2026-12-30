#import "/docs/5_Templates/documento.typ": *
#import "@preview/glossy:0.9.2": *

// Dizionario completo da importare negli altri documenti
#let termini = (
  // --- A ---
  agile: (
    short: "agile",
    description: [In informatica, Agile è un approccio di lavoro basato su iterazioni brevi e frequenti feedback. Nel metodo Scrum, uno dei più diffusi, il lavoro viene suddiviso in Sprint di una o due settimane. Ogni Sprint inizia con una Sprint Planning, in cui si definiscono gli obiettivi, e si conclude con una Sprint Retrospective, in cui il gruppo valuta cosa è andato bene e cosa migliorare.],
  ),
  amministratore-di-gestione: (
    short: "amministratore di gestione",
    plural: "amministratori di gestione",
    description: [Attore con i privilegi più elevati in SmartDashboard. Eredita le funzionalità dell’@amministratore, visualizza e modifica tutte le dashboard, gestisce utenti, ruoli e gruppi, abilita o disabilita le funzionalità e accede alle impostazioni generali della piattaforma, come le chiavi API e i limiti di utilizzo dell’assistente AI.],
  ),
  amministratore-progetto: (
    short: "amministratore del Progetto",
    description: [Ruolo che si occupa della configurazione e gestione dell’infrastruttura IT di supporto a un progetto.],
  ),
  amministratore: (
    short: "amministratore",
    description: [Attore di SmartDashboard che specializza l’@utente-autenticato. Crea le dashboard, modifica quelle di cui è proprietario e sceglie a quali utenti o gruppi renderle visibili; può inoltre visualizzare quelle degli altri amministratori. La gestione degli utenti e della piattaforma spetta invece all’@amministratore-di-gestione. Da non confondere con l’@amministratore-progetto, che è un ruolo del gruppo.],
  ),
  analisi-dei-requisiti: (
    short: "analisi dei requisiti",
    description: [Documento che raccoglie i casi d’uso e i requisiti del prodotto, suddivisi in funzionali, di qualità, prestazionali e di vincolo, ciascuno con la propria priorità e la propria fonte.],
  ),
  analisi-dinamica: (
    short: "analisi dinamica",
    plural: "analisi dinamiche",
    description: [Tecnica di verifica che controlla il comportamento di un prodotto durante la sua esecuzione, tipicamente mediante test.],
  ),
  analisi-statica: (
    short: "analisi statica",
    plural: "analisi statiche",
    description: [Tecnica di verifica che controlla un prodotto senza eseguirlo. Si applica al codice sorgente, alla documentazione e ai file di configurazione, tramite @walkthrough, @inspection o strumenti automatici.],
  ),
  analista: (
    short: "analista",
    description: [Ruolo che si occupa di identificare e chiarire i requisiti, interpretando le esigenze degli utilizzatori finali per garantire una corretta definizione delle funzionalità.],
  ),
  api: (
    short: "API",
    plural: "API",
    long: "Application Programming Interface",
    description: [Acronimo di Application Programming Interface, è un’interfaccia utile a permettere o facilitare la comunicazione tra diversi software o parti di un singolo software.],
  ),
  assistente-ai: (
    short: "assistente AI",
    plural: "assistenti AI",
    description: [Componente di SmartDashboard basato su un @llm, con cui l’utente dialoga in linguaggio naturale. Risponde a domande sui dati, spiega i widget, genera visualizzazioni e, per gli amministratori, supporta la creazione e la modifica delle dashboard, sempre nei limiti dei permessi dell’utente.],
  ),
  attore: (
    short: "attore",
    plural: "attori",
    description: [Un’entità esterna e non controllabile dal sistema, ma che interagisce con esso, con attività o obiettivi specifici da soddisfare.],
  ),
  autenticazione: (
    short: "autenticazione",
    description: [Processo di verifica dell’identità di un utente o di un sistema, al fine di garantire l’accesso sicuro a risorse o servizi. L’autenticazione può avvenire tramite credenziali (come username e password), token, certificati digitali o altri metodi di identificazione. Una volta autenticato, l’utente può accedere alle funzionalità e ai dati autorizzati, mentre l’autenticazione fallita impedisce l’accesso non autorizzato.],
  ),
  autorizzazione: (
    short: "autorizzazione",
    description: [Processo che determina i privilegi e i permessi di un utente o di un sistema autenticato, stabilendo quali azioni può eseguire e quali risorse può accedere. L’autorizzazione viene spesso gestita tramite ruoli, gruppi o politiche di accesso, garantendo che solo gli utenti con i diritti appropriati possano eseguire determinate operazioni o visualizzare informazioni sensibili.],
  ),
  azione: (
    short: "azione",
    plural: "azioni",
    description: [L’insieme di processi intrapresi per mettere in pratica una determinata decisione.],
  ),
  echarts: (
    short: "Apache ECharts",
    plural: "Apache ECharts",
    description: [Libreria JavaScript open source per la realizzazione di grafici interattivi nel browser, sperimentata dal gruppo per i grafici e gli indicatori a quadrante di SmartDashboard.],
  ),

  // --- B ---
  backend: (
    short: "backend",
    description: [La parte di un progetto che si occupa del funzionamento a livello logico del sistema.],
  ),
  backlog: (
    short: "backlog",
    plural: "backlog",
    description: [Elenco delle attività ancora da svolgere, ordinate per priorità, da cui il gruppo seleziona quelle da affrontare in ogni sprint.],
  ),
  base-di-dati: (
    short: "base di dati",
    description: [Traduzione italiana del termine Database, per la definizione vedere ‘@database’.],
  ),
  baseline: (
    short: "baseline",
    plural: "baseline",
    description: [Versione di un insieme di prodotti verificata e approvata, usata come riferimento stabile per le attività successive. Può essere modificata solo in modo controllato.],
  ),
  bi: (
    short: "BI",
    long: "Business Intelligence",
    description: [Acronimo di Business Intelligence, è un insieme di processi, strumenti e tecnologie che consentono alle organizzazioni di raccogliere, analizzare e visualizzare dati aziendali per supportare decisioni strategiche e operative. La BI trasforma i dati grezzi in informazioni significative, permettendo di identificare tendenze, modelli e opportunità di miglioramento.],
  ),
  branch: (
    short: "branch",
    plural: "branch",
    description: [In Git, linea di sviluppo indipendente che permette di lavorare a una modifica senza alterare le altre versioni del progetto. Al termine, il branch viene integrato in un altro tramite @merge.],
  ),
  burndown: (
    short: "burndown",
    plural: "burndown",
    description: [Grafico che mostra il lavoro residuo di uno sprint nel tempo, confrontandolo con l’andamento ideale. Permette di riconoscere in anticipo eventuali ritardi.],
  ),

  // --- C ---
  capitolato: (
    short: "capitolato",
    description: [Documento fornito dalla proponente, che espone le principali specifiche e condizioni di un progetto. Stabilisce delle regole e delle aspettative che il fornitore deve rispettare.],
  ),
  caso-d-uso: (
    short: "caso d’uso",
    plural: "casi d’uso",
    description: [Insieme di azioni all’interno di uno scenario, con in comune uno scopo finale per un attore.],
  ),
  chiave-api: (
    short: "chiave API",
    plural: "chiavi API",
    description: [Codice segreto che identifica chi effettua una richiesta a un servizio esterno e ne autorizza l’accesso. In SmartDashboard serve per utilizzare i servizi dei fornitori dei modelli linguistici; non va mai inserita nel codice sorgente o nel repository.],
  ),
  commit: (
    short: "commit",
    plural: "commit",
    description: [In Git, registrazione di un insieme di modifiche nella cronologia del repository, accompagnata da un messaggio che ne descrive il contenuto.],
  ),
  committente: (
    short: "committente",
    plural: "committenti",
    description: [Persona, ente o azienda che richiede e finanzia la realizzazione di un progetto software, di un sistema informatico o di un servizio IT. Il committente definisce gli obiettivi, approva i requisiti e verifica i risultati, ma non esegue direttamente lo sviluppo.],
  ),
  complessita-ciclomatica: (
    short: "complessità ciclomatica",
    plural: "complessità ciclomatiche",
    description: [Metrica che misura il numero di percorsi indipendenti nel flusso di esecuzione di una funzione. Valori elevati indicano codice più difficile da comprendere e da testare.],
  ),
  consuntivo: (
    short: "consuntivo",
    plural: "consuntivi",
    description: [Rendiconto delle ore e dei costi effettivamente sostenuti in un periodo, redatto al termine dello sprint e confrontato con il @preventivo.],
  ),
  copertura-del-codice: (
    short: "copertura del codice",
    plural: "coperture del codice",
    description: [Metrica che indica la percentuale di codice eseguita dai test. Nel Piano di Qualifica è misurata sulle istruzioni (statement coverage).],
  ),
  cpi: (
    short: "CPI",
    plural: "CPI",
    long: "Cost Performance Index",
    description: [Acronimo di Cost Performance Index, è il rapporto tra il valore del lavoro completato e il costo effettivamente sostenuto. Un valore inferiore a 1 indica che il progetto sta costando più del previsto.],
  ),
  csv: (
    short: "CSV",
    long: "Comma-Separated Values",
    description: [Acronimo di Comma-Separated Values, è un formato di file utilizzato per memorizzare dati tabulari in cui ogni riga rappresenta un record e i valori dei campi sono separati da virgole o altri delimitatori. I file CSV sono ampiamente utilizzati per l’importazione e l’esportazione di dati tra diverse applicazioni, come fogli di calcolo, database e software di analisi dei dati.],
  ),
  customer-acceptance: (
    short: "Customer Acceptance",
    plural: "Customer Acceptance",
    description: [Fase conclusiva del progetto, in cui il prodotto viene dimostrato alla proponente e se ne verifica l’accettazione rispetto ai requisiti obbligatori.],
  ),

  // --- D ---
  data-contract: (
    short: "data contract",
    plural: "data contract",
    description: [Accordo esplicito sulla struttura, sul formato e sulla qualità dei dati scambiati tra chi li fornisce e chi li utilizza.],
  ),
  database: (
    short: "database",
    plural: "database",
    description: [Un database (in italiano: base di dati) è un sistema per la conservazione e gestione dei dati. Comprende una componente fisica, che è il supporto di memorizzazione dei dati, e una componente software, detta DBMS (Guardare definizione @dbms).],
  ),
  data-warehouse: (
    short: "data warehouse",
    description: [Sistema di archiviazione e gestione dei dati progettato per supportare l’analisi e la generazione di report. Un data warehouse raccoglie dati provenienti da diverse fonti, li organizza in un formato coerente e li rende disponibili per l’analisi storica e decisionale. È ottimizzato per query complesse e analisi multidimensionali, consentendo alle organizzazioni di ottenere informazioni strategiche dai propri dati. In SmartDashboard i dati sono organizzati secondo un @modello-dimensionale e sono l’unica fonte interrogata dai widget.],
  ),
  dashboard: (
    short: "dashboard",
    plural: "dashboard",
    description: [Interfaccia grafica che fornisce una panoramica delle informazioni più rilevanti e consente di monitorare lo stato di un sistema o di un progetto. Spesso include grafici, tabelle e indicatori chiave di prestazione (@kpi) per facilitare la comprensione e l’analisi dei dati.],
  ),
  dataset: (
    short: "dataset",
    plural: "dataset",
    description: [Insieme strutturato di dati. Nel progetto indica in particolare i dati di fatturato forniti dalla proponente per lo sviluppo e le prove.],
  ),
  db: (
    short: "DB",
    long: "Database",
    description: [Acronimo di Database, per la definizione vedere ‘@database’.],
  ),
  dbms: (
    short: "DBMS",
    long: "Database Management System",
    description: [Acronimo di Database Management System, è un software che gestisce l’archiviazione, l’organizzazione e l’accesso ai dati all’interno di un database. Fornisce strumenti per creare, leggere, aggiornare e cancellare dati, garantendo integrità, sicurezza e prestazioni ottimali. Esempi di DBMS includono MySQL, PostgreSQL, Oracle Database e Microsoft SQL Server.],
  ),
  decisione: (
    short: "decisione",
    plural: "decisioni",
    description: [Un accordo all’interno del gruppo, riguardante metodologie o convenzioni da adottare per soddisfare un determinato bisogno.],
  ),
  definition-of-done: (
    short: "Definition of Done",
    plural: "Definition of Done",
    description: [Elenco delle condizioni che un’attività deve soddisfare per essere considerata conclusa. Viene riportata nella descrizione di ogni issue.],
  ),
  design-pattern: (
    short: "design pattern",
    description: [Soluzione progettuale riutilizzabile a problemi comuni nella progettazione del software, utile per migliorare struttura e manutenibilità del codice.],
  ),
  diario-di-bordo: (
    short: "diario di bordo",
    plural: "diari di bordo",
    description: [Presentazione periodica rivolta ai docenti, in cui il gruppo riporta le attività svolte, le difficoltà incontrate e le attività previste. Il codice associato segue la forma DDB_YYYY-MM-DD (YYYY: anno, MM: mese, DD: giorno).],
  ),
  dimensione: (
    short: "dimensione",
    plural: "dimensioni",
    description: [In un @modello-dimensionale, prospettiva secondo cui si raggruppano e si filtrano le misure, come il tempo, il cliente, l’articolo o l’agente.],
  ),
  discord: (
    short: "Discord",
    description: [Piattaforma di videochiamate e messaggistica asincrona. È caratterizzata dalla possibilità di creare spazi indipendenti chiamati server, all’interno dei quali è possibile istituire vari canali testuali (tipicamente suddivisi per argomento) e canali vocali indipendenti, utilizzati per chiamate di gruppo tra i membri del server.],
  ),
  docker: (
    short: "Docker",
    description: [Piattaforma software che consente di creare, distribuire e gestire applicazioni all’interno di container, che sono ambienti isolati e portabili. Docker semplifica il processo di sviluppo e distribuzione delle applicazioni, garantendo coerenza tra diversi ambienti (sviluppo, test e produzione) e facilitando la scalabilità e la gestione delle dipendenze.],
  ),
  drag-and-drop: (
    short: "drag & drop",
    description: [Tecnica di interazione con l’interfaccia utente che permette di selezionare un elemento e spostarlo in un’altra posizione trascinandolo con il cursore del mouse o con il dito su dispositivi touch. Viene spesso utilizzata per organizzare elementi, come file o icone, in modo intuitivo e visivo.],
  ),
  drill-down: (
    short: "drill down",
    description: [Tecnica di analisi dei dati che consente di esplorare i dettagli di un insieme di informazioni, passando da un livello di aggregazione a uno più granulare. Viene spesso utilizzata in contesti di business intelligence e reporting per ottenere una visione più approfondita dei dati. In SmartDashboard segue gerarchie predefinite (prodotti, clienti, area geografica e tempo) e ha effetto solo sul widget selezionato.],
  ),
  drill-up: (
    short: "drill up",
    plural: "drill up",
    description: [Operazione inversa del @drill-down: riporta la visualizzazione a un livello di aggregazione superiore.],
  ),
  duckdb: (
    short: "DuckDB",
    plural: "DuckDB",
    description: [Database relazionale orientato alle interrogazioni analitiche, eseguito all’interno dell’applicazione senza un server dedicato. Suggerito dalla proponente, è utilizzato nel PoC.],
  ),
  gantt: (
    short: "diagramma di Gantt",
    plural: "diagrammi di Gantt",
    description: [Diagramma che rappresenta le attività di un progetto come barre su un asse temporale, mostrandone inizio, durata e sovrapposizioni.],
  ),

  // --- E ---
  eac: (
    short: "EAC",
    plural: "EAC",
    long: "Estimate at Completion",
    description: [Acronimo di Estimate at Completion, è la stima aggiornata del costo totale del progetto al suo completamento. Si confronta con il preventivo accettato in aggiudicazione.],
  ),
  efficacia: (
    short: "efficacia",
    description: [Indica il modo con cui un insieme di attività raggiunge gli obiettivi attesi.],
  ),
  efficienza: (
    short: "efficienza",
    description: [Rapporto tra risultati ottenuti e risorse impiegate per ottenerli.],
  ),
  erp: (
    short: "ERP",
    long: "Enterprise Resource Planning",
    description: [Acronimo di Enterprise Resource Planning, è un sistema software integrato che gestisce e automatizza i processi aziendali principali, come contabilità, gestione delle risorse umane, produzione, approvvigionamento e vendite. Gli ERP consentono alle organizzazioni di centralizzare le informazioni, migliorare la collaborazione tra i reparti e ottimizzare l’efficienza operativa.],
  ),
  estensione: (
    short: "estensione",
    plural: "estensioni",
    description: [In UML, relazione («extend») che aggiunge un comportamento opzionale a un caso d’uso già completo, attivata solo al verificarsi di una condizione. Il caso d’uso esteso resta responsabile delle proprie postcondizioni.],
  ),
  etl: (
    short: "ETL",
    plural: "ETL",
    long: "Extract, Transform, Load",
    description: [Acronimo di Extract, Transform, Load, è il processo che estrae i dati dalle sorgenti, li pulisce, li trasforma e infine li carica nella destinazione. In SmartDashboard porta i dati del gestionale nel @raw-data-store e poi nel @data-warehouse.],
  ),
  excel: (
    short: "Excel",
    description: [Software di Microsoft per la gestione di fogli di calcolo, che consente di organizzare, analizzare e visualizzare dati in tabelle, grafici e report. È ampiamente utilizzato in ambito aziendale, finanziario e accademico per attività come la contabilità, l’analisi dei dati e la pianificazione.],
  ),

  // --- F ---
  fast-api: (
    short: "FastAPI",
    description: [Framework web moderno e ad alte prestazioni per la creazione di API in Python, basato su standard come OpenAPI e JSON Schema. FastAPI semplifica lo sviluppo di applicazioni web e microservizi, offrendo funzionalità come la validazione automatica dei dati e la generazione di documentazione interattiva.],
  ),
  fatturato-netto: (
    short: "fatturato netto",
    plural: "fatturati netti",
    description: [Indicatore ottenuto sottraendo al fatturato lordo il valore degli sconti e quello dei resi.],
  ),
  filtro-globale: (
    short: "filtro globale",
    plural: "filtri globali",
    description: [Filtro, detto anche trasversale, che agisce sull’intera dashboard. I widget i cui dati non hanno relazione con il filtro restano invariati.],
  ),
  filtro-locale: (
    short: "filtro locale",
    plural: "filtri locali",
    description: [Filtro che agisce solo su un gruppo di widget della dashboard, in aggiunta ai filtri globali.],
  ),
  finestra-mobile: (
    short: "finestra mobile",
    plural: "finestre mobili",
    description: [Strategia (in inglese, sliding window) che invia al modello linguistico solo la parte più recente della conversazione, entro una dimensione fissa, per contenere il consumo di token.],
  ),
  frontend: (
    short: "frontend",
    description: [La parte di un progetto che si occupa dell’interazione diretta con l’utilizzatore finale.],
  ),
  funzionalita: (
    short: "funzionalità",
    plural: "funzionalità",
    description: [Una caratteristica offerta da un sistema, spesso con lo scopo di soddisfare un bisogno.],
  ),

  // --- G ---
  gauge: (
    short: "gauge",
    description: [Termine tecnico per un indicatore visivo che mostra lo stato di avanzamento di una metrica. Per la definizione vedere "@indicatori-a-quadrante".],
  ),
  generalizzazione: (
    short: "generalizzazione",
    plural: "generalizzazioni",
    description: [In UML, relazione tra un elemento generale e le sue varianti specializzate, che ne ereditano le caratteristiche. Si applica sia agli attori sia ai casi d’uso.],
  ),
  git: (
    short: "Git",
    description: [Sistema di controllo di versione che traccia le modifiche al codice sorgente nel tempo. Permette a più sviluppatori di collaborare simultaneamente sullo stesso progetto, gestendo la cronologia delle versioni e supportando lo sviluppo parallelo.],
  ),
  gitflow: (
    short: "GitFlow",
    description: [Modello che sfrutta i branch di Git definendo una struttura organizzata per la gestione dei rami di sviluppo; facilita il lavoro parallelo e consente la netta separazione della versione in produzione.],
  ),
  github: (
    short: "GitHub",
    description: [Servizio cloud che permette di gestire uno o più repository Git, offre strumenti che semplificano la collaborazione e l’automazione di processi.],
  ),
  github-action: (
    short: "GitHub Action",
    description: [Strumento messo a disposizione da GitHub per effettuare automazioni all’interno di un repository.],
  ),
  glossario: (
    short: "glossario",
    description: [Elenco di termini con le relative definizioni, utilizzato per chiarire il significato di concetti specifici in un determinato contesto.],
  ),
  gmail: (
    short: "Gmail",
    description: [Servizio di posta elettronica sviluppato da Google che permette di inviare, ricevere e organizzare email tramite web o applicazioni dedicate.],
  ),
  gruppo-di-utenti: (
    short: "gruppo di utenti",
    plural: "gruppi di utenti",
    description: [Insieme di utenti di SmartDashboard, identificato da un nome univoco, a cui si può assegnare in un’unica operazione la visibilità di una dashboard. Un utente può appartenere a più gruppi e un gruppo non può essere vuoto.],
  ),
  guardrail: (
    short: "guardrail",
    plural: "guardrail",
    description: [Vincolo o controllo che limita il comportamento di un sistema di intelligenza artificiale, per evitare operazioni non autorizzate o risposte non attendibili. Ne sono esempi l’accesso in sola lettura e la @whitelist di tabelle e colonne.],
  ),

  // --- H ---
  hash: (
    short: "hash",
    plural: "hash",
    description: [Valore di lunghezza fissa ottenuto applicando a un dato una funzione non invertibile. Permette di verificare una password senza conservarla in chiaro.],
  ),

  // --- I ---
  ia: (
    short: "IA",
    long: "Intelligenza Artificiale",
    description: [Acronimo di Intelligenza Artificiale, per la definizione vedere ‘@intelligenza-artificiale’.],
  ),
  ieee: (
    short: "IEEE",
    long: "Institute of Electrical and Electronics Engineers",
    description: [È l’acronimo di Institute of Electrical and Electronics Engineers, un’associazione internazionale che promuove lo sviluppo delle tecnologie e dell’ingegneria in ambiti come l’elettronica, informatica e le telecomunicazioni.],
  ),
  inclusione: (
    short: "inclusione",
    plural: "inclusioni",
    description: [In UML, relazione («include») con cui un caso d’uso incorpora sempre il comportamento di un altro, necessario per completare il proprio scenario.],
  ),
  indicatori-a-quadrante: (
    short: "indicatori a quadrante",
    description: [Elementi grafici simili a un tachimetro o a un contachilometri utilizzati per mostrare a colpo d'occhio lo stato di avanzamento di una metrica rispetto a un valore minimo, un valore massimo e determinate soglie di obiettivo.],
  ),
  indice-di-gulpease: (
    short: "indice di Gulpease",
    plural: "indici di Gulpease",
    description: [Indice di leggibilità di un testo in lingua italiana, calcolato sulla lunghezza delle parole e delle frasi. Va da 0 a 100: più è alto, più il testo è facile da leggere.],
  ),
  insight: (
    short: "insight",
    plural: "insight",
    description: [Informazione significativa ricavata dall’analisi dei dati, come una tendenza, una stagionalità, un’anomalia o uno scostamento. In SmartDashboard è presentata dall’assistente AI con una breve descrizione testuale.],
  ),
  inspection: (
    short: "inspection",
    plural: "inspection",
    description: [Tecnica di analisi statica in cui il prodotto viene esaminato in modo sistematico rispetto a criteri e convenzioni definiti in precedenza.],
  ),
  intelligenza-artificiale: (
    short: "intelligenza artificiale",
    description: [Disciplina dell’informatica che studia e sviluppa sistemi in grado di eseguire compiti che richiedono tipicamente l’intelligenza umana, come il ragionamento, l’apprendimento e la comprensione del linguaggio naturale.],
  ),
  interfaccia-responsive: (
    short: "interfaccia responsive",
    description: [Design grafico che adatta automaticamente layout, dimensioni e disposizione degli elementi dello schermo al dispositivo utilizzato dall'utente (computer desktop, tablet o smartphone), garantendo sempre una navigazione ottimale.],
  ),
  intestatario: (
    short: "intestatario",
    plural: "intestatari",
    description: [Nel dataset della proponente, il cliente a cui è intestata la vendita. A un intestatario possono corrispondere più punti di consegna.],
  ),
  issue: (
    short: "issue",
    plural: "issue",
    description: [All’interno dell’ecosistema GitHub, rappresenta un’attività che richiede modifiche al codice sorgente per essere svolta, può trattarsi di un bug da risolvere, una feature da aggiungere, di una correzione minore o anche di qualcosa definito dagli sviluppatori.],
  ),

  // --- J ---
  json: (
    short: "JSON",
    plural: "JSON",
    long: "JavaScript Object Notation",
    description: [Acronimo di JavaScript Object Notation, è un formato testuale per rappresentare e scambiare dati strutturati. Nel PoC è usato per descrivere la configurazione delle dashboard.],
  ),

  // --- K ---
  kpi: (
    short: "KPI",
    plural: "KPI",
    long: "Key Performance Indicator",
    description: [Acronimo di Key Performance Indicator, è una metrica utilizzata per misurare le prestazioni di un progetto, processo o attività, fornendo informazioni chiave sul raggiungimento degli obiettivi prefissati. I KPI aiutano a monitorare i progressi, identificare aree di miglioramento e prendere decisioni informate per ottimizzare le performance complessive.],
  ),

  // --- L ---
  linguaggio-naturale: (
    short: "linguaggio naturale",
    plural: "linguaggi naturali",
    description: [Lingua usata comunemente dalle persone, in contrapposizione ai linguaggi formali come @sql. È la forma in cui l’utente rivolge le richieste all’assistente AI.],
  ),
  linter: (
    short: "linter",
    plural: "linter",
    description: [Strumento di analisi statica che segnala nel codice sorgente errori, costrutti sospetti e violazioni delle convenzioni di stile.],
  ),
  llm: (
    short: "LLM",
    long: "Large Language Model",
    description: [Large Language Model. Indica i modelli addestrati su enormi quantità di testo come ChatGPT e Claude.],
  ),

  // --- M ---
  manuale-utente: (
    short: "manuale utente",
    description: [Documento che descrive le funzionalità di un software e fornisce istruzioni per il suo corretto utilizzo da parte degli utenti finali.],
  ),
  manutenzione: (
    short: "manutenzione",
    description: [Insieme di attività atte a risolvere i problemi e migliorare le funzionalità di un prodotto.],
  ),
  mappa-a-bolle: (
    short: "mappa a bolle",
    plural: "mappe a bolle",
    description: [Mappa geografica interattiva in cui i dati sono rappresentati da bolle, posizionate per latitudine e longitudine e associate a un valore. Il livello di dettaglio varia con lo zoom.],
  ),
  margine-medio-ponderato: (
    short: "margine medio ponderato",
    plural: "margini medi ponderati",
    description: [Indicatore percentuale di redditività, pari alla differenza tra fatturato netto e costo medio ponderato, divisa per il fatturato netto e moltiplicata per 100.],
  ),
  merge: (
    short: "merge",
    description: [Processo con il quale, in un sistema di versionamento come Git, un ramo di lavoro viene fatto confluire in un altro, generalmente in un grado gerarchico più elevato.],
  ),
  metadati: (
    short: "metadati",
    plural: "metadati",
    description: [Dati che descrivono altri dati, come i nomi, i tipi e il significato delle tabelle e delle colonne di un database. L’assistente AI li usa per interpretare le richieste.],
  ),
  metrica: (
    short: "metrica",
    plural: "metriche",
    description: [Misura quantitativa di una caratteristica di un processo o di un prodotto, associata a soglie di accettazione. Quelle adottate dal gruppo sono definite nel Piano di Qualifica con i prefissi MPC (processo) e MPD (prodotto).],
  ),
  milestone: (
    short: "milestone",
    plural: "milestone",
    description: [Punto significativo nel percorso del progetto in cui il gruppo si pone il raggiungimento di determinati obiettivi.],
  ),
  minimum-viable-product: (
    short: "Minimum Viable Product",
    description: [La prima versione di un prodotto che assolve le funzionalità minime per rispettare i requisiti obbligatori stabiliti dalla proponente.],
  ),
  misura: (
    short: "misura",
    plural: "misure",
    description: [In un @modello-dimensionale, valore numerico da analizzare, ottenuto con un’aggregazione come la somma o il conteggio distinto. Una misura derivata si calcola a partire da altre misure, ad esempio come rapporto tra due totali.],
  ),
  mock: (
    short: "mock",
    plural: "mock",
    description: [Componente simulato che sostituisce un servizio o un modulo reale, usato per eseguire prove senza dipendere da esso o consumarne il credito.],
  ),
  modello-dimensionale: (
    short: "modello dimensionale",
    plural: "modelli dimensionali",
    description: [Organizzazione dei dati adatta alle interrogazioni analitiche, composta da una @tabella-dei-fatti con le misure e da tabelle delle dimensioni che ne descrivono il contesto. Si realizza con uno @schema-a-stella o uno @schema-a-fiocco-di-neve.],
  ),
  mvp: (
    short: "MVP",
    long: "Minimum Viable Product",
    description: [Acronimo di Minimum Viable Product, per la definizione vedere ‘@minimum-viable-product’.],
  ),

  // --- N ---
  nist: (
    short: "NIST",
    plural: "NIST",
    long: "National Institute of Standards and Technology",
    description: [Acronimo di National Institute of Standards and Technology, è l’ente statunitense che pubblica standard e linee guida tecnologiche. Il documento SP 800-63B-4 è il riferimento del gruppo per i requisiti sulle password.],
  ),
  norme-di-progetto: (
    short: "norme di progetto",
    description: [Documento che descrive il Way of Working del gruppo. Contiene le regole che ByteClub rispetta per garantire un lavoro efficace ed efficiente.],
  ),

  // --- O ---
  openstreetmap: (
    short: "OpenStreetMap",
    plural: "OpenStreetMap",
    description: [Progetto collaborativo che produce dati cartografici liberi. Fornisce lo sfondo delle mappe geografiche di SmartDashboard.],
  ),
  owasp: (
    short: "OWASP",
    plural: "OWASP",
    long: "Open Worldwide Application Security Project",
    description: [Acronimo di Open Worldwide Application Security Project, è una fondazione che pubblica guide e strumenti per la sicurezza delle applicazioni web, usati dal gruppo come fonte di alcuni requisiti.],
  ),

  // --- P ---
  pb: (
    short: "PB",
    long: "Product Baseline",
    description: [Acronimo di Product Baseline, per la definizione vedere ‘@product-baseline’.],
  ),
  pdf: (
    short: "PDF",
    long: "Portable Document Format",
    description: [Acronimo di Portable Document Format, è un formato di file standard ideale per esportare, archiviare e condividere report e documenti mantenendo inalterati layout, font e grafici su qualsiasi dispositivo.],
  ),
  pianificazione: (
    short: "pianificazione",
    description: [Processo di definizione degli obiettivi del progetto identificandone le risorse ed i tempi richiesti per la sua realizzazione.],
  ),
  piano-di-progetto: (
    short: "piano di progetto",
    description: [Documento che si occupa di definire l’organizzazione del gruppo, specificando l’assegnazione dei ruoli, il monte ore previsto per ogni risorsa, le tempistiche e il conto economico preventivo in funzione dell’avanzamento del progetto.],
  ),
  piano-di-qualifica: (
    short: "piano di qualifica",
    description: [Documento che si occupa di garantire il rispetto dei requisiti del progetto definendo le strategie di verifica e validazione affinché vengano rispettate le attese della proponente.],
  ),
  pipeline: (
    short: "pipeline",
    plural: "pipeline",
    description: [Sequenza automatizzata di passaggi in cui il risultato di ciascuno alimenta il successivo. Nel progetto indica sia il percorso dei dati dal gestionale al data warehouse, sia la generazione automatica dei documenti.],
  ),
  poc: (
    short: "PoC",
    plural: "PoC",
    long: "Proof of Concept",
    description: [Acronimo di Proof of Concept, per la definizione vedere ‘@proof-of-concept’.],
  ),
  postcondizione: (
    short: "postcondizione",
    plural: "postcondizioni",
    description: [Condizione che risulta vera al termine di un caso d’uso. Le postcondizioni di successo sono le stesse per lo scenario principale e per gli scenari alternativi, mentre i casi d’uso di errore ne hanno di proprie.],
  ),
  pr: (
    short: "PR",
    long: "Pull Request",
    description: [Acronimo di Pull Request, per la definizione vedere ‘@pull-request’.],
  ),
  precondizione: (
    short: "precondizione",
    plural: "precondizioni",
    description: [Condizione che deve essere vera prima dell’inizio di un caso d’uso, affinché possa essere eseguito.],
  ),
  preventivo: (
    short: "preventivo",
    plural: "preventivi",
    description: [Stima delle ore e dei costi necessari a svolgere le attività di un periodo, suddivisa per ruolo e per componente. Al termine del periodo viene confrontata con il @consuntivo.],
  ),
  processo: (
    short: "processo",
    plural: "processi",
    description: [Insieme di attività correlate e coese che trasformano ingressi (bisogni) in uscite (prodotti) secondo regole date, consumando risorse nel farlo.],
  ),
  product-baseline: (
    short: "product baseline",
    description: [Versione ufficiale e approvata degli artefatti di un sistema software (inclusi codice sorgente, configurazioni, dipendenze e documentazione tecnica) in un determinato punto del ciclo di vita, tipicamente in corrispondenza di una release. Costituisce il riferimento vincolante per il build, il collaudo, il rilascio in produzione e la gestione controllata delle modifiche.],
  ),
  produzione: (
    short: "produzione",
    description: [Processo di traduzione della progettazione in codice sorgente mediante la programmazione ed i test.],
  ),
  progettazione: (
    short: "progettazione",
    description: [Processo che definisce la struttura di un sistema, identificandone componenti, relazioni e livello di dettaglio necessari per la realizzazione. Serve a semplificarne lo sviluppo e la manutenzione futura.],
  ),
  progettista: (
    short: "progettista",
    description: [Ruolo che si occupa della progettazione dell’architettura di un progetto, al fine di assicurarsi codice più corretto e manutenibile.],
  ),
  progetto: (
    short: "progetto",
    description: [Insieme ordinato di attività, istanziate dai processi di ciclo di vita che soddisfano gli obiettivi dati.],
  ),
  programmatore: (
    short: "programmatore",
    description: [Ruolo che si occupa di svolgere le attività di codifica, data l’architettura.],
  ),
  project-board: (
    short: "project board",
    plural: "project board",
    description: [Bacheca realizzata con GitHub Projects, che mostra lo stato di issue e pull request. È il riferimento operativo del gruppo per assegnare le attività e controllarne l’avanzamento.],
  ),
  prompt: (
    short: "prompt",
    plural: "prompt",
    description: [Testo fornito a un modello linguistico, che contiene la richiesta ed eventuali istruzioni e informazioni di contesto.],
  ),
  proof-of-concept: (
    short: "Proof of Concept",
    description: [Prodotto dimostrativo atto a presentare la fattibilità dell’idea.],
  ),
  proponente: (
    short: "proponente",
    description: [La persona, il gruppo o l’organizzazione che propone un progetto, un’idea o un’iniziativa, e ne definisce obiettivi, requisiti e motivazioni. La proponente di ByteClub è Ergon Informatica s.r.l.],
  ),
  provider: (
    short: "provider",
    plural: "provider",
    description: [Fornitore di un servizio esterno. Nel progetto indica soprattutto i fornitori dei modelli linguistici, come OpenAI e Anthropic.],
  ),
  pull-request: (
    short: "pull request",
    plural: "pull request",
    description: [All’interno dell’ecosistema GitHub, uno strumento che permette di sospendere momentaneamente la pubblicazione di una modifica nel ramo principale del repository, in attesa di approvazione e/o workflow automatici (e.g. GitHub Action).],
  ),
  punto-di-consegna: (
    short: "punto di consegna",
    plural: "punti di consegna",
    description: [Luogo in cui la merce viene consegnata al cliente. È il livello di maggior dettaglio della gerarchia dei clienti indicata dalla proponente.],
  ),
  python: (
    short: "Python",
    plural: "Python",
    description: [Linguaggio di programmazione di alto livello, usato dal gruppo per il backend del PoC, per l’elaborazione dei dati e per gli script di automazione.],
  ),

  // --- Q ---
  query: (
    short: "query",
    plural: "query",
    description: [Richiesta di dati o informazioni inviata a un sistema, come un database o un motore di ricerca, per ottenere risultati specifici.],
  ),

  // --- R ---
  raw-data-store: (
    short: "Raw Data Store",
    plural: "Raw Data Store",
    description: [Archivio che conserva i dati grezzi così come vengono acquisiti dal gestionale aziendale, prima della trasformazione e del caricamento nel @data-warehouse.],
  ),
  react: (
    short: "React",
    plural: "React",
    description: [Libreria JavaScript per la costruzione di interfacce utente a componenti. La pianificazione dello sprint 4 ne prevede l’uso per la dashboard del PoC.],
  ),
  redattore: (
    short: "redattore",
    description: [Colui che scrive il documento, viene identificato come “Autore” nel registro delle modifiche.],
  ),
  registro-delle-operazioni: (
    short: "registro delle operazioni",
    plural: "registri delle operazioni",
    description: [Elenco delle operazioni svolte dagli utenti di SmartDashboard, conservato sul server e consultabile dall’amministratore di gestione. Dopo l’eliminazione di un account resta disponibile in forma anonima.],
  ),
  repository: (
    short: "repository",
    plural: "repository",
    description: [Uno spazio condiviso tra tutti i membri del gruppo, in cui viene memorizzato e versionato tutto il codice sorgente prodotto.],
  ),
  requisiti-di-qualita: (
    short: "requisiti di qualità",
    description: [Tipo di requisito che descrive le caratteristiche qualitative che il progetto deve possedere, come prestazioni, sicurezza, affidabilità e usabilità.],
  ),
  requisito-di-vincolo: (
    short: "requisito di vincolo",
    plural: "requisiti di vincolo",
    description: [Tipo di requisito che descrive le restrizioni imposte dall’azienda proponente che il progetto deve rispettare.],
  ),
  requisito-funzionale: (
    short: "requisito funzionale",
    plural: "requisiti funzionali",
    description: [Definiscono cosa il sistema deve fare, descrivendo le sue azioni e funzioni specifiche. Sono le capacità che l’utente si aspetta, come “aggiungere un prodotto al carrello” in un negozio online.],
  ),
  requisito-non-funzionale: (
    short: "requisito non funzionale",
    plural: "requisiti non funzionali",
    description: [Specificano come il sistema deve comportarsi mentre svolge quelle funzioni. Si concentrano su qualità come le prestazioni, la sicurezza o l’affidabilità, ad esempio “il sistema deve supportare 1000 utenti contemporanei senza rallentamenti”.],
  ),
  requisito-prestazionale: (
    short: "requisito prestazionale",
    plural: "requisiti prestazionali",
    description: [Tipo di requisito che fissa i valori attesi per tempi di risposta, volumi di dati o numero di utenti contemporanei. Nell’Analisi dei Requisiti è identificato dalla lettera P.],
  ),
  responsabile: (
    short: "responsabile",
    description: [Ruolo che si occupa di coordinare le attività del gruppo e garantire una pianificazione efficace.],
  ),
  retrospettiva: (
    short: "retrospettiva",
    plural: "retrospettive",
    description: [Riunione di fine sprint in cui il gruppo valuta che cosa ha funzionato e che cosa no, e definisce le azioni di miglioramento per lo sprint successivo.],
  ),
  rtb: (
    short: "RTB",
    long: "Requirements and Technology Baseline",
    description: [Baseline iniziale e vincolante di requisiti e tecnologie approvate per il progetto. Comprende requisiti funzionali, non funzionali, di sicurezza e conformità, insieme a strumenti, linguaggi, piattaforme e infrastrutture scelte. Costituisce il riferimento stabile per verificare coerenza e avanzamento. Qualsiasi modifica richiede revisione e approvazione formale.],
  ),

  // --- S ---
  sal: (
    short: "SAL",
    long: "Stato Avanzamento Lavori",
    description: [Acronimo di Stato Avanzamento Lavori, indica l’incontro periodico con la proponente, tenuto di norma ogni due settimane al termine dello sprint. Il gruppo presenta i risultati raggiunti, discute i dubbi emersi e concorda le decisioni, che vengono riportate in un verbale esterno.],
  ),
  scenario-alternativo: (
    short: "scenario alternativo",
    plural: "scenari alternativi",
    description: [Percorso di un caso d’uso diverso dallo scenario principale, che raggiunge le stesse postcondizioni.],
  ),
  scenario-di-errore: (
    short: "scenario di errore",
    plural: "scenari di errore",
    description: [Situazione in cui un caso d’uso non raggiunge le postcondizioni dello scenario principale. Rimanda al caso d’uso di errore che la descrive, il quale ha postcondizioni proprie.],
  ),
  scenario-principale: (
    short: "scenario principale",
    plural: "scenari principali",
    description: [Sequenza di passi con cui l’attore raggiunge l’obiettivo di un caso d’uso, in assenza di errori o varianti.],
  ),
  schede-kpi: (
    short: "schede KPI",
    description: [Widget che mostrano il valore di un indicatore chiave (@kpi) in un periodo. Possono riportarne la variazione percentuale rispetto a un valore di confronto presente nei dati, cioè quello dell’anno precedente oppure un obiettivo.],
  ),
  schema-a-fiocco-di-neve: (
    short: "schema a fiocco di neve",
    plural: "schemi a fiocco di neve",
    description: [Variante dello @schema-a-stella in cui le tabelle delle dimensioni sono a loro volta suddivise in più tabelle collegate. È lo schema del data warehouse fornito dalla proponente.],
  ),
  schema-a-stella: (
    short: "schema a stella",
    plural: "schemi a stella",
    description: [Schema (in inglese, star schema) di un @modello-dimensionale in cui la tabella dei fatti è al centro ed è collegata direttamente a una tabella per ogni dimensione.],
  ),
  self-service: (
    short: "self-service",
    description: [Modalità di interazione con un sistema che consente agli utenti di accedere a funzionalità e informazioni senza l’assistenza diretta di un operatore umano, spesso tramite interfacce intuitive e automatizzate.],
  ),
  server: (
    short: "server",
    description: [Sistema informatico (hardware o virtuale) che ospita applicazioni, elabora le richieste degli utenti, gestisce i database e distribuisce i dati attraverso una rete aziendale o tramite internet.],
  ),
  sessione: (
    short: "sessione",
    plural: "sessioni",
    description: [Periodo compreso tra l’accesso di un utente e la sua disconnessione. In SmartDashboard termina con il logout, dopo un tempo di inattività (25 minuti, se non modificato dall’amministratore di gestione) oppure quando l’account viene disabilitato o eliminato.],
  ),
  spi: (
    short: "SPI",
    plural: "SPI",
    long: "Schedule Performance Index",
    description: [Acronimo di Schedule Performance Index, è il rapporto tra il valore del lavoro completato e quello del lavoro pianificato. Un valore inferiore a 1 indica un ritardo.],
  ),
  sprint: (
    short: "sprint",
    plural: "sprint",
    description: [Ciclo di lavoro di durata fissa, tipico dello sviluppo Agile, durante il quale il gruppo si impegna a completare un insieme prefissato di attività per produrre un incremento del software. Per ByteClub la durata indicativa è di due settimane.],
  ),
  sql: (
    short: "SQL",
    long: "Structured Query Language",
    description: [Acronimo di Structured Query Language, è un linguaggio dichiarativo con lo scopo di definire, interrogare, modificare ed eliminare dati memorizzati all’interno di tabelle nei database relazionali.],
  ),
  stakeholder: (
    short: "stakeholder",
    description: [Qualunque persona, gruppo o organizzazione che ha interesse, influenza o è coinvolta nel progetto, includendo clienti, utenti, sviluppatori, dirigenti, fornitori e persino organizzazioni esterne.],
  ),
  sviluppo: (
    short: "sviluppo",
    description: [Attività pratica di scrittura, test e integrazione del codice necessaria a implementare le funzionalità definite durante la fase di progettazione.],
  ),

  // --- T ---
  tabella-dei-fatti: (
    short: "tabella dei fatti",
    plural: "tabelle dei fatti",
    description: [Tabella centrale di un @modello-dimensionale, che contiene le misure degli eventi da analizzare e i riferimenti alle dimensioni. Nel dataset della proponente i fatti sono le righe di fatturato.],
  ),
  tabelle-pivot: (
    short: "tabelle pivot",
    description: [Strumento di analisi dei dati che consente di riassumere, aggregare e visualizzare grandi quantità di informazioni in modo interattivo. Le tabelle pivot permettono di riorganizzare i dati, calcolare totali e medie, e creare report personalizzati per facilitare la comprensione e l’interpretazione dei dati.],
  ),
  template: (
    short: "template",
    plural: "template",
    description: [Modello predefinito che stabilisce la struttura e l’aspetto di un documento. Il gruppo usa template Typst condivisi per verbali, diari di bordo e documenti tecnici.],
  ),
  test: (
    short: "test",
    plural: "test",
    description: [Un processo dello sviluppo software che si occupa di verificare la funzionalità di una o più parti del prodotto.],
  ),
  test-di-accettazione: (
    short: "test di accettazione",
    plural: "test di accettazione",
    description: [Test concordato con la proponente per dimostrare che il prodotto soddisfa i requisiti. Ha prefisso TA.],
  ),
  test-di-integrazione: (
    short: "test di integrazione",
    plural: "test di integrazione",
    description: [Test che verifica il corretto funzionamento di più componenti collegati tra loro. Ha prefisso TI.],
  ),
  test-di-regressione: (
    short: "test di regressione",
    plural: "test di regressione",
    description: [Ripetizione di test già superati dopo una modifica, per accertarsi che non siano stati introdotti nuovi errori. Per l’assistente AI si esegue a ogni cambio di prompt o di modello.],
  ),
  test-di-sistema: (
    short: "test di sistema",
    plural: "test di sistema",
    description: [Test che verifica il prodotto completo rispetto ai requisiti. Ha prefisso TS.],
  ),
  test-di-unita: (
    short: "test di unità",
    plural: "test di unità",
    description: [Test che verifica in modo isolato una singola unità di codice, come una funzione o una classe. Ha prefisso TU.],
  ),
  token: (
    short: "token",
    plural: "token",
    description: [Termine con due significati. Nei modelli linguistici è l’unità in cui viene suddiviso il testo e su cui si misurano il consumo e il costo delle richieste. Nella gestione degli accessi è il codice che identifica la sessione di un utente autenticato.],
  ),
  tracciabilita: (
    short: "tracciabilità",
    plural: "tracciabilità",
    description: [Possibilità di ricostruire i collegamenti tra elementi del progetto, come un requisito, la sua fonte, i casi d’uso, il codice e i test che lo verificano.],
  ),
  trigger: (
    short: "trigger",
    plural: "trigger",
    description: [Evento o funzionalità che dà inizio a un caso d’uso.],
  ),
  typst: (
    short: "Typst",
    description: [Linguaggio di markup utilizzato dal gruppo per produrre tutti i documenti.],
  ),

  // --- U ---
  uml: (
    short: "UML",
    long: "Unified Modeling Language",
    description: [Acronimo di Unified Modeling Language, si tratta di un linguaggio di modellazione standard. Utilizzato per la visualizzazione di sistemi complessi tramite diagrammi, per esempio: diagrammi di classi, casi d’uso, diagrammi delle attività, etc.],
  ),
  utente-autenticato: (
    short: "utente autenticato",
    plural: "utenti autenticati",
    description: [Attore che ha effettuato l’accesso a SmartDashboard. Consulta le dashboard per cui possiede i permessi, applica filtri, esporta i dati e interroga l’assistente AI, ma non può creare né modificare dashboard.],
  ),
  utente-non-autenticato: (
    short: "utente non autenticato",
    plural: "utenti non autenticati",
    description: [Attore che non ha ancora effettuato l’accesso a SmartDashboard. Può soltanto autenticarsi o recuperare la password.],
  ),

  // --- V ---
  validazione: (
    short: "validazione",
    description: [Insieme di controlli per assicurarsi che un prodotto (o una parte di esso) soddisfi in modo congruo ciò per cui è stato creato.],
  ),
  ve: (
    short: "VE",
    long: "Verbale Esterno",
    description: [Acronimo di Verbale Esterno, viene utilizzato per tracciare nel tempo decisioni e azioni intraprese in un incontro esterno. Il codice associato ai VE segue la forma VE_YYYY-MM-DD (YYYY: anno, MM: mese, DD: giorno).],
  ),
  verifica: (
    short: "verifica",
    description: [Insieme di processi atti a garantire che una funzione all’interno di un prodotto soddisfi determinati requisiti.],
  ),
  verificatore: (
    short: "verificatore",
    description: [Ruolo che si occupa di assicurare la qualità dei prodotti e dei processi adottati, effettuando revisioni e test.],
  ),
  versionamento: (
    short: "versionamento",
    description: [Metodo per gestire e tenere traccia di documenti, codice o altri artefatti digitali, organizzandoli in versioni identificate da un codice univoco, in modo da poter monitorare modifiche, confrontare stati diversi e ripristinare versioni precedenti.],
  ),
  vi: (
    short: "VI",
    long: "Verbale Interno",
    description: [Acronimo di Verbale Interno, viene utilizzato per tracciare nel tempo decisioni e azioni intraprese in un incontro interno. Il codice associato ai VI segue la forma VI_YYYY-MM-DD (YYYY: anno, MM: mese, DD: giorno).],
  ),

  // --- W ---
  walkthrough: (
    short: "walkthrough",
    plural: "walkthrough",
    description: [Tecnica di analisi statica in cui l’autore accompagna i revisori nell’esame del prodotto, illustrandone struttura e contenuto.],
  ),
  way-of-working: (
    short: "way of working",
    description: [Insieme di metodologie e strutture organizzative approvate dall’intero gruppo per svolgere in modo coerente i propri compiti.],
  ),
  wcag: (
    short: "WCAG",
    plural: "WCAG",
    long: "Web Content Accessibility Guidelines",
    description: [Acronimo di Web Content Accessibility Guidelines, sono le linee guida del W3C per rendere i contenuti web accessibili anche alle persone con disabilità. Il gruppo fa riferimento alla versione 2.2, livello AA.],
  ),
  whitelist: (
    short: "whitelist",
    plural: "whitelist",
    description: [Elenco esplicito degli elementi consentiti: tutto ciò che non vi compare è escluso. Nel progetto indica le tabelle e le colonne a cui l’assistente AI può accedere.],
  ),
  widget: (
    short: "widget",
    plural: "widget",
    description: [Elemento dell’interfaccia grafica di un software che consente all’utente di interagire con il sistema, come grafici o tabelle in SmartDashboard. I widget facilitano l’accesso a funzionalità e informazioni, migliorando l’esperienza dell’utente.],
  ),
  whatsapp: (
    short: "WhatsApp",
    description: [Applicazione di messaggistica istantanea adottata dal gruppo ByteClub per le comunicazioni interne e per le comunicazioni esterne con la proponente.],
  ),
  workflow: (
    short: "workflow",
    plural: "workflow",
    description: [Sequenza di attività che porta a un risultato. In GitHub Actions è una procedura automatica avviata da un evento, come la compilazione dei documenti a ogni modifica.],
  ),
)

// CONFIGURAZIONE DEL GLOSSARIO

#let gruppo = "ByteClub"
#let alfabeto = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".clusters()
#let ultimo-indice = state("ultimo-indice", -1)

#show: documento.with(
  titolo: "Glossario",
  versione: "0.2.1",
  mostraInformazioni: true,
  mostraRegistro: true,
  stato: "Da Approvare",
  redazione: (BG, EH),
  verifica: "",
  approvazione: "",
  proprietario: gruppo,
  uso: "Interno",
  destinatari: gruppo,
  indice: true,
  registroModifiche: (
    ("0.2.1", "2026-12-30", "Corrette le definizioni dopo la verifica", EH, BG),
    ("0.2.0", "2026-12-30", "Aggiunti i termini mancanti usati negli altri documenti e aggiornate le definizioni superate", EH, BG),
    ("0.1.3", "2026-11-25", "Corrette definizioni dopo la verifica e aggiunti termini mancanti", BG, LS),
    ("0.1.2", "2026-11-21", "Automazione generazione glossario con pacchetto glossy", BG, LS),
    ("0.1.1", "2026-11-13", "Aggiunti nuovi termini", BG, LS),
    ("0.1.0", "2026-11-12", "Formattazione e prima stesura del documento", BG, LS),
  ),
)

// Inizializzazione glossy per i rimandi interni nelle descrizioni (es. @database, @dbms)
#show: init-glossary.with(termini)

// Formattazione dei titoli e dell'indice
#set heading(numbering: none)
#show heading.where(level: 1): set align(center)
#show heading.where(level: 2): set heading(outlined: false)

= Introduzione
Il documento definisce in modo univoco i termini adottati all’interno del progetto, così da evitare interpretazioni personali o variazioni di significato. Le definizioni sono presentate in ordine alfabetico per rendere la consultazione diretta e stabile nel tempo. Quando un termine compare nei documenti con un significato vincolato dal Glossario, viene segnalato con la notazione:
#align(center)[termine#super[G]]

#pagebreak()

#glossary(
  title: "",
  sort: true,
  ignore-case: true,
  show-all: true,
  theme: (
    section: (title, body) => body,
    group: (name, index, total, body) => body,
    entry: (entry, index, total) => {
      let iniziale = upper(entry.short.first())
      let target = alfabeto.position(l => l == iniziale)

      if target != none {
        context {
          let prev = ultimo-indice.get()
          for i in range(prev + 1, target + 1) {
            if i > 0 { pagebreak() }
            heading(level: 1, alfabeto.at(i))
          }
        }
        ultimo-indice.update(target)
      }

      [
        == #entry.short #entry.label
        #entry.description
      ]
    },
  ),
)

// Inserimento delle lettere senza termini disponibili
#context {
  let prev = ultimo-indice.get()
  for i in range(prev + 1, alfabeto.len()) {
    if i > 0 { pagebreak() }
    heading(level: 1, alfabeto.at(i))
  }
}