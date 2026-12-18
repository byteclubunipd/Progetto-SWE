// ============================================================================
// REQUISITI E CASI D'USO DI SMARTDASHBOARD
//
// Questo file è l'unica fonte dei requisiti e dei casi d'uso. Tabelle, schede,
// matrici di tracciamento, riepilogo e link vengono generati da qui.
// Il prefisso `_` nel nome lo esclude dalla build: non è un documento a sé,
// viene importato da Analisi_dei_Requisiti.typ.
//
// Struttura del file:
//   1. DATI      fonti ricorrenti, requisiti, casi d'uso   <- si modifica qui
//   2. FUNZIONI  generazione di tabelle, schede, matrici   <- di norma non si tocca
//   3. CONTROLLI coerenza dei dati, eseguiti a ogni compilazione
//
// Nomenclatura dei codici: si vedano le Norme di Progetto.
// ============================================================================

// ############################################################################
// 1. DATI
// ############################################################################

// ---------------------------------------------------------------------------
// Fonti ricorrenti
// ---------------------------------------------------------------------------

#let linkCapitolato = "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf"
#let linkVerbaleEsterno = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Esterni/VE_2026-11-13.pdf"
#let linkVerbaleErgon04 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/2_Candidatura/Verbali/Esterni/VE_2026-11-04.pdf"
#let fonteCapitolato = link(linkCapitolato)[C7]
#let fonteIssue104 = link("https://github.com/ByteClubUnipd/Progetto-SWE/issues/104")[Issue 104]

// ---------------------------------------------------------------------------
// Aree dei requisiti funzionali: il numero è la prima cifra del codice.
// ---------------------------------------------------------------------------

#let aree-funzionali = (
  "1": [Gestione dei dati],
  "2": [Autenticazione e gestione utenti],
  "3": [Creazione e gestione delle dashboard],
  "4": [Gestione dei widget],
  "5": [Interazione con i dati],
  "6": [Esportazione],
  "7": [Assistente basato sull'intelligenza artificiale],
)

// ---------------------------------------------------------------------------
// Requisiti
//
//   codice       codice univoco, es. "RFOB3.2" o "RQDE1"
//   tipo         "F" funzionale, "Q" qualità, "P" prestazionale, "V" vincolo
//   priorita     "OB" obbligatorio, "DE" desiderabile, "OP" opzionale
//   descrizione  testo del requisito
//   fonti        lista delle fonti, () se non ancora indicate
//   uc           id dei casi d'uso collegati (senza "UC_"), () se nessuno
// ---------------------------------------------------------------------------

#let requisiti = (
  // --- RFOB1 Gestione dei dati ---------------------------------------------
  (
    codice: "RFOB1.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'acquisizione dei dati provenienti dal gestionale aziendale (ERP).],
    fonti: (fonteCapitolato,),
    uc: (),
  ),
  (
    codice: "RFOB1.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la memorizzazione dei dati grezzi in un archivio dedicato (Raw Data Store).],
    fonti: (fonteCapitolato,),
    uc: (),
  ),
  (
    codice: "RFOB1.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la trasformazione e la pulizia dei dati acquisiti.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB1.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il consolidamento dei dati in un Data Warehouse.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB1.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve organizzare i dati secondo un modello dimensionale adatto alle interrogazioni analitiche.],
    fonti: (),
    uc: (),
  ),

  // --- RFOB2 Autenticazione e gestione utenti ------------------------------
  (
    codice: "RFOB2.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti di autenticarsi.],
    fonti: (fonteCapitolato,),
    uc: ("01", "01.1"),
  ),
  (
    codice: "RFOB2.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti autenticati di accedere alle proprie dashboard.],
    fonti: (fonteCapitolato,),
    uc: ("04",),
  ),
  (
    codice: "RFOB2.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve associare le configurazioni delle dashboard al rispettivo utente.],
    fonti: (),
    uc: ("04", "05", "06"),
  ),

  // --- RFOB3 Creazione e gestione delle dashboard --------------------------
  (
    codice: "RFOB3.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti di creare dashboard personalizzate.],
    fonti: (),
    uc: ("05",),
  ),
  (
    codice: "RFOB3.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'aggiunta di widget mediante un'interfaccia drag & drop.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB3.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il posizionamento e il ridimensionamento dei widget su una griglia.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB3.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la modifica delle dashboard esistenti.],
    fonti: (),
    uc: ("06",),
  ),
  (
    codice: "RFOB3.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il salvataggio delle configurazioni delle dashboard.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB3.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il recupero delle dashboard precedentemente salvate.],
    fonti: (),
    uc: ("04",),
  ),

  // --- RFOB4 Gestione dei widget -------------------------------------------
  (
    codice: "RFOB4.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la creazione di grafici a barre.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la creazione di grafici a linee.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la creazione di grafici a torta.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la visualizzazione di indicatori KPI.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la creazione di indicatori a quadrante (gauge).],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la visualizzazione dei dati mediante tabelle.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.7", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la visualizzazione dei dati mediante tabelle pivot.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.8", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la visualizzazione di mappe geografiche.],
    fonti: (),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB4.9", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la configurazione dei widget in base ai dati da visualizzare.],
    fonti: (),
    uc: ("05", "06"),
  ),

  // --- RFOB5 Interazione con i dati ----------------------------------------
  (
    codice: "RFOB5.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'applicazione di filtri trasversali alle dashboard.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB5.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per periodo temporale.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB5.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per area geografica.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB5.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per linea di prodotto.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB5.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per agente.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB5.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'esplorazione interattiva dei dati a diversi livelli di dettaglio.],
    fonti: (),
    uc: (),
  ),

  // --- RFOB6 Esportazione --------------------------------------------------
  (
    codice: "RFOB6.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'esportazione delle dashboard in formato PDF.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB6.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'esportazione dei dati delle dashboard in formato Excel.],
    fonti: (),
    uc: (),
  ),

  // --- RFOB7 Assistente AI -------------------------------------------------
  (
    codice: "RFOB7.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve mettere a disposizione un assistente AI integrato nell'interfaccia della web application.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB7.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti di formulare richieste relative ai dati utilizzando il linguaggio naturale.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB7.3", tipo: "F", priorita: "OB",
    descrizione: [L'assistente AI deve interpretare le richieste dell'utente utilizzando il modello dei dati disponibile.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFOB7.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la generazione automatica di visualizzazioni a partire dalle richieste in linguaggio naturale.],
    fonti: (),
    uc: (),
  ),

  // --- RFDE7 Assistente AI, desiderabili -----------------------------------
  (
    codice: "RFDE7.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'assistente AI di individuare e proporre widget pertinenti alle richieste dell'utente.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFDE7.2", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'assistente AI di suggerire modifiche e integrazioni alla dashboard corrente.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFDE7.3", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire l'individuazione automatica di anomalie nei dati visualizzati.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFDE7.4", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire l'individuazione di tendenze, stagionalità e scostamenti significativi.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFDE7.5", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe presentare gli insight individuati mediante brevi descrizioni testuali.],
    fonti: (),
    uc: (),
  ),
  (
    codice: "RFDE7.6", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'utente di richiedere spiegazioni relative a specifici grafici o indicatori @kpi.],
    fonti: (),
    uc: (),
  ),

  // --- Qualità, obbligatori ------------------------------------------------
  (
    codice: "RQOB1", tipo: "Q", priorita: "OB",
    descrizione: [L’interfaccia web deve adattare la disposizione dei contenuti alle dimensioni dello schermo, mantenendo consultabili dashboard e tabelle su desktop e tablet.],
    fonti: (link(linkCapitolato)[C7 §2.1], link(linkVerbaleEsterno)[VE 13/11/2026, D18.3]),
    uc: (),
  ),
  (
    codice: "RQOB2", tipo: "Q", priorita: "OB",
    descrizione: [Le risposte generate dall’assistente AI devono essere coerenti con i dati e i metadati pertinenti alla richiesta dell’utente.],
    fonti: (link(linkCapitolato)[C7 §3], link(linkVerbaleErgon04)[VE 04/11/2026, §3.3]),
    uc: (),
  ),
  (
    codice: "RQOB3", tipo: "Q", priorita: "OB",
    descrizione: [Il sistema deve impedire a un utente autenticato di consultare o modificare una dashboard per la quale non dispone dei permessi, anche in caso di richiesta diretta tramite API.],
    fonti: (link(linkCapitolato)[C7 §2.1], link(linkVerbaleErgon04)[VE 04/11/2026, §3.4], [Analisi interna del gruppo]),
    uc: ("04", "06", "07"),
  ),
  (
    codice: "RQOB4", tipo: "Q", priorita: "OB",
    descrizione: [La documentazione di progetto deve descrivere l’architettura e le tecnologie utilizzate, lo schema della base di dati, il modello dimensionale del data warehouse e il funzionamento della piattaforma, con particolare riferimento al layer di intelligenza artificiale.],
    fonti: (link(linkCapitolato)[C7 §5],),
    uc: (),
  ),
  (
    codice: "RQOB5", tipo: "Q", priorita: "OB",
    descrizione: [Il codice sorgente prodotto deve essere reso disponibile tramite un repository pubblico.],
    fonti: (link(linkCapitolato)[C7 §5],),
    uc: (),
  ),
  (
    codice: "RQOB6", tipo: "Q", priorita: "OB",
    descrizione: [Il gruppo deve verificare le risposte dell’assistente AI mediante una suite di test empirici che associ a ciascuna richiesta di prova una risposta attesa con cui confrontare il risultato ottenuto.],
    fonti: (link(linkVerbaleErgon04)[VE 04/11/2026, §3.3],),
    uc: (),
  ),
  (
    codice: "RQOB7", tipo: "Q", priorita: "OB",
    descrizione: [Le attività di progetto devono essere svolte secondo le procedure definite nelle Norme di Progetto del gruppo ByteClub.],
    fonti: ([Norme di Progetto, decisione interna del gruppo],),
    uc: (),
  ),

  // --- Qualità, desiderabili -----------------------------------------------
  (
    codice: "RQDE1", tipo: "Q", priorita: "DE",
    descrizione: [A parità di dati, filtri, raggruppamenti e funzione di aggregazione, i valori aggregati e i totali generali mostrati nelle diverse visualizzazioni devono corrispondere a quelli calcolati sui dati restituiti dalle API.],
    fonti: (fonteIssue104,),
    uc: (),
  ),
  (
    codice: "RQDE2", tipo: "Q", priorita: "DE",
    descrizione: [Per la selezione esportata, le intestazioni, i valori e le aggregazioni presenti nel file devono corrispondere a quelli della visualizzazione di origine al momento dell’esportazione, senza omissioni.],
    fonti: (fonteIssue104, link(linkVerbaleEsterno)[VE 13/11/2026, D18.4]),
    uc: (),
  ),
  (
    codice: "RQDE3", tipo: "Q", priorita: "DE",
    descrizione: [Al passaggio tra tema chiaro e tema scuro, tutti i widget devono adottare il tema selezionato senza richiedere il ricaricamento della pagina. Testi, etichette e valori devono rimanere leggibili in entrambi i temi.],
    fonti: (fonteIssue104, link(linkCapitolato)[C7 §2.1]),
    uc: (),
  ),

  // --- Prestazionali, obbligatori ------------------------------------------
  (
    codice: "RPOB1", tipo: "P", priorita: "OB",
    descrizione: [La piattaforma deve mantenere contenuti i tempi di caricamento delle dashboard anche per dataset di grandi dimensioni. Il volume di riferimento e il tempo massimo di caricamento sono da concordare con la proponente.],
    fonti: (link(linkCapitolato)[C7 §2.1],),
    uc: (),
  ),

  // --- Prestazionali, desiderabili -----------------------------------------
  (
    codice: "RPDE1", tipo: "P", priorita: "DE",
    descrizione: [Per dataset fino a 100.000 righe, il tempo trascorso tra la richiesta di elaborazione di una tabella pivot e la disponibilità del risultato deve essere inferiore a 2 secondi. Per dataset più grandi, il tempo accettabile è da concordare con la proponente.],
    fonti: (fonteIssue104,),
    uc: (),
  ),
  (
    codice: "RPDE2", tipo: "P", priorita: "DE",
    descrizione: [Il tempo di risposta a richieste simultanee deve rispettare la soglia prevista per il carico di prova. Il numero di richieste concorrenti, l’operazione di riferimento e la soglia di latenza sono da concordare con la proponente.],
    fonti: (fonteIssue104,),
    uc: (),
  ),

  // --- Vincolo, obbligatori ------------------------------------------------
  (
    codice: "RVOB1", tipo: "V", priorita: "OB",
    descrizione: [L’architettura deve mantenere la separazione logica tra i componenti che acquisiscono i dati, quelli che li elaborano per l’analisi e quelli che li presentano tramite l’applicazione web.],
    fonti: (link(linkCapitolato)[C7 §2.2],),
    uc: (),
  ),
  (
    codice: "RVOB2", tipo: "V", priorita: "OB",
    descrizione: [L’assistente AI deve operare esclusivamente sui dati e sui metadati messi a disposizione dalla piattaforma.],
    fonti: (link(linkCapitolato)[C7 §3],),
    uc: (),
  ),
  (
    codice: "RVOB3", tipo: "V", priorita: "OB",
    descrizione: [Le interrogazioni rivolte al livello dati non devono essere esposte direttamente al frontend.],
    fonti: (link(linkCapitolato)[C7 §3],),
    uc: (),
  ),
)

// ---------------------------------------------------------------------------
// Casi d'uso
//
// Le chiavi ammesse sono i parametri di `scheda-uc` (sezione 2): un campo non
// rilevante si omette, una chiave scritta male fa fallire la compilazione.
// L'id è gerarchico: "01" è UC_01, "01.2" è UC_01.2, figlio di UC_01.
// Per citare un caso d'uso nel testo: @uc-01.2
// I requisiti associati NON si scrivono qui: sono ricavati dal campo `uc`
// dei requisiti.
// ---------------------------------------------------------------------------

#let casi-uso = (
  (
    id: "01",
    titolo: [Autenticazione con username e password],
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente dispone di un account e non ha ancora effettuato l'accesso al sistema.],
    trigger: [L'utente richiede di accedere a SmartDashboard.],
    scenario: (
      [L'utente inserisce il proprio username e la propria password.],
      [L'utente conferma la richiesta di accesso.],
      [Il sistema riconosce le credenziali e consente all'utente di accedere alle funzionalità previste dal suo ruolo.],
    ),
    postcondizioni: [Al termine del login, l'utente dispone di una sessione autenticata e può accedere alle funzionalità previste dal proprio ruolo.],
    errori: (
      [*Credenziali non valide.* Il sistema segnala che l'autenticazione non è riuscita (si veda @uc-01.1). L'utente rimane non autenticato e può effettuare un nuovo tentativo.],
      [*Account disabilitato.* Il sistema segnala che l'account è disabilitato e non consente l'accesso (si veda @uc-15). L'utente rimane non autenticato.],
    ),
  ),
  (
    id: "01.1",
    titolo: [Visualizzazione dell'errore di autenticazione],
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente ha inviato una richiesta di accesso con username e password.],
    trigger: [Il sistema rileva che le credenziali inserite non sono valide.],
    scenario: (
      [Il sistema mostra un messaggio che informa l'utente che username o password non sono corretti, senza indicare quale dei due sia errato.],
      [L'utente visualizza il messaggio nella schermata di accesso.],
    ),
    postcondizioni: [L'utente rimane non autenticato e può effettuare un nuovo tentativo di accesso.],
  ),
  (
    id: "02",
    titolo: [Modifica volontaria della password],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva.],
    trigger: [L'utente richiede di modificare la propria password.],
    scenario: (
      [L'utente accede alla funzione di modifica della password.],
      [L'utente inserisce la password attuale e la nuova password, ripetendo quest'ultima per conferma.],
      [L'utente invia la richiesta.],
      [Il sistema aggiorna la password e comunica l'esito all'utente.],
    ),
    postcondizioni: [Per gli accessi successivi è valida la nuova password. La password precedente non consente più l'accesso.],
    errori: (
      [*Password attuale errata.* Il sistema segnala che la password attuale non è corretta. La password non viene modificata.],
      [*Conferma non coincidente.* Il sistema segnala che la nuova password e la sua conferma non coincidono. La password non viene modificata.],
    ),
  ),
  (
    id: "03",
    titolo: [Reimpostazione della password dimenticata],
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente dispone di un account, a cui è associato un indirizzo email, e non ricorda la password necessaria per accedere.],
    trigger: [L'utente necessita di recuperare l'accesso al proprio account a causa della password dimenticata.],
    scenario: (
      [L'utente richiede il recupero della password.],
      [Il sistema invia all'utente un'email contenente un collegamento per reimpostare la password.],
      [L'utente apre il collegamento e inserisce una nuova password.],
      [Il sistema registra la nuova password in sostituzione di quella dimenticata.],
    ),
    postcondizioni: [L'utente può autenticarsi con la nuova password.],
    errori: (
      [*Collegamento non valido.* Il sistema segnala che il collegamento non è più valido e consente di effettuare una nuova richiesta di recupero. La password non viene modificata.],
    ),
  ),
  (
    id: "04",
    titolo: [Visualizzazione delle dashboard salvate],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha effettuato l'accesso al sistema.],
    trigger: [L'utente richiede di visualizzare le dashboard disponibili.],
    scenario: (
      [L'utente accede alla sezione dedicata alle dashboard.],
      [Il sistema recupera le dashboard associate all'utente e per le quali possiede i permessi di visualizzazione, assegnati direttamente o tramite un gruppo di cui fa parte.],
      [Il sistema mostra all'utente l'elenco delle dashboard disponibili.],
      [L'utente seleziona una dashboard.],
      [Il sistema recupera la configurazione salvata e mostra la dashboard selezionata.],
    ),
    postcondizioni: [L'utente visualizza una dashboard recuperata dalla persistenza del sistema.],
    errori: (
      [Se l'utente non possiede dashboard accessibili, il sistema mostra un messaggio informativo.],
      [Se la dashboard selezionata non è più disponibile, il sistema segnala l'impossibilità di recuperarla.],
      [Se l'utente richiede una dashboard per la quale non dispone dei permessi di visualizzazione, anche tramite una richiesta diretta, il sistema nega l'accesso e lo segnala all'utente.],
    ),
  ),
  (
    id: "05",
    titolo: [Creazione e salvataggio di una dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per creare dashboard.],
    trigger: [L'utente richiede la creazione di una nuova dashboard.],
    scenario: (
      [L'utente avvia la creazione di una nuova dashboard.],
      [L'utente definisce il nome e le caratteristiche della dashboard.],
      [L'utente aggiunge e configura i widget desiderati.],
      [L'utente organizza i widget all'interno della dashboard.],
      [L'utente conferma il salvataggio.],
      [Il sistema registra la dashboard e la relativa configurazione nella persistenza.],
    ),
    postcondizioni: [La nuova dashboard è stata salvata e risulta disponibile per le successive consultazioni.],
    errori: (
      [Se i dati inseriti non sono validi, il sistema segnala gli errori e richiede la correzione.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'utente che la dashboard non è stata registrata correttamente.],
    ),
  ),
  (
    id: "06",
    titolo: [Modifica e salvataggio di una dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è l'amministratore che ha creato la dashboard selezionata, oppure è l'amministratore di gestione. La dashboard esiste nella persistenza.],
    trigger: [L'utente richiede la modifica di una dashboard esistente.],
    scenario: (
      [L'utente seleziona la dashboard da modificare.],
      [Il sistema recupera la configurazione precedentemente salvata.],
      [L'utente modifica le caratteristiche della dashboard, i widget o la loro disposizione.],
      [L'utente conferma le modifiche.],
      [Il sistema aggiorna la configurazione della dashboard nella persistenza.],
    ),
    postcondizioni: [La dashboard contiene la nuova configurazione, che risulta disponibile per le successive consultazioni.],
    errori: (
      [Se la dashboard non è più disponibile, il sistema informa l'utente.],
      [Se si verifica un errore durante il salvataggio, il sistema segnala che le modifiche non sono state registrate.],
    ),
  ),
  (
    id: "07",
    titolo: [Gestione dei permessi di visualizzazione delle dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è l'amministratore che ha creato la dashboard selezionata. Esiste almeno un utente registrato.],
    trigger: [L'utente richiede di modificare i permessi di visualizzazione di una dashboard.],
    scenario: (
      [L'utente seleziona la dashboard di cui desidera gestire i permessi.],
      [Il sistema recupera gli utenti, i gruppi di utenti e i relativi permessi associati alla dashboard.],
      [L'utente seleziona gli utenti o i gruppi di utenti a cui concedere o revocare il permesso di visualizzazione.],
      [L'utente conferma le modifiche.],
      [Il sistema aggiorna nella persistenza le associazioni tra la dashboard e gli utenti o i gruppi selezionati.],
    ),
    postcondizioni: [I permessi di visualizzazione della dashboard risultano aggiornati e vengono applicati alle successive richieste di accesso. Una dashboard assegnata a un gruppo è visibile a tutti i suoi membri.],
    errori: (
      [Se uno degli utenti o dei gruppi selezionati non esiste, il sistema segnala l'errore.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'utente che le modifiche non sono state registrate.],
    ),
  ),
  (
    id: "08",
    titolo: [Creazione di un nuovo utente],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per creare nuovi utenti.],
    trigger: [L'amministratore di gestione richiede la registrazione di un nuovo utente.],
    scenario: (
      [L'amministratore di gestione accede alla sezione di gestione degli utenti.],
      [Inserisce le informazioni richieste per il nuovo account.],
      [Seleziona il ruolo da assegnare al nuovo utente.],
      [Conferma la creazione dell'account.],
      [Il sistema registra le informazioni dell'utente e il ruolo assegnato nella persistenza.],
      [Il sistema conferma l'avvenuta creazione dell'account.],
    ),
    postcondizioni: [Il nuovo utente è registrato nella piattaforma e dispone del ruolo assegnato.],
    errori: (
      [Se le informazioni inserite non sono valide, il sistema segnala gli errori.],
      [Se esiste già un account con lo stesso username, il sistema impedisce la registrazione e informa l'amministratore.],
      [Se si verifica un errore durante il salvataggio, il sistema segnala che l'account non è stato creato.],
    ),
  ),
  (
    id: "09",
    titolo: [Modifica dei dati e del ruolo di un utente],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account. L'utente da modificare è registrato nella piattaforma.],
    trigger: [L'amministratore di gestione richiede la modifica delle informazioni o del ruolo di un account.],
    scenario: (
      [L'amministratore di gestione seleziona l'account da modificare.],
      [Il sistema recupera le informazioni associate all'account.],
      [L'amministratore di gestione modifica i dati o il ruolo assegnato.],
      [Conferma le modifiche.],
      [Il sistema aggiorna le informazioni dell'account nella persistenza.],
    ),
    postcondizioni: [Le informazioni e il ruolo dell'utente risultano aggiornati nella piattaforma.],
    errori: (
      [Se l'account selezionato non esiste, il sistema segnala l'impossibilità di effettuare la modifica.],
      [Se i dati inseriti non sono validi, il sistema richiede la loro correzione.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'amministratore che le modifiche non sono state registrate.],
    ),
  ),
  (
    id: "10",
    titolo: [Gestione delle impostazioni generali della piattaforma],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per accedere alle impostazioni generali.],
    trigger: [L'amministratore di gestione richiede di visualizzare o modificare le impostazioni della piattaforma.],
    scenario: (
      [L'amministratore di gestione accede alla sezione delle impostazioni generali.],
      [Il sistema recupera le configurazioni attualmente salvate.],
      [L'utente modifica le impostazioni desiderate, comprese le configurazioni delle API degli LLM e gli eventuali limiti di utilizzo.],
      [L'utente conferma le modifiche.],
      [Il sistema verifica la validità delle configurazioni inserite.],
      [Il sistema registra le nuove impostazioni nella persistenza.],
    ),
    postcondizioni: [Le impostazioni generali della piattaforma risultano aggiornate.],
    errori: (
      [Se le configurazioni inserite non sono valide, il sistema segnala gli errori e richiede la correzione.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'utente che le modifiche non sono state registrate.],
    ),
  ),
  (
    id: "11",
    titolo: [Abilitazione e disabilitazione delle funzionalità],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire le funzionalità della piattaforma.],
    trigger: [L'amministratore di gestione richiede di abilitare o disabilitare una funzionalità.],
    scenario: (
      [L'amministratore di gestione accede alla sezione di gestione delle funzionalità.],
      [Il sistema recupera lo stato delle funzionalità attualmente disponibili.],
      [L'utente seleziona la funzionalità da modificare.],
      [L'utente ne modifica lo stato, abilitandola o disabilitandola.],
      [L'utente conferma la modifica.],
      [Il sistema aggiorna lo stato della funzionalità nella persistenza.],
    ),
    postcondizioni: [Lo stato della funzionalità risulta aggiornato e viene applicato dalla piattaforma.],
    errori: (
      [Se la funzionalità selezionata non è disponibile, il sistema segnala l'impossibilità di modificarne lo stato.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'utente che la modifica non è stata registrata.],
    ),
  ),
  (
    id: "12",
    titolo: [Logout],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva.],
    trigger: [L'utente richiede di uscire dal sistema.],
    scenario: (
      [L'utente seleziona la funzione di logout.],
      [Il sistema termina la sessione dell'utente.],
      [Il sistema mostra la schermata di accesso.],
    ),
    postcondizioni: [L'utente non è più autenticato. Per accedere nuovamente alle funzionalità riservate deve autenticarsi di nuovo.],
  ),
  (
    id: "13",
    titolo: [Scadenza della sessione per inattività],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva.],
    trigger: [La sessione resta inattiva oltre il tempo massimo previsto.],
    scenario: (
      [Il sistema rileva che la sessione è rimasta inattiva oltre il tempo massimo previsto.],
      [Il sistema termina la sessione dell'utente.],
      [Alla richiesta successiva dell'utente, il sistema mostra la schermata di accesso.],
    ),
    postcondizioni: [L'utente non è più autenticato. Per accedere nuovamente alle funzionalità riservate deve autenticarsi di nuovo.],
  ),
  (
    id: "14",
    titolo: [Reimpostazione della password di un utente],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account. L'utente di cui reimpostare la password è registrato nella piattaforma.],
    trigger: [L'amministratore di gestione richiede di reimpostare la password di un utente.],
    scenario: (
      [L'amministratore di gestione seleziona l'account dell'utente.],
      [Assegna una nuova password all'utente.],
      [Conferma la reimpostazione.],
      [Il sistema registra la nuova password in sostituzione della precedente.],
    ),
    postcondizioni: [L'utente può autenticarsi con la nuova password assegnata, che può mantenere o modificare in seguito. La password precedente non consente più l'accesso.],
    errori: (
      [Se l'account selezionato non esiste, il sistema segnala l'impossibilità di reimpostare la password.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'amministratore che la password non è stata modificata.],
    ),
  ),
  (
    id: "15",
    titolo: [Disabilitazione e riabilitazione di un account],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account. L'account da gestire è registrato nella piattaforma.],
    trigger: [L'amministratore di gestione richiede di disabilitare o riabilitare un account.],
    scenario: (
      [L'amministratore di gestione seleziona l'account da gestire.],
      [Il sistema mostra lo stato attuale dell'account.],
      [L'amministratore di gestione disabilita l'account oppure, se è già disabilitato, lo riabilita.],
      [Conferma l'operazione.],
      [Il sistema aggiorna lo stato dell'account nella persistenza, senza eliminarne i dati.],
    ),
    postcondizioni: [Lo stato dell'account risulta aggiornato. Un account disabilitato non consente l'accesso al sistema. I dati dell'account e la tracciabilità delle operazioni svolte dall'utente restano conservati.],
    errori: (
      [Se l'account selezionato non esiste, il sistema segnala l'impossibilità di modificarne lo stato.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'amministratore che lo stato dell'account non è stato modificato.],
    ),
  ),
  (
    id: "16",
    titolo: [Gestione dei gruppi di utenti],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account.],
    trigger: [L'amministratore di gestione richiede di creare, modificare o eliminare un gruppo di utenti.],
    scenario: (
      [L'amministratore di gestione accede alla sezione di gestione dei gruppi.],
      [Il sistema mostra i gruppi esistenti e i relativi membri.],
      [L'amministratore di gestione crea un nuovo gruppo oppure seleziona un gruppo esistente.],
      [Definisce il nome del gruppo e aggiunge o rimuove i membri.],
      [Conferma le modifiche.],
      [Il sistema registra il gruppo e i suoi membri nella persistenza.],
    ),
    postcondizioni: [I gruppi di utenti e i relativi membri risultano aggiornati nella persistenza. Ai membri di un gruppo sono visibili le dashboard assegnate al gruppo.],
    alternativi: (
      [*Eliminazione di un gruppo.* L'amministratore di gestione seleziona un gruppo esistente e ne conferma l'eliminazione. Il sistema elimina il gruppo dalla persistenza, senza modificare gli account dei suoi membri.],
    ),
    errori: (
      [Se i dati inseriti non sono validi, il sistema segnala gli errori e richiede la correzione.],
      [Se si verifica un errore durante il salvataggio, il sistema informa l'amministratore che le modifiche non sono state registrate.],
    ),
  ),
)

// ############################################################################
// 2. FUNZIONI
// ############################################################################

#import "/docs/5_Templates/base.typ": riempimentoTabella, bulhref

#let nomi-tipo = (
  F: "funzionali",
  Q: "di qualità",
  P: "prestazionali",
  V: "di vincolo",
)
#let nomi-priorita = (
  OB: "obbligatori",
  DE: "desiderabili",
  OP: "opzionali",
)

// --- Link -----------------------------------------------------------------

// Etichette: intestazione di un caso d'uso, riga di un requisito nella sua
// tabella e riga dello stesso requisito nella matrice di tracciamento.
#let _etichetta-uc(id) = label("uc-" + id)
#let _etichetta-req(codice) = label("req-" + codice)

#let _etichetta-traccia(codice) = label("traccia-" + codice)

#let link-uc(id) = bulhref(_etichetta-uc(id), "UC_" + id)
#let link-req(codice) = bulhref(_etichetta-req(codice), codice)

#let requisiti-di-uc(id) = requisiti.filter(r => id in r.uc).map(r => r.codice)

#let _o-trattino(elementi, separatore) = if elementi.len() == 0 [---] else {
  elementi.join(separatore)
}

// Area di un requisito funzionale: la cifra tra il prefisso e il punto.
#let _area(codice) = codice.slice(4).split(".").first()

// --- Tabella generica -----------------------------------------------------

// Spezzabile su più pagine, con l'intestazione ripetuta a ogni pagina.
#let _tabella(colonne, intestazioni, righe, didascalia) = {
  show figure: set block(breakable: true)
  figure(
    table(
      columns: colonne,
      fill: riempimentoTabella,
      table.header(..intestazioni.map(strong)),
      ..righe.flatten(),
    ),
    caption: didascalia,
  )
}

// --- Tabelle dei requisiti per tipo e priorità ----------------------------

#let _tabella-requisiti(elenco, didascalia) = _tabella(
  (auto, 1fr, 0.42fr, auto),
  ([Codice], [Descrizione], [Fonti], [UC]),
  elenco.map(r => (
    table.cell(breakable: false)[#metadata(r.codice)#_etichetta-req(r.codice)#bulhref(_etichetta-traccia(r.codice), r.codice)],
    table.cell(breakable: false, r.descrizione),
    table.cell(breakable: false, {
      set par(justify: false)
      r.fonti.join([, ])
    }),
    table.cell(breakable: false, _o-trattino(r.uc.map(link-uc), linebreak())),
  )),
  didascalia,
)

// I requisiti funzionali escono divisi per area, con un titolo per ogni area;
// gli altri tipi in un'unica tabella. `livello` è il livello dei titoli di area.
#let tabelle-requisiti(tipo, priorita, livello: 4) = {
  let elenco = requisiti.filter(r => r.tipo == tipo and r.priorita == priorita)
  let nome = nomi-tipo.at(tipo) + " " + nomi-priorita.at(priorita)
  if elenco.len() == 0 {
    [Al momento non sono stati individuati requisiti #nome.]
  } else if tipo == "F" {
    for (numero, titolo) in aree-funzionali {
      let area = elenco.filter(r => _area(r.codice) == numero)
      if area.len() == 0 { continue }
      let prefisso = "R" + tipo + priorita + numero
      heading(level: livello)[#prefisso #titolo]
      _tabella-requisiti(area, [#prefisso -- #titolo])
    }
  } else {
    _tabella-requisiti(elenco, [Requisiti #nome])
  }
}

// --- Scheda di un caso d'uso ----------------------------------------------

#let _campo(nome, valore) = if valore != none [
  *#nome:* #valore

]

#let _campo-attori(singolare, plurale, valore) = if valore != none {
  if type(valore) == array {
    if valore.len() > 0 {
      _campo(if valore.len() == 1 { singolare } else { plurale }, valore.join([, ]))
    }
  } else {
    _campo(singolare, valore)
  }
}

#let _campo-elenco(nome, voci, numerato: false) = if voci.len() > 0 [
  *#nome:*
  #if numerato { enum(..voci) } else { list(..voci) }

]

#let scheda-uc(
  id: none,
  titolo: none,
  attori-primari: none,
  attori-secondari: none,
  precondizioni: none,
  postcondizioni: none,
  trigger: none,
  scenario: (),
  alternativi: (),
  errori: (),
  inclusioni: (),
  estensioni: (),
  generalizzazioni: (),
  note: (),
  diagramma: none,
  attivita: none,
) = {
  // UC_01 è un titolo di livello 3, UC_01.1 di livello 4, e così via.
  [#heading(level: 2 + id.split(".").len())[UC\_#id: #titolo] #_etichetta-uc(id)]
  diagramma
  _campo-attori("Attore primario", "Attori primari", attori-primari)
  _campo-attori("Attore secondario", "Attori secondari", attori-secondari)
  _campo("Precondizioni", precondizioni)
  _campo("Trigger", trigger)
  _campo-elenco("Scenario principale", scenario, numerato: true)
  _campo("Postcondizioni", postcondizioni)
  for (nome, testo) in note { _campo(nome, testo) }
  _campo-elenco("Scenari alternativi", alternativi)
  _campo-elenco("Scenari di errore", errori)
  _campo-elenco("Inclusioni", inclusioni)
  _campo-elenco("Estensioni", estensioni)
  _campo-elenco("Generalizzazioni", generalizzazioni)
  // Il diagramma di attività segue gli scenari che rappresenta: didascalia,
  // etichetta e richiamo nel testo sono generati qui, uguali per tutti.
  if attivita != none {
    let etichetta = label("fig-attivita-uc-" + id)
    _campo("Diagramma di attività", [scenari e decisioni sono rappresentati in #ref(etichetta).])
    [#figure(attivita, caption: [Diagramma di attività di UC\_#id: #titolo]) #etichetta]
  }
}

// Stampa tutti i casi d'uso nell'ordine dei dati.
// `diagrammi`: dizionario id -> figura, da mostrare sotto il titolo di quel caso d'uso.
// `attivita`: dizionario id -> diagramma-attivita(..), senza `figure`: la figura,
//   con didascalia e richiamo nel testo, è creata da `scheda-uc` in fondo alla scheda.
#let lista-casi-uso(diagrammi: (:), attivita: (:)) = {
  let ids = casi-uso.map(c => c.id)
  for id in diagrammi.keys() {
    assert(id in ids, message: "diagramma assegnato a UC_" + id + ", che non esiste")
  }
  for id in attivita.keys() {
    assert(id in ids, message: "diagramma di attività assegnato a UC_" + id + ", che non esiste")
  }
  for caso in casi-uso {
    scheda-uc(
      ..caso,
      diagramma: diagrammi.at(caso.id, default: none),
      attivita: attivita.at(caso.id, default: none),
    )
  }
}

// --- Matrici di tracciamento ----------------------------------------------

#let matrice-uc-requisiti() = _tabella(
  (auto, 1fr, 1fr),
  ([Caso d'uso], [Titolo], [Requisiti associati]),
  casi-uso.map(c => (
    table.cell(breakable: false, link-uc(c.id)),
    table.cell(breakable: false, c.titolo),
    table.cell(breakable: false, {
      set par(justify: false)
      _o-trattino(requisiti-di-uc(c.id).map(link-req), [, ])
    }),
  )),
  [Tracciamento dai casi d'uso ai requisiti],
)

#let matrice-requisiti-uc() = _tabella(
  (1fr, 2fr),
  ([Requisito], [Casi d'uso associati]),
  requisiti.map(r => (
    [#metadata(r.codice)#_etichetta-traccia(r.codice)#link-req(r.codice)],
    _o-trattino(r.uc.map(link-uc), [, ]),
  )),
  [Tracciamento dai requisiti ai casi d'uso],
)

// --- Riepilogo ------------------------------------------------------------

#let riepilogo-requisiti() = {
  let conta(tipi, priorita) = str(
    requisiti.filter(r => r.tipo in tipi and r.priorita in priorita).len(),
  )
  let tutte = nomi-priorita.keys()
  let riga(nome, tipi) = (
    strong(nome),
    ..tutte.map(p => conta(tipi, (p,))),
    strong(conta(tipi, tutte)),
  )
  _tabella(
    (1.2fr, 1fr, 1fr, 1fr, 0.8fr),
    ([Tipologia], [Obbligatori], [Desiderabili], [Opzionali], [Totale]),
    (
      riga("Funzionali", ("F",)),
      riga("Qualità", ("Q",)),
      riga("Prestazionali", ("P",)),
      riga("Vincolo", ("V",)),
      riga("Totale", nomi-tipo.keys()),
    ),
    [Riepilogo dei requisiti],
  )
}

// ############################################################################
// 3. CONTROLLI
// ############################################################################

#let _controlli = {
  let ids = ()
  for caso in casi-uso {
    let id = caso.id
    assert(id.match(regex("^\d{2}(\.\d+)*$")) != none,
      message: "id di caso d'uso non valido: " + id + " (atteso: 01, 01.2, 01.2.1, ...)")
    assert(id not in ids, message: "caso d'uso duplicato: UC_" + id)
    let parti = id.split(".")
    if parti.len() > 1 {
      let padre = parti.slice(0, -1).join(".")
      assert(padre in ids,
        message: "UC_" + id + " deve comparire dopo il suo caso d'uso padre UC_" + padre)
    }
    ids.push(id)
  }

  let codici = ()
  for r in requisiti {
    let c = r.codice
    assert(r.tipo in nomi-tipo, message: c + ": tipo non valido: " + r.tipo)
    assert(r.priorita in nomi-priorita, message: c + ": priorità non valida: " + r.priorita)
    let prefisso = "R" + r.tipo + r.priorita
    let formato = if r.tipo == "F" { "\d+\.\d+$" } else { "\d+$" }
    assert(c.match(regex("^" + prefisso + formato)) != none,
      message: c + ": il codice non rispetta la nomenclatura per tipo " + r.tipo + " e priorità " + r.priorita)
    if r.tipo == "F" {
      assert(_area(c) in aree-funzionali, message: c + ": l'area funzionale " + _area(c) + " non esiste")
    }
    assert(c not in codici, message: "codice di requisito duplicato: " + c)
    for id in r.uc {
      assert(id in ids, message: c + " è collegato a UC_" + id + ", che non esiste")
    }
    codici.push(c)
  }
}
