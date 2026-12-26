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
#let linkVerbaleErgon2711 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Esterni/VE_2026-11-27.pdf"
#let linkVerbaleErgon1412 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Esterni/VE_2026-12-14.pdf"
#let linkVerbaleInterno1412 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Interni/VI_2026-12-14.pdf"
#let linkVerbaleErgon2312 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Esterni/VE_2026-12-23.pdf"
#let linkVerbaleInterno2312 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Interni/VI_2026-12-23.pdf"
#let linkNist = "https://pages.nist.gov/800-63-4/sp800-63b.html"
#let linkOwasp = "https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/04-Authentication_Testing/03-Testing_for_Weak_Lock_Out_Mechanism"
#let linkWcag = "https://www.w3.org/TR/WCAG22/"
#let linkOpenUp = "https://people.computing.clemson.edu/~johnmc/courses/Publish/openup/guidances/guidelines/uc_model_4C64E97D.html"
#let fonteCapitolato = link(linkCapitolato)[C7]
#let c7(sezione) = link(linkCapitolato)[C7 §#sezione]
#let ve0411(sezione) = link(linkVerbaleErgon04)[VE 2026-11-04, §#sezione]
#let ve1311(decisione) = link(linkVerbaleEsterno)[VE 2026-11-13, #decisione]
#let ve2711(punto) = link(linkVerbaleErgon2711)[VE 2026-11-27, #punto]
#let ve1412(decisione) = link(linkVerbaleErgon1412)[VE 2026-12-14, #decisione]
#let vi1412(decisione) = link(linkVerbaleInterno1412)[VI 2026-12-14, #decisione]
#let ve2312(decisione) = link(linkVerbaleErgon2312)[VE 2026-12-23, #decisione]
#let vi2312(decisione) = link(linkVerbaleInterno2312)[VI 2026-12-23, #decisione]
#let fonteNist = link(linkNist)[NIST SP 800-63B-4]
#let fonteOwasp = link(linkOwasp)[OWASP WSTG v4.2]
#let fonteWcag = link(linkWcag)[WCAG 2.2]
#let fonteOpenUp = link(linkOpenUp)[OpenUP, Guideline: Use-Case Model]
#let fonteEmailErgon = [Email della proponente]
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
  "8": [Profilo e preferenze dell'utente],
  "9": [Configurazione della piattaforma],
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
//
// ---------------------------------------------------------------------------

#let requisiti = (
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
    fonti: (c7("2.2"),),
    uc: (),
  ),
  (
    codice: "RFOB1.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il consolidamento dei dati in un Data Warehouse.],
    fonti: (c7("2.2"),),
    uc: (),
  ),
  (
    codice: "RFOB1.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve organizzare i dati secondo un modello dimensionale adatto alle interrogazioni analitiche.],
    fonti: (c7("2.2"), ve0411("3.1")),
    uc: (),
  ),
  (
    codice: "RFOB1.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di ripetere su richiesta l'acquisizione e la trasformazione dei dati.],
    fonti: (c7("1"),),
    uc: (),
  ),

  (
    codice: "RFOB2.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti di autenticarsi con username e password.],
    fonti: (fonteCapitolato,),
    uc: ("01", "01.1"),
  ),
  (
    codice: "RFOB2.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti autenticati di accedere alle proprie dashboard.],
    fonti: (fonteCapitolato,),
    uc: ("04", "21"),
  ),
  (
    codice: "RFOB2.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve associare le configurazioni delle dashboard al rispettivo utente.],
    fonti: (c7("2.1"),),
    uc: ("04", "05", "06"),
  ),
  (
    codice: "RFOB2.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il recupero della password tramite un collegamento inviato all'email dell'utente, valido 15 minuti e utilizzabile una sola volta.],
    fonti: (ve1412("D43"), ve2312("D59")),
    uc: ("03", "03.1", "03.3"),
  ),
  (
    codice: "RFOB2.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'utente autenticato di modificare la propria password, previa verifica di quella attuale e conferma di quella nuova.],
    fonti: (ve1412("D46"),),
    uc: ("02", "02.1", "02.2"),
  ),
  (
    codice: "RFOB2.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve accettare solo password di almeno 15 caratteri.],
    fonti: (fonteNist, ve2312("D60")),
    uc: ("02.3", "03.2", "08", "14"),
  ),
  (
    codice: "RFOB2.7", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'utente autenticato di effettuare il logout.],
    fonti: (vi2312("D84"),),
    uc: ("12",),
  ),
  (
    codice: "RFOB2.8", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve terminare la sessione dopo 25 minuti di inattività, oppure dopo la durata impostata dall'amministratore di gestione (RFDE9.1). La sessione di un utente che sta usando la piattaforma non deve essere interrotta.],
    fonti: (ve1412("D45"), ve2312("D61")),
    uc: ("13",),
  ),
  (
    codice: "RFOB2.9", tipo: "F", priorita: "OB",
    descrizione: [Dopo 5 tentativi di accesso falliti consecutivi su uno stesso account, il sistema deve bloccare l'accesso a quell'account per 15 minuti.],
    fonti: (fonteOwasp, ve2312("D62")),
    uc: ("01.3",),
  ),
  (
    codice: "RFOB2.10", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve impedire l'accesso agli account disabilitati, segnalandolo all'utente.],
    fonti: (ve1412("D50"),),
    uc: ("01.2",),
  ),
  (
    codice: "RFOB2.11", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di creare nuovi utenti. Username ed email sono obbligatori, lo username è univoco e l'email deve appartenere al dominio aziendale `{{DOMINIO_AZIENDALE}}`.],
    fonti: (ve0411("3.4"), ve2312("D63")),
    uc: ("08", "08.1", "08.2"),
  ),
  (
    codice: "RFOB2.12", tipo: "F", priorita: "OB",
    descrizione: [Alla creazione di un account il sistema deve generare una password conforme al requisito RFOB2.6.],
    fonti: (fonteNist, vi2312("D84")),
    uc: ("08",),
  ),
  (
    codice: "RFOB2.13", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di modificare i dati e il ruolo di un utente. Il ruolo è assegnato al singolo utente.],
    fonti: (ve0411("3.4"),),
    uc: ("09", "09.1", "09.2"),
  ),
  (
    codice: "RFOB2.14", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve mostrare all'amministratore di gestione l'elenco degli utenti.],
    fonti: (vi2312("D84"),),
    uc: ("43",),
  ),
  (
    codice: "RFOB2.15", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di reimpostare la password di un utente. La nuova password è generata dal sistema ed è conforme al requisito RFOB2.6.],
    fonti: (ve1412("D43"),),
    uc: ("14",),
  ),
  (
    codice: "RFOB2.16", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di disabilitare e riabilitare un account senza eliminarne i dati. La disabilitazione termina subito le sessioni attive dell'account.],
    fonti: (ve1412("D50"),),
    uc: ("15",),
  ),
  (
    codice: "RFOB2.17", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve garantire che esista sempre almeno un amministratore di gestione attivo.],
    fonti: (vi2312("D84"),),
    uc: ("09.3", "15.1", "47.1"),
  ),
  (
    codice: "RFOB2.18", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di gestire gruppi di utenti. Un utente può appartenere a più gruppi, un gruppo non può essere vuoto e il suo nome è univoco.],
    fonti: (ve1412("D52"),),
    uc: ("16", "16.1", "16.2"),
  ),
  (
    codice: "RFOB2.19", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di assegnare la visibilità di una dashboard a singoli utenti o a gruppi.],
    fonti: (ve0411("3.4"), ve1412("D51, D52")),
    uc: ("07",),
  ),
  (
    codice: "RFOB2.20", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve registrare sul server le operazioni svolte dagli utenti e permettere all'amministratore di gestione di consultarle.],
    fonti: (ve1412("D50"),),
    uc: ("44",),
  ),
  (
    codice: "RFOB2.21", tipo: "F", priorita: "OB",
    descrizione: [Al primo avvio, in assenza di account, il sistema deve guidare la creazione dell'amministratore di gestione iniziale, proponendo dati predefiniti che possono essere confermati o modificati e mostrando a schermo la password generata.],
    fonti: (vi2312("D85"),),
    uc: (),
  ),
  (
    codice: "RFOB2.22", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di comunicare le credenziali generate, per un nuovo utente o dopo una reimpostazione, inviandole all'email dell'utente o visualizzandole a schermo. La stampa delle credenziali non è prevista.],
    fonti: (ve2312("D64"),),
    uc: ("17", "17.1", "17.2"),
  ),
  (
    codice: "RFOB2.23", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve impedire di disabilitare, eliminare o retrocedere a utente base un amministratore che possiede dashboard, finché queste non sono state trasferite a un altro amministratore o eliminate.],
    fonti: (vi2312("D86"), ve2312("D65")),
    uc: ("09.4", "15.2", "47.2"),
  ),
  (
    codice: "RFOB2.24", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve rifiutare gli indirizzi email esterni al dominio aziendale. Durante il recupero della password, per gli indirizzi del dominio non deve rivelare se sono associati a un account.],
    fonti: (ve2312("D63"),),
    uc: ("03", "03.4", "08.3", "09.5"),
  ),


  (
    codice: "RFOB3.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di creare dashboard personalizzate.],
    fonti: (c7("2.1"), ve0411("3.4")),
    uc: ("05", "05.1"),
  ),
  (
    codice: "RFOB3.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'aggiunta di widget mediante un'interfaccia drag & drop.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1"),
  ),
  (
    codice: "RFOB3.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il posizionamento e il ridimensionamento dei widget su una griglia.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.3"),
  ),
  (
    codice: "RFOB3.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la modifica delle dashboard esistenti.],
    fonti: (c7("2.1"),),
    uc: ("06", "06.2", "06.4", "06.7"),
  ),
  (
    codice: "RFOB3.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il salvataggio delle configurazioni delle dashboard.],
    fonti: (c7("2.1"),),
    uc: ("05", "06"),
  ),
  (
    codice: "RFOB3.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il recupero delle dashboard precedentemente salvate.],
    fonti: (c7("2.1"),),
    uc: ("04", "21"),
  ),
  (
    codice: "RFOB3.7", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve mostrare all'utente l'elenco delle dashboard accessibili, con titolo e data dell'ultima modifica, ordinabile per data dell'ultima modifica o per titolo, in ordine crescente o decrescente.],
    fonti: (vi2312("D87"),),
    uc: ("04", "04.1"),
  ),
  (
    codice: "RFOB3.8", tipo: "F", priorita: "OB",
    descrizione: [Una dashboard deve appartenere all'amministratore che l'ha creata. Tutti gli amministratori possono visualizzarla, mentre gli utenti base la visualizzano solo dopo l'assegnazione dei permessi di visualizzazione.],
    fonti: (ve1412("D44"), ve2312("D65")),
    uc: ("05", "07"),
  ),
  (
    codice: "RFOB3.9", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la modifica di una dashboard solo al suo proprietario e all'amministratore di gestione.],
    fonti: (ve1412("D44, D51"),),
    uc: ("06",),
  ),
  (
    codice: "RFOB3.10", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'eliminazione definitiva di una dashboard al suo proprietario e, per tutte le dashboard, all'amministratore di gestione.],
    fonti: (ve2312("D65"),),
    uc: ("40",),
  ),
  (
    codice: "RFOB3.11", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di trasferire la proprietà di una dashboard a un altro amministratore.],
    fonti: (ve2312("D65"),),
    uc: ("41",),
  ),
  (
    codice: "RFOB3.12", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve chiedere conferma prima di uscire dall'editor di una dashboard con modifiche non salvate.],
    fonti: (vi2312("D84"),),
    uc: ("06",),
  ),
  (
    codice: "RFOB3.13", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di impostare i filtri predefiniti di una dashboard.],
    fonti: (ve2312("D66"),),
    uc: ("06.5",),
  ),
  (
    codice: "RFOB3.14", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve imporre a ogni widget una dimensione minima di 3 × 2 celle della griglia, al di sotto della quale non può essere ridotto, senza limitare il numero di widget di una dashboard.],
    fonti: (ve2312("D67"),),
    uc: ("06.3",),
  ),
  (
    codice: "RFOB3.15", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire a ogni utente di aggiornare su richiesta, tramite un pulsante, i dati di una dashboard rieseguendo le interrogazioni dei widget, senza aggiornamenti automatici.],
    fonti: (ve1412("D48"),),
    uc: ("22",),
  ),
  (
    codice: "RFOB3.16", tipo: "F", priorita: "OB",
    descrizione: [Al salvataggio di una dashboard il sistema deve rilevare se un altro utente l'ha salvata nel frattempo. In quel caso deve avvisare l'utente e permettergli di sovrascrivere la versione salvata con le proprie modifiche oppure di scartarle, ricaricando la versione aggiornata.],
    fonti: (vi2312("D88"),),
    uc: ("06.8",),
  ),

  (
    codice: "RFOB4.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come grafico a barre.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "24"),
  ),
  (
    codice: "RFOB4.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come grafico a linee.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "24"),
  ),
  (
    codice: "RFOB4.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come grafico a torta.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "24"),
  ),
  (
    codice: "RFOB4.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come scheda KPI.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "23"),
  ),
  (
    codice: "RFOB4.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come indicatore a quadrante (gauge).],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "24"),
  ),
  (
    codice: "RFOB4.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come tabella.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "25"),
  ),
  (
    codice: "RFOB4.7", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come tabella pivot.],
    fonti: (c7("2.1"),),
    uc: ("05", "06", "06.1", "26"),
  ),
  (
    codice: "RFOB4.8", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rappresentare i dati di un widget come mappa geografica a bolle con sfondo OpenStreetMap, con bolle posizionate per latitudine e longitudine e associate a un valore. Il livello di dettaglio dei dati varia con lo zoom. I dati privi di coordinate non vengono rappresentati sulla mappa.],
    fonti: (c7("2.1"), ve1412("D40"), ve2312("D79")),
    uc: ("05", "06", "06.1", "27"),
  ),
  (
    codice: "RFOB4.9", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di definire i dati di un widget, indicandone l'origine nel Data Warehouse, le misure, le dimensioni di raggruppamento e l'ordinamento. La definizione dei dati è indipendente dal tipo di visualizzazione scelto.],
    fonti: (fonteOpenUp, ve1412("D38")),
    uc: ("05", "06", "06.1", "06.1.1", "06.2"),
  ),
  (
    codice: "RFOB4.10", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve supportare come misure la somma, le operazioni aritmetiche di base, le misure derivate e il conteggio distinto.],
    fonti: (ve1412("D37"),),
    uc: ("06.1",),
  ),
  (
    codice: "RFOB4.11", tipo: "F", priorita: "OB",
    descrizione: [Ogni widget deve basarsi sui dati restituiti dalla propria interrogazione.],
    fonti: (ve1412("D38"),),
    uc: ("21",),
  ),
  (
    codice: "RFOB4.12", tipo: "F", priorita: "OB",
    descrizione: [Le tabelle e le tabelle pivot devono mostrare inizialmente le prime 50 righe e caricarne altre con lo scorrimento, senza ricaricare la pagina.],
    fonti: (ve1412("D38"), vi2312("D94")),
    uc: ("25", "26"),
  ),
  (
    codice: "RFOB4.13", tipo: "F", priorita: "OB",
    descrizione: [Le schede KPI devono poter mostrare la variazione rispetto a un valore di confronto presente nei dati: il valore dell'anno precedente oppure l'obiettivo (budget) del periodo.],
    fonti: (c7("2.3"), fonteEmailErgon, ve2312("D78")),
    uc: ("06.1", "23"),
  ),
  (
    codice: "RFOB4.14", tipo: "F", priorita: "OB",
    descrizione: [Un widget senza dati da mostrare deve presentare uno stato vuoto, distinto da un errore.],
    fonti: (vi2312("D84"),),
    uc: ("21",),
  ),
  (
    codice: "RFOB4.15", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire lo zoom e lo spostamento della mappa geografica.],
    fonti: (vi2312("D84"),),
    uc: ("27",),
  ),
  (
    codice: "RFOB4.16", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve rendere disponibili, per le schede KPI, almeno gli indicatori Fatturato netto, Margine medio ponderato, Quantità, Numero clienti (intestatari distinti) e Numero articoli (articoli distinti).],
    fonti: (fonteEmailErgon, ve2312("D78"), vi2312("D93")),
    uc: ("06.1", "23"),
  ),
  (
    codice: "RFOB4.17", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve calcolare la variazione percentuale di una scheda KPI come (AC − AP) / |AP| × 100, dove AC è il valore corrente e AP il valore di confronto, ad esempio quello dell'anno precedente, così che il segno resti corretto anche quando AP è negativo.],
    fonti: (fonteEmailErgon, ve2312("D78")),
    uc: ("23",),
  ),
  (
    codice: "RFOB4.18", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di cambiare il tipo di visualizzazione di un widget senza ridefinirne i dati, tra i tipi compatibili con i dati definiti.],
    fonti: (fonteOpenUp,),
    uc: ("06.2",),
  ),

  (
    codice: "RFOB5.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'applicazione di filtri trasversali all'intera dashboard. I widget senza relazione con il filtro non cambiano.],
    fonti: (c7("2.1"),),
    uc: ("29",),
  ),
  (
    codice: "RFOB5.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per periodo temporale, indicando la data di inizio, la data di fine o entrambe.],
    fonti: (c7("2.1"),),
    uc: ("29.1",),
  ),
  (
    codice: "RFOB5.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per area geografica.],
    fonti: (c7("2.1"),),
    uc: ("29.2",),
  ),
  (
    codice: "RFOB5.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per linea di prodotto.],
    fonti: (c7("2.1"),),
    uc: ("29.3",),
  ),
  (
    codice: "RFOB5.5", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire il filtraggio dei dati per agente.],
    fonti: (c7("2.1"),),
    uc: ("29.4",),
  ),
  (
    codice: "RFOB5.6", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire l'esplorazione dei dati a diversi livelli di dettaglio, lungo gerarchie predefinite, selezionando un elemento del widget. L'effetto è limitato al widget stesso.],
    fonti: (c7("2.1"), ve2312("D68")),
    uc: ("32",),
  ),
  (
    codice: "RFOB5.7", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve combinare in OR i valori selezionati in uno stesso filtro e in AND i filtri diversi, compresi un filtro globale e un filtro locale che agiscono sulla stessa dimensione: nessun filtro prevale su un altro.],
    fonti: (vi2312("D89"), ve2312("D82")),
    uc: ("29",),
  ),
  (
    codice: "RFOB5.8", tipo: "F", priorita: "OB",
    descrizione: [Alla riapertura di una dashboard il sistema deve riportare i filtri a quelli predefiniti, o lasciarli vuoti se non ce ne sono.],
    fonti: (ve2312("D66"),),
    uc: ("21",),
  ),
  (
    codice: "RFOB5.9", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve impedire la selezione di un intervallo temporale in cui la data di inizio è successiva alla data di fine. Un intervallo di questo tipo che arriva comunque al back end deve essere rifiutato senza applicare il filtro.],
    fonti: (vi2312("D92"),),
    uc: ("29.1",),
  ),
  (
    codice: "RFOB5.10", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di rimuovere un singolo filtro e di azzerare tutti i filtri.],
    fonti: (vi2312("D84"),),
    uc: ("30", "31"),
  ),
  (
    codice: "RFOB5.11", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la risalita di livello dopo un'esplorazione di dettaglio.],
    fonti: (vi2312("D84"),),
    uc: ("33",),
  ),

  (
    codice: "RFOB6.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire a tutti gli utenti autenticati di esportare l'intera dashboard in formato PDF, con un'impaginazione dedicata alla stampa che può occupare più pagine e non riproduce necessariamente la disposizione dei widget sullo schermo. Il PDF riporta i filtri attivi e la data e l'ora dell'esportazione.],
    fonti: (c7("2.1"), ve1412("D49"), ve2312("D81")),
    uc: ("34",),
  ),
  (
    codice: "RFOB6.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di esportare una tabella o una tabella pivot in formato Excel, con un foglio per tabella e una rappresentazione visiva dei dati, senza formule. Il file contiene tutte le righe che soddisfano i filtri attivi, comprese quelle non ancora caricate nella visualizzazione. Le tabelle pivot sono esportate con tutti i livelli espansi.],
    fonti: (c7("2.1"), ve1311("D18.4"), vi1412("D54"), ve2312("D80")),
    uc: ("35",),
  ),
  (
    codice: "RFOB6.3", tipo: "F", priorita: "OB",
    descrizione: [In caso di errore di esportazione il sistema deve segnalarlo all'utente senza alterare la dashboard.],
    fonti: (vi2312("D84"),),
    uc: ("34.1", "35.1", "45.1"),
  ),
  (
    codice: "RFOB6.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire di esportare un singolo widget in formato PDF, con i filtri attivi e la data e l'ora dell'esportazione.],
    fonti: (vi1412("D54"),),
    uc: ("45",),
  ),

  (
    codice: "RFOB7.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve mettere a disposizione un assistente AI integrato nell'interfaccia della web application.],
    fonti: (c7("3"),),
    uc: ("36", "39"),
  ),
  (
    codice: "RFOB7.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire agli utenti di formulare richieste relative ai dati utilizzando il linguaggio naturale.],
    fonti: (c7("3"), ve0411("3.4")),
    uc: ("36",),
  ),
  (
    codice: "RFOB7.3", tipo: "F", priorita: "OB",
    descrizione: [L'assistente AI deve interpretare le richieste dell'utente utilizzando il modello dei dati disponibile.],
    fonti: (c7("3"),),
    uc: ("36",),
  ),
  (
    codice: "RFOB7.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire la generazione automatica di visualizzazioni a partire dalle richieste in linguaggio naturale.],
    fonti: (c7("3"), ve0411("3.4")),
    uc: ("36", "42"),
  ),
  (
    codice: "RFOB7.5", tipo: "F", priorita: "OB",
    descrizione: [L'assistente AI deve poter rispondere anche in forma testuale, oltre che con grafici e tabelle.],
    fonti: (c7("3"),),
    uc: ("36",),
  ),
  (
    codice: "RFOB7.6", tipo: "F", priorita: "OB",
    descrizione: [Le risposte dell'assistente AI devono restare nel pannello della chat, senza essere salvate nella dashboard.],
    fonti: (vi2312("D84"),),
    uc: ("36",),
  ),
  (
    codice: "RFOB7.7", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve mantenere il contesto della conversazione con l'assistente AI durante la sessione, senza conservarlo al termine.],
    fonti: (ve1412("D41"),),
    uc: ("36",),
  ),
  (
    codice: "RFOB7.8", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve segnalare all'utente il raggiungimento del limite di utilizzo dell'assistente AI.],
    fonti: (ve0411("3.4"),),
    uc: ("36.1",),
  ),
  (
    codice: "RFOB7.9", tipo: "F", priorita: "OB",
    descrizione: [L'assistente AI deve spiegare i dati mostrati da un widget, su richiesta dell'utente dal pannello del widget o dalla chat.],
    fonti: (c7("3"), ve1412("D47")),
    uc: ("39",),
  ),
  (
    codice: "RFOB7.10", tipo: "F", priorita: "OB",
    descrizione: [L'assistente AI deve segnalare quando una domanda è fuori ambito o quando non ci sono dati per rispondere, così che l'utente possa riformularla.],
    fonti: (ve0411("3.3"), vi2312("D84")),
    uc: ("36.2", "36.3"),
  ),
  (
    codice: "RFOB7.11", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'utente di interrompere in qualsiasi momento l'elaborazione di una richiesta rivolta all'assistente AI.],
    fonti: (ve2312("D76"),),
    uc: ("36", "38", "39", "42"),
  ),

  (
    codice: "RFOB9.1", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di inserire, aggiornare ed eliminare le chiavi API dei fornitori dei modelli linguistici, senza mostrarle in chiaro dopo il salvataggio.],
    fonti: (ve0411("3.4"),),
    uc: ("10",),
  ),
  (
    codice: "RFOB9.2", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve verificare la validità di una chiave API con una chiamata al fornitore.],
    fonti: (vi2312("D84"),),
    uc: ("10", "10.1"),
  ),
  (
    codice: "RFOB9.3", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve prevedere un fornitore e un modello linguistico predefiniti, modificabili dall'amministratore di gestione.],
    fonti: (ve0411("3.4"), ve2711("D26"), ve1412("D42")),
    uc: ("10", "10.2"),
  ),
  (
    codice: "RFOB9.4", tipo: "F", priorita: "OB",
    descrizione: [Il sistema deve consentire all'amministratore di gestione di impostare i limiti di utilizzo dell'assistente AI: a livello aziendale, come numero massimo di richieste mensili o credito massimo consumato, e per singolo utente, come numero massimo di richieste mensili o credito massimo consumato nel mese.],
    fonti: (ve0411("3.4"), ve2312("D69"), vi2312("D94")),
    uc: ("10", "10.2"),
  ),

  (
    codice: "RFDE2.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'amministratore di gestione di eliminare un account. L'eliminazione anonimizza username, email e password e termina le sessioni attive dell'account, mentre il resto della storia dell'utente, come il registro delle operazioni, resta conservato.],
    fonti: (ve2312("D65"),),
    uc: ("47", "47.1", "47.2"),
  ),

  (
    codice: "RFDE3.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe mostrare la data dell'ultimo aggiornamento dei dati di una dashboard.],
    fonti: (vi2312("D90"),),
    uc: ("21", "22"),
  ),
  (
    codice: "RFDE3.2", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire di duplicare una dashboard, aprendone la copia nell'editor per il salvataggio.],
    fonti: (ve2312("D72"),),
    uc: ("46", "05.1"),
  ),

  (
    codice: "RFDE4.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe mostrare, tramite tooltip, il valore esatto degli elementi dei grafici e delle bolle della mappa.],
    fonti: (vi2312("D90"),),
    uc: ("24", "27"),
  ),
  (
    codice: "RFDE4.2", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire di ordinare le righe di una tabella per colonna.],
    fonti: (vi2312("D90"),),
    uc: ("25",),
  ),
  (
    codice: "RFDE4.3", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire di espandere e comprimere i livelli di una tabella pivot.],
    fonti: (vi2312("D90"),),
    uc: ("26",),
  ),
  (
    codice: "RFDE4.4", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe offrire opzioni di formattazione predefinite per le tabelle, ad esempio la colorazione alternata delle righe.],
    fonti: (ve1412("D39"),),
    uc: ("06.1",),
  ),
  (
    codice: "RFDE4.5", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire di nascondere e mostrare una serie o una fetta di un grafico dalla sua legenda.],
    fonti: (vi2312("D90"),),
    uc: ("24",),
  ),
  (
    codice: "RFDE5.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire di applicare filtri locali a un gruppo di widget della dashboard. I filtri locali agiscono solo sui widget del gruppo, in aggiunta ai filtri globali.],
    fonti: (ve2312("D82"),),
    uc: ("06.6", "29"),
  ),

  // --- RFDE7 Assistente AI, desiderabili -----------------------------------
  (
    codice: "RFDE7.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'assistente AI di individuare e proporre widget pertinenti alle richieste dell'utente.],
    fonti: (c7("3"), ve1412("D47")),
    uc: ("42",),
  ),
  (
    codice: "RFDE7.2", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'assistente AI di suggerire modifiche e integrazioni alla dashboard corrente.],
    fonti: (c7("3"), ve0411("3.4")),
    uc: ("42",),
  ),
  (
    codice: "RFDE7.3", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire l'individuazione automatica di anomalie nei dati visualizzati.],
    fonti: (c7("3"), ve1412("D47")),
    uc: ("38",),
  ),
  (
    codice: "RFDE7.4", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire l'individuazione di tendenze, stagionalità e scostamenti significativi.],
    fonti: (c7("3"),),
    uc: ("38",),
  ),
  (
    codice: "RFDE7.5", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe presentare, su richiesta dell'utente, gli insight individuati mediante brevi descrizioni testuali.],
    fonti: (c7("3"), ve0411("3.4")),
    uc: ("38",),
  ),
  (
    codice: "RFDE7.6", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe mostrare, in un riquadro espandibile, le tabelle consultate e i passaggi seguiti dall'assistente AI per elaborare una risposta.],
    fonti: (ve0411("3.3"),),
    uc: ("37",),
  ),
  (
    codice: "RFDE7.7", tipo: "F", priorita: "DE",
    descrizione: [L'assistente AI dovrebbe poter modificare la configurazione e i dati dei widget, ma non il loro aspetto grafico.],
    fonti: (ve1412("D39"),),
    uc: ("42",),
  ),
  (
    codice: "RFDE7.8", tipo: "F", priorita: "DE",
    descrizione: [L'assistente AI dovrebbe poter proporre la rimozione di widget dalla dashboard. La rimozione di un widget e l'eliminazione di una dashboard tramite l'assistente AI richiedono la conferma esplicita dell'amministratore.],
    fonti: (ve2312("D70, D83"),),
    uc: ("40", "42"),
  ),

  (
    codice: "RFDE8.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'utente di visualizzare il proprio profilo e di modificarne nome e cognome.],
    fonti: (ve2312("D71"),),
    uc: ("18", "19", "19.1"),
  ),
  (
    codice: "RFDE8.2", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire il passaggio tra tema chiaro e tema scuro, con il tema scuro come predefinito.],
    fonti: (c7("2.1"), ve2711("§3.6")),
    uc: ("20",),
  ),

  (
    codice: "RFDE9.1", tipo: "F", priorita: "DE",
    descrizione: [Il sistema dovrebbe consentire all'amministratore di gestione di modificare la durata di inattività dopo la quale scade la sessione, unica per tutti gli utenti.],
    fonti: (ve2312("D61"),),
    uc: ("10", "10.2"),
  ),

  (
    codice: "RFOP3.1", tipo: "F", priorita: "OP",
    descrizione: [Il sistema dovrebbe consentire di visualizzare un widget a schermo intero.],
    fonti: (vi2312("D90"),),
    uc: ("28",),
  ),

  (
    codice: "RFOP4.1", tipo: "F", priorita: "OP",
    descrizione: [Il sistema dovrebbe consentire lo zoom su un intervallo dell'asse nei grafici a barre e a linee.],
    fonti: (vi2312("D90"),),
    uc: ("24",),
  ),
  (
    codice: "RFOP4.2", tipo: "F", priorita: "OP",
    descrizione: [Le schede KPI dovrebbero consentire il confronto con periodi diversi dall'anno precedente, ad esempio il mese precedente o più anni.],
    fonti: (ve2312("D78"),),
    uc: ("23",),
  ),


  (
    codice: "RFOP6.1", tipo: "F", priorita: "OP",
    descrizione: [Il sistema dovrebbe consentire all'amministratore di gestione di abilitare e disabilitare l'esportazione per singoli utenti. La funzionalità disabilitata viene nascosta all'utente interessato.],
    fonti: (ve0411("3.4"), ve1412("D49")),
    uc: ("11",),
  ),
  (
    codice: "RFOP8.1", tipo: "F", priorita: "OP",
    descrizione: [Il sistema dovrebbe consentire all'utente di impostare una foto del profilo, in formato JPEG, PNG o WebP e di dimensioni non superiori a 3000 × 3000 pixel.],
    fonti: (ve2312("D71"),),
    uc: ("18", "19", "19.2"),
  ),

  // --- Qualità, obbligatori ------------------------------------------------
  (
    codice: "RQOB1", tipo: "Q", priorita: "OB",
    descrizione: [L’interfaccia web deve adattare la disposizione dei contenuti alle dimensioni dello schermo, mantenendo consultabili dashboard e tabelle su desktop e tablet.],
    fonti: (link(linkCapitolato)[C7 §2.1], link(linkVerbaleEsterno)[VE 2026-11-13, D18.3]),
    uc: (),
  ),
  (
    codice: "RQOB2", tipo: "Q", priorita: "OB",
    descrizione: [Le risposte generate dall’assistente AI devono essere coerenti con i dati e i metadati pertinenti alla richiesta dell’utente.],
    fonti: (link(linkCapitolato)[C7 §3], link(linkVerbaleErgon04)[VE 2026-11-04, §3.3]),
    uc: (),
  ),
  (
    codice: "RQOB3", tipo: "Q", priorita: "OB",
    descrizione: [Il sistema deve impedire a un utente autenticato di consultare o modificare una dashboard per la quale non dispone dei permessi, anche in caso di richiesta diretta tramite API. La revoca di un permesso ha effetto dalla richiesta successiva dell'utente.],
    fonti: (link(linkCapitolato)[C7 §2.1], link(linkVerbaleErgon04)[VE 2026-11-04, §3.4], [Analisi interna del gruppo]),
    uc: ("04", "06", "07", "21"),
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
    fonti: (link(linkVerbaleErgon04)[VE 2026-11-04, §3.3],),
    uc: (),
  ),
  (
    codice: "RQOB7", tipo: "Q", priorita: "OB",
    descrizione: [Le attività di progetto devono essere svolte secondo le procedure definite nelle Norme di Progetto del gruppo ByteClub.],
    fonti: ([Norme di Progetto, decisione interna del gruppo],),
    uc: (),
  ),
  (
    codice: "RQOB8", tipo: "Q", priorita: "OB",
    descrizione: [In caso di errore tecnico, ad esempio un salvataggio fallito o una base di dati irraggiungibile, il sistema deve informare l'utente che l'operazione non è stata registrata, senza perdere i dati inseriti.],
    fonti: (vi2312("D84"),),
    uc: ("16.3",),
  ),
  (
    codice: "RQOB9", tipo: "Q", priorita: "OB",
    descrizione: [L'errore di un widget non deve impedire la consultazione degli altri widget della dashboard.],
    fonti: (vi2312("D84"),),
    uc: ("21.1",),
  ),
  (
    codice: "RQOB10", tipo: "Q", priorita: "OB",
    descrizione: [Il sistema deve memorizzare le password come hash, usare HTTPS per le comunicazioni e gestire le sessioni tramite token.],
    fonti: (fonteNist, vi2312("D84")),
    uc: (),
  ),
  (
    codice: "RQOB11", tipo: "Q", priorita: "OB",
    descrizione: [L'interfaccia e l'assistente AI devono essere in lingua italiana.],
    fonti: (ve2312("D74"),),
    uc: (),
  ),
  (
    codice: "RQOB12", tipo: "Q", priorita: "OB",
    descrizione: [Se il fornitore del modello linguistico è irraggiungibile, la chiave API non è valida o l'interrogazione generata non è valida, il sistema deve informare l'utente senza bloccare il resto della piattaforma.],
    fonti: (vi2312("D84"),),
    uc: ("36", "36.4", "36.5", "36.6", "37", "38", "39", "42"),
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
    descrizione: [Per la selezione esportata, le intestazioni, i valori e le aggregazioni presenti nel file devono corrispondere a quelli della visualizzazione di origine al momento dell’esportazione, senza omissioni. Fa eccezione l'espansione dei livelli delle tabelle pivot esportate in Excel, prevista da RFOB6.2.],
    fonti: (fonteIssue104, link(linkVerbaleEsterno)[VE 2026-11-13, D18.4]),
    uc: ("34", "35", "45"),
  ),
  (
    codice: "RQDE3", tipo: "Q", priorita: "DE",
    descrizione: [Al passaggio tra tema chiaro e tema scuro, tutti i widget devono adottare il tema selezionato senza richiedere il ricaricamento della pagina. Testi, etichette e valori devono rimanere leggibili in entrambi i temi.],
    fonti: (fonteIssue104, link(linkCapitolato)[C7 §2.1]),
    uc: ("20",),
  ),
  (
    codice: "RQDE4", tipo: "Q", priorita: "DE",
    descrizione: [Su dispositivi mobili tutti i widget dovrebbero restare consultabili, in sola lettura.],
    fonti: (c7("2.1"), ve1311("D18.3")),
    uc: ("21",),
  ),
  (
    codice: "RQDE5", tipo: "Q", priorita: "DE",
    descrizione: [L'interfaccia dovrebbe garantire un contrasto adeguato e la possibilità di utilizzo da tastiera, secondo le linee guida WCAG 2.2 di livello AA.],
    fonti: (fonteWcag, vi2312("D91")),
    uc: (),
  ),

  // --- Qualità, opzionali -------------------------------------------------
  (
    codice: "RQOP1", tipo: "Q", priorita: "OP",
    descrizione: [L'interfaccia e l'assistente AI dovrebbero essere disponibili anche in lingua inglese.],
    fonti: (ve2312("D74"),),
    uc: (),
  ),

  // --- Prestazionali, obbligatori ------------------------------------------
  (
    codice: "RPOB1", tipo: "P", priorita: "OB",
    descrizione: [L'apertura di una dashboard deve completarsi in al massimo 30 secondi quando la tabella più grande interrogata contiene 10.000.000 di righe.],
    fonti: (link(linkCapitolato)[C7 §2.1],),
    uc: ("21",),
  ),
  (
    codice: "RPOB2", tipo: "P", priorita: "OB",
    descrizione: [L'assistente AI deve rispondere di norma entro 20 secondi. Il valore è un obiettivo e non un tempo massimo: se viene superato la richiesta non viene interrotta dal sistema e l'utente può interromperla (RFOB7.11).],
    fonti: (ve2312("D75, D76"),),
    uc: ("36",),
  ),

  // --- Prestazionali, desiderabili -----------------------------------------
  (
    codice: "RPDE1", tipo: "P", priorita: "DE",
    descrizione: [Per dataset fino a 100.000 righe, il tempo trascorso tra la richiesta di elaborazione di una tabella pivot e la disponibilità del risultato deve essere inferiore a 2 secondi. Il volume di riferimento del risultato di una singola pivot è di 10.000 righe aggregate. Per dataset più grandi, il tempo accettabile è da concordare con la proponente.],
    fonti: (fonteIssue104, ve1412("D38")),
    uc: ("26",),
  ),
  (
    codice: "RPDE2", tipo: "P", priorita: "DE",
    descrizione: [Il sistema dovrebbe supportare almeno 100 utenti contemporanei, rispettando la soglia prevista per il carico di prova. L'operazione di riferimento e la soglia di latenza sono da concordare con la proponente.],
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
    descrizione: [L’assistente AI deve operare esclusivamente sui dati e sui metadati messi a disposizione dalla piattaforma, accedendo alla base di dati con un account in sola lettura limitato alle tabelle necessarie.],
    fonti: (c7("3"), ve0411("3.3")),
    uc: (),
  ),
  (
    codice: "RVOB3", tipo: "V", priorita: "OB",
    descrizione: [Le interrogazioni rivolte al livello dati non devono essere esposte direttamente al frontend.],
    fonti: (link(linkCapitolato)[C7 §3],),
    uc: (),
  ),
  (
    codice: "RVOB4", tipo: "V", priorita: "OB",
    descrizione: [Le interrogazioni generate dall'assistente AI devono essere in sola lettura, senza limite sul numero di righe e senza un tempo massimo prefissato: l'utente può interromperle (RFOB7.11).],
    fonti: (ve0411("3.3"), ve2312("D76")),
    uc: ("36",),
  ),
  (
    codice: "RVOB5", tipo: "V", priorita: "OB",
    descrizione: [L'assistente AI deve accedere solo ai dati delle dashboard accessibili all'utente che lo interroga.],
    fonti: (ve0411("3.3"), vi2312("D84")),
    uc: ("36",),
  ),
  (
    codice: "RVOB6", tipo: "V", priorita: "OB",
    descrizione: [I widget devono interrogare esclusivamente il Data Warehouse.],
    fonti: (c7("2.2"),),
    uc: ("21",),
  ),
  (
    codice: "RVOB7", tipo: "V", priorita: "OB",
    descrizione: [La piattaforma deve funzionare sull'ultima versione stabile di Chrome, Edge e Firefox.],
    fonti: (ve2312("D77"),),
    uc: (),
  ),

  (
    codice: "RVDE1", tipo: "V", priorita: "DE",
    descrizione: [L'architettura dovrebbe essere predisposta per supportare più motori di base di dati.],
    fonti: (c7("4"), ve0411("3.1")),
    uc: (),
  ),
)

// ---------------------------------------------------------------------------
// Casi d'uso
//
// Le chiavi ammesse sono i parametri di `scheda-uc` (sezione 2): un campo non
// rilevante si omette, una chiave scritta male fa fallire la compilazione.
// L'id è gerarchico: "01" è UC_01, "01.2" è UC_01.2, figlio di UC_01.
// Un caso d'uso di errore indica in `errore-di` i casi d'uso in cui si verifica:
// nei diagrammi è associato all'attore, senza «extend».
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
      [*Account disabilitato.* Il sistema segnala che l'account è disabilitato e non consente l'accesso (si veda @uc-01.2). L'utente rimane non autenticato.],
      [*Troppi tentativi falliti.* Dopo 5 tentativi falliti consecutivi il sistema blocca temporaneamente l'accesso all'account (si veda @uc-01.3). L'utente rimane non autenticato.],
    ),
  ),
  (
    id: "01.1",
    titolo: [Visualizzazione dell'errore di autenticazione],
    errore-di: ("01",),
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
    id: "01.2",
    titolo: [Visualizzazione dell'errore di account disabilitato],
    errore-di: ("01",),
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente ha inviato una richiesta di accesso con credenziali valide. Il suo account è stato disabilitato.],
    trigger: [Il sistema rileva che l'account è disabilitato.],
    scenario: (
      [Il sistema mostra un messaggio che informa l'utente che il suo account è disabilitato.],
      [L'utente visualizza il messaggio nella schermata di accesso.],
    ),
    postcondizioni: [L'utente rimane non autenticato e non può accedere finché l'account non viene riabilitato (si veda @uc-15).],
  ),
  (
    id: "01.3",
    titolo: [Visualizzazione del blocco temporaneo dell'accesso],
    errore-di: ("01",),
    attori-primari: [Utente non autenticato],
    precondizioni: [Sono stati effettuati 5 tentativi di accesso falliti consecutivi sullo stesso account.],
    trigger: [Il sistema rileva il raggiungimento del numero massimo di tentativi falliti.],
    scenario: (
      [Il sistema blocca l'accesso all'account per 15 minuti.],
      [Il sistema informa l'utente del blocco e indica quando potrà riprovare.],
    ),
    postcondizioni: [L'utente rimane non autenticato. Trascorsi 15 minuti può effettuare un nuovo tentativo di accesso.],
  ),
  (
    id: "02",
    titolo: [Modifica volontaria della password],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva.],
    trigger: [L'utente richiede di modificare la propria password, ad esempio per sostituire quella generata dal sistema.],
    scenario: (
      [L'utente accede alla funzione di modifica della password.],
      [L'utente inserisce la password attuale e la nuova password, ripetendo quest'ultima per conferma.],
      [L'utente invia la richiesta.],
      [Il sistema aggiorna la password e comunica l'esito all'utente.],
    ),
    postcondizioni: [Per gli accessi successivi è valida la nuova password. La password precedente non consente più l'accesso.],
    errori: (
      [*Password attuale errata.* La password non viene modificata (si veda @uc-02.1).],
      [*Conferma non coincidente.* La password non viene modificata (si veda @uc-02.2).],
      [*Password non conforme ai criteri.* La password non viene modificata (si veda @uc-02.3).],
    ),
  ),
  (
    id: "02.1",
    titolo: [Visualizzazione dell'errore di password attuale errata],
    errore-di: ("02",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha inviato una richiesta di modifica della password.],
    trigger: [Il sistema rileva che la password attuale inserita non è corretta.],
    scenario: (
      [Il sistema segnala che la password attuale non è corretta.],
      [L'utente visualizza il messaggio e può reinserire i dati.],
    ),
    postcondizioni: [La password non viene modificata.],
  ),
  (
    id: "02.2",
    titolo: [Visualizzazione dell'errore di conferma non coincidente nella modifica],
    errore-di: ("02",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha inviato una richiesta di modifica della password.],
    trigger: [Il sistema rileva che la nuova password e la sua conferma sono diverse.],
    scenario: (
      [Il sistema segnala che la nuova password e la sua conferma non coincidono.],
      [L'utente visualizza il messaggio e può reinserire i dati.],
    ),
    postcondizioni: [La password non viene modificata.],
  ),
  (
    id: "02.3",
    titolo: [Visualizzazione dell'errore di password non conforme nella modifica],
    errore-di: ("02",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha inviato una richiesta di modifica della password.],
    trigger: [Il sistema rileva che la nuova password non rispetta i criteri previsti.],
    scenario: (
      [Il sistema segnala che la nuova password non è conforme e mostra i criteri da rispettare.],
      [L'utente visualizza il messaggio e può inserire una nuova password.],
    ),
    postcondizioni: [La password non viene modificata.],
  ),
  (
    id: "03",
    titolo: [Reimpostazione della password dimenticata],
    attori-primari: [Utente non autenticato],
    attori-secondari: [Servizio email],
    precondizioni: [L'utente dispone di un account, a cui è associato un indirizzo email, e non ricorda la password necessaria per accedere.],
    trigger: [L'utente necessita di recuperare l'accesso al proprio account a causa della password dimenticata.],
    scenario: (
      [L'utente richiede il recupero della password e inserisce il proprio indirizzo email.],
      [Il sistema comunica che, se l'indirizzo è registrato, verrà inviata un'email con le istruzioni.],
      [Il sistema invia all'utente, tramite il servizio email, un collegamento per reimpostare la password, valido 15 minuti e utilizzabile una sola volta.],
      [L'utente apre il collegamento e inserisce una nuova password.],
      [L'utente reinserisce la nuova password per conferma.],
      [Il sistema registra la nuova password in sostituzione di quella dimenticata.],
    ),
    postcondizioni: [L'utente può autenticarsi con la nuova password. Il collegamento non è più utilizzabile.],
    errori: (
      [*Indirizzo non associato ad alcun account.* Se l'indirizzo appartiene al dominio aziendale, il sistema mostra lo stesso messaggio del caso riuscito, per non rivelare quali indirizzi hanno un account. Non viene inviata alcuna email.],
      [*Collegamento non valido.* La password non viene modificata (si veda @uc-03.1).],
      [*Password non conforme ai criteri.* La password non viene modificata (si veda @uc-03.2).],
      [*Conferma non coincidente.* La password non viene modificata (si veda @uc-03.3).],
      [*Indirizzo esterno al dominio aziendale.* La richiesta non viene accettata (si veda @uc-03.4).],
    ),
  ),
  (
    id: "03.1",
    titolo: [Visualizzazione dell'errore di collegamento non valido],
    errore-di: ("03",),
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente ha aperto un collegamento per la reimpostazione della password.],
    trigger: [Il sistema rileva che il collegamento è scaduto o è già stato utilizzato.],
    scenario: (
      [Il sistema segnala che il collegamento non è più valido.],
      [Il sistema consente all'utente di effettuare una nuova richiesta di recupero.],
    ),
    postcondizioni: [La password non viene modificata.],
  ),
  (
    id: "03.2",
    titolo: [Visualizzazione dell'errore di password non conforme nella reimpostazione],
    errore-di: ("03",),
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente ha aperto un collegamento valido e ha inserito una nuova password.],
    trigger: [Il sistema rileva che la nuova password non rispetta i criteri previsti.],
    scenario: (
      [Il sistema segnala che la nuova password non è conforme e mostra i criteri da rispettare.],
      [L'utente visualizza il messaggio e può inserire una nuova password.],
    ),
    postcondizioni: [La password non viene modificata. Il collegamento resta utilizzabile fino alla sua scadenza.],
  ),
  (
    id: "03.3",
    titolo: [Visualizzazione dell'errore di conferma non coincidente nella reimpostazione],
    errore-di: ("03",),
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente ha aperto un collegamento valido e ha inserito la nuova password e la sua conferma.],
    trigger: [Il sistema rileva che la nuova password e la sua conferma sono diverse.],
    scenario: (
      [Il sistema segnala che la nuova password e la sua conferma non coincidono.],
      [L'utente visualizza il messaggio e può reinserirle.],
    ),
    postcondizioni: [La password non viene modificata. Il collegamento resta utilizzabile fino alla sua scadenza.],
  ),
  (
    id: "03.4",
    titolo: [Visualizzazione dell'errore di email esterna al dominio aziendale],
    errore-di: ("03",),
    attori-primari: [Utente non autenticato],
    precondizioni: [L'utente ha inserito un indirizzo email per il recupero della password.],
    trigger: [Il sistema rileva che l'indirizzo non appartiene al dominio `{{DOMINIO_AZIENDALE}}`.],
    scenario: (
      [Il sistema segnala che l'indirizzo non fa parte del dominio dell'azienda.],
      [L'utente visualizza il messaggio e può inserire un altro indirizzo.],
    ),
    postcondizioni: [Non viene inviata alcuna email e la password non viene modificata.],
  ),
  (
    id: "04",
    titolo: [Visualizzazione dell'elenco delle dashboard],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha effettuato l'accesso al sistema.],
    trigger: [L'utente richiede di visualizzare le dashboard disponibili.],
    scenario: (
      [L'utente accede alla sezione dedicata alle dashboard.],
      [Il sistema recupera le dashboard che l'utente può visualizzare perché ne è il proprietario, perché gli sono state assegnate direttamente o tramite un gruppo di cui fa parte, oppure perché è un amministratore: gli amministratori possono visualizzare tutte le dashboard.],
      [Il sistema mostra l'elenco delle dashboard accessibili, ciascuna con titolo e data dell'ultima modifica.],
    ),
    postcondizioni: [L'utente visualizza l'elenco delle dashboard accessibili. Può ordinarlo (@uc-04.1) e selezionare una dashboard da consultare (@uc-21).],
    alternativi: (
      [*Nessuna dashboard accessibile.* Il sistema mostra un messaggio informativo al posto dell'elenco.],
    ),
  ),
  (
    id: "04.1",
    titolo: [Ordinamento dell'elenco delle dashboard],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta visualizzando l'elenco delle dashboard.],
    trigger: [L'utente richiede di ordinare l'elenco.],
    scenario: (
      [L'utente sceglie se ordinare per data dell'ultima modifica o per titolo, in ordine crescente o decrescente.],
      [Il sistema mostra l'elenco nell'ordine scelto.],
    ),
    postcondizioni: [L'elenco delle dashboard è ordinato secondo il criterio scelto.],
  ),
  (
    id: "05",
    titolo: [Creazione di una dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per creare dashboard.],
    trigger: [L'amministratore richiede la creazione di una nuova dashboard.],
    scenario: (
      [L'amministratore avvia la creazione di una nuova dashboard e ne indica il titolo.],
      [Il sistema apre l'editor della dashboard.],
      [L'amministratore compone la dashboard con le funzioni dell'editor, descritte nei sottocasi di @uc-06.],
      [L'amministratore conferma il salvataggio.],
      [Il sistema registra la dashboard e la relativa configurazione nella persistenza.],
    ),
    postcondizioni: [La nuova dashboard è stata salvata e appartiene all'amministratore che l'ha creata. È visibile a tutti gli amministratori; gli utenti base la visualizzano solo dopo l'assegnazione dei permessi di visualizzazione (si veda @uc-07).],
    errori: (
      [*Dati non validi.* La dashboard non viene creata finché i dati non sono corretti (si veda @uc-05.1).],
    ),
  ),
  (
    id: "05.1",
    titolo: [Visualizzazione dell'errore di dati della nuova dashboard non validi],
    errore-di: ("05", "46"),
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta creando o duplicando una dashboard.],
    trigger: [Il sistema rileva che i dati inseriti non sono validi, ad esempio perché manca il titolo.],
    scenario: (
      [Il sistema segnala i dati non validi.],
      [L'amministratore visualizza il messaggio e può correggerli.],
    ),
    postcondizioni: [La dashboard non viene registrata.],
  ),
  (
    id: "06",
    titolo: [Modifica di una dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è il proprietario della dashboard selezionata, oppure è l'amministratore di gestione. La dashboard esiste nella persistenza.],
    trigger: [L'amministratore richiede la modifica di una dashboard esistente.],
    scenario: (
      [L'amministratore seleziona la dashboard da modificare.],
      [Il sistema recupera la configurazione salvata e apre l'editor.],
      [L'amministratore modifica il titolo della dashboard, i widget (@uc-06.1, @uc-06.2, @uc-06.3, @uc-06.4), i filtri predefiniti (@uc-06.5) o i gruppi di widget (@uc-06.6).],
      [L'amministratore conferma le modifiche.],
      [Il sistema aggiorna la configurazione della dashboard nella persistenza.],
    ),
    postcondizioni: [La dashboard contiene la nuova configurazione, che risulta disponibile per le successive consultazioni.],
    alternativi: (
      [*Uscita con modifiche non salvate.* Il sistema chiede di confermare l'uscita o di annullarla. Se l'amministratore annulla, resta nell'editor e può salvare; se conferma, le modifiche vanno perse e la dashboard resta com'era. Non è previsto il salvataggio automatico.],
    ),
    errori: (
      [*Dati non validi.* Le modifiche non vengono registrate (si veda @uc-06.7).],
      [*Conflitto di modifica concorrente.* Le modifiche vengono registrate solo se l'amministratore sceglie di sovrascrivere la versione salvata dall'altro utente (si veda @uc-06.8).],
    ),
  ),
  (
    id: "06.1",
    titolo: [Aggiunta e configurazione di un widget],
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta modificando una dashboard nell'editor.],
    trigger: [L'amministratore richiede di aggiungere un widget.],
    scenario: (
      [L'amministratore sceglie il tipo di widget e lo trascina nella dashboard.],
      [L'amministratore sceglie i dati di origine tra quelli del Data Warehouse.],
      [L'amministratore definisce la misura e la sua aggregazione, le dimensioni e l'ordinamento.],
      [L'amministratore definisce il titolo e le opzioni previste per il tipo di widget, come la formattazione delle tabelle, le soglie dell'indicatore a quadrante o il confronto delle schede KPI con l'anno precedente o con l'obiettivo del periodo.],
      [Il sistema mostra il widget configurato nella dashboard.],
    ),
    postcondizioni: [Il widget fa parte della dashboard in modifica. Diventa definitivo con il salvataggio della dashboard.],
    errori: (
      [*Configurazione incompleta.* Il widget non può mostrare i dati finché la configurazione non viene completata (si veda @uc-06.1.1).],
    ),
  ),
  (
    id: "06.1.1",
    titolo: [Visualizzazione dell'errore di configurazione incompleta],
    errore-di: ("06.1", "06.2"),
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta configurando un widget.],
    trigger: [Il sistema rileva che mancano dati necessari alla configurazione del widget.],
    scenario: (
      [Il sistema indica gli elementi mancanti della configurazione.],
      [L'amministratore visualizza il messaggio e può completare la configurazione.],
    ),
    postcondizioni: [La configurazione del widget non viene applicata.],
  ),
  (
    id: "06.2",
    titolo: [Modifica della configurazione di un widget],
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta modificando una dashboard che contiene almeno un widget.],
    trigger: [L'amministratore seleziona un widget da modificare.],
    scenario: (
      [Il sistema mostra la configurazione attuale del widget.],
      [L'amministratore modifica uno o più elementi: i dati (origine, misure, dimensioni, ordinamento), il tipo di visualizzazione o le opzioni.],
      [Se cambia il tipo di visualizzazione, il sistema propone i tipi compatibili con i dati definiti e conserva la definizione dei dati già impostata.],
      [Il sistema mostra il widget aggiornato.],
    ),
    postcondizioni: [Il widget usa la nuova configurazione. La modifica diventa definitiva con il salvataggio della dashboard.],
    errori: (
      [*Configurazione incompleta.* La modifica non viene applicata (si veda @uc-06.1.1).],
    ),
  ),
  (
    id: "06.3",
    titolo: [Spostamento e ridimensionamento di un widget],
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta modificando una dashboard che contiene almeno un widget.],
    trigger: [L'amministratore trascina un widget o uno dei suoi bordi.],
    scenario: (
      [L'amministratore sposta il widget sulla griglia o ne cambia le dimensioni.],
      [Il sistema applica la nuova disposizione, senza scendere sotto la dimensione minima di 3 × 2 celle della griglia.],
    ),
    postcondizioni: [Il widget ha la nuova posizione o le nuove dimensioni. La modifica diventa definitiva con il salvataggio della dashboard.],
  ),
  (
    id: "06.4",
    titolo: [Rimozione di un widget],
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta modificando una dashboard che contiene almeno un widget.],
    trigger: [L'amministratore richiede di rimuovere un widget.],
    scenario: (
      [L'amministratore seleziona il widget e ne richiede la rimozione.],
      [Il sistema toglie il widget dalla dashboard.],
    ),
    postcondizioni: [Il widget non fa più parte della dashboard in modifica. La rimozione diventa definitiva con il salvataggio della dashboard.],
  ),
  (
    id: "06.5",
    titolo: [Impostazione dei filtri predefiniti],
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta modificando una dashboard nell'editor.],
    trigger: [L'amministratore richiede di impostare i filtri predefiniti.],
    scenario: (
      [L'amministratore sceglie i filtri e i valori da applicare all'apertura della dashboard.],
      [Il sistema associa i filtri scelti alla dashboard in modifica.],
    ),
    postcondizioni: [Dopo il salvataggio, la dashboard viene aperta con i filtri predefiniti impostati.],
  ),
  (
    id: "06.6",
    titolo: [Raggruppamento di widget con filtri locali],
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore sta modificando una dashboard che contiene almeno un widget.],
    trigger: [L'amministratore richiede di raggruppare alcuni widget.],
    scenario: (
      [L'amministratore seleziona i widget da raggruppare e li inserisce in un gruppo.],
      [L'amministratore sceglie, se servono, i filtri locali del gruppo e i loro valori.],
      [Il sistema mostra il gruppo nella dashboard e applica i filtri locali solo ai widget che contiene, in aggiunta ai filtri globali.],
    ),
    postcondizioni: [I widget fanno parte del gruppo e i suoi filtri locali agiscono solo su di essi. La modifica diventa definitiva con il salvataggio della dashboard.],
    alternativi: (
      [*Separazione di un gruppo.* L'amministratore toglie un widget dal gruppo o scioglie il gruppo: i widget restano nella dashboard e non sono più soggetti ai filtri locali.],
    ),
  ),
  (
    id: "06.7",
    titolo: [Visualizzazione dell'errore di dati della dashboard modificata non validi],
    errore-di: ("06",),
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore ha richiesto il salvataggio di una dashboard modificata.],
    trigger: [Il sistema rileva che i dati inseriti non sono validi, ad esempio perché manca il titolo.],
    scenario: (
      [Il sistema segnala i dati non validi.],
      [L'amministratore visualizza il messaggio e può correggerli.],
    ),
    postcondizioni: [Le modifiche non vengono registrate e restano disponibili nell'editor.],
  ),
  (
    id: "06.8",
    titolo: [Gestione di un conflitto di modifica concorrente],
    errore-di: ("06",),
    attori-primari: [Amministratore],
    precondizioni: [L'amministratore ha richiesto il salvataggio di una dashboard modificata.],
    trigger: [Il sistema rileva che un altro utente ha salvato la stessa dashboard dopo l'inizio della modifica.],
    scenario: (
      [Il sistema non salva le modifiche e informa l'amministratore che la dashboard è stata salvata da un altro utente.],
      [Il sistema propone di sovrascrivere la versione salvata con le proprie modifiche oppure di scartarle e ricaricare la versione aggiornata.],
      [L'amministratore sceglie una delle due possibilità.],
      [Il sistema esegue la scelta.],
    ),
    postcondizioni: [Se l'amministratore sovrascrive, la dashboard contiene le sue modifiche e quelle salvate dall'altro utente vanno perse. Se scarta, la dashboard conserva le modifiche dell'altro utente, che l'editor mostra al posto delle sue.],
  ),
  (
    id: "07",
    titolo: [Gestione dei permessi di visualizzazione delle dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è il proprietario della dashboard selezionata, oppure è l'amministratore di gestione. Esiste almeno un altro utente registrato.],
    trigger: [L'amministratore richiede di modificare i permessi di visualizzazione di una dashboard.],
    scenario: (
      [L'amministratore seleziona la dashboard di cui desidera gestire i permessi.],
      [Il sistema mostra l'elenco degli utenti e dei gruppi di utenti, con i permessi attuali sulla dashboard.],
      [L'amministratore seleziona gli utenti o i gruppi di utenti a cui concedere o revocare il permesso di visualizzazione.],
      [L'amministratore conferma le modifiche.],
      [Il sistema aggiorna nella persistenza le associazioni tra la dashboard e gli utenti o i gruppi selezionati.],
    ),
    postcondizioni: [I permessi di visualizzazione della dashboard risultano aggiornati e vengono applicati alle successive richieste di accesso. Una dashboard assegnata a un gruppo è visibile a tutti i suoi membri.],
  ),
  (
    id: "08",
    titolo: [Creazione di un nuovo utente],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per creare nuovi utenti.],
    trigger: [L'amministratore di gestione richiede la registrazione di un nuovo utente.],
    scenario: (
      [L'amministratore di gestione accede alla sezione di gestione degli utenti.],
      [Inserisce username, email aziendale, nome e cognome del nuovo utente.],
      [Seleziona il ruolo e gli eventuali gruppi da assegnare al nuovo utente.],
      [Conferma la creazione dell'account.],
      [Il sistema genera una password conforme ai criteri previsti.],
      [Il sistema registra l'account nella persistenza e ne conferma l'avvenuta creazione.],
    ),
    postcondizioni: [Il nuovo utente è registrato nella piattaforma e dispone del ruolo assegnato. L'amministratore di gestione può comunicargli le credenziali (si veda @uc-17). L'utente può mantenere la password generata o modificarla in seguito (si veda @uc-02).],
    errori: (
      [*Dati non validi.* L'account non viene creato (si veda @uc-08.1).],
      [*Username già in uso.* L'account non viene creato (si veda @uc-08.2).],
      [*Email esterna al dominio aziendale.* L'account non viene creato (si veda @uc-08.3).],
    ),
  ),
  (
    id: "08.1",
    titolo: [Visualizzazione dell'errore di dati del nuovo utente non validi],
    errore-di: ("08",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la creazione di un account.],
    trigger: [Il sistema rileva che i dati inseriti non sono validi, ad esempio perché manca un campo obbligatorio.],
    scenario: (
      [Il sistema segnala i dati non validi.],
      [L'amministratore di gestione visualizza il messaggio e può correggerli.],
    ),
    postcondizioni: [L'account non viene creato.],
  ),
  (
    id: "08.2",
    titolo: [Visualizzazione dell'errore di username già in uso nella creazione],
    errore-di: ("08",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la creazione di un account.],
    trigger: [Il sistema rileva che esiste già un account con lo stesso username.],
    scenario: (
      [Il sistema segnala che lo username è già in uso.],
      [L'amministratore di gestione visualizza il messaggio e può sceglierne un altro.],
    ),
    postcondizioni: [L'account non viene creato.],
  ),
  (
    id: "08.3",
    titolo: [Visualizzazione dell'errore di email esterna al dominio nella creazione],
    errore-di: ("08",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la creazione di un account.],
    trigger: [Il sistema rileva che l'email non appartiene al dominio `{{DOMINIO_AZIENDALE}}`.],
    scenario: (
      [Il sistema segnala che l'email non fa parte del dominio dell'azienda.],
      [L'amministratore di gestione visualizza il messaggio e può correggerla.],
    ),
    postcondizioni: [L'account non viene creato.],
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
      [L'amministratore di gestione modifica i dati, compreso lo username, o il ruolo assegnato.],
      [Conferma le modifiche.],
      [Il sistema aggiorna le informazioni dell'account nella persistenza.],
    ),
    postcondizioni: [Le informazioni e il ruolo dell'utente risultano aggiornati nella piattaforma.],
    errori: (
      [*Dati non validi.* Le modifiche non vengono registrate (si veda @uc-09.1).],
      [*Username già in uso.* Le modifiche non vengono registrate (si veda @uc-09.2).],
      [*Cambio di ruolo dell'ultimo amministratore di gestione.* L'operazione è bloccata (si veda @uc-09.3).],
      [*Retrocessione di un amministratore che possiede dashboard.* L'operazione è bloccata (si veda @uc-09.4).],
      [*Email esterna al dominio aziendale.* Le modifiche non vengono registrate (si veda @uc-09.5).],
    ),
  ),
  (
    id: "09.1",
    titolo: [Visualizzazione dell'errore di dati dell'utente modificato non validi],
    errore-di: ("09",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la modifica di un account.],
    trigger: [Il sistema rileva che i dati inseriti non sono validi, ad esempio perché manca un campo obbligatorio.],
    scenario: (
      [Il sistema segnala i dati non validi.],
      [L'amministratore di gestione visualizza il messaggio e può correggerli.],
    ),
    postcondizioni: [L'account non viene modificato.],
  ),
  (
    id: "09.2",
    titolo: [Visualizzazione dell'errore di username già in uso nella modifica],
    errore-di: ("09",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la modifica dello username di un account.],
    trigger: [Il sistema rileva che un altro account usa già lo stesso username.],
    scenario: (
      [Il sistema segnala che lo username è già in uso.],
      [L'amministratore di gestione visualizza il messaggio e può sceglierne un altro.],
    ),
    postcondizioni: [L'account non viene modificato.],
  ),
  (
    id: "09.3",
    titolo: [Blocco del cambio di ruolo dell'ultimo amministratore di gestione],
    errore-di: ("09",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato il cambio di ruolo di un amministratore di gestione.],
    trigger: [Il sistema rileva che si tratta dell'unico amministratore di gestione attivo.],
    scenario: (
      [Il sistema blocca l'operazione.],
      [Il sistema informa che il ruolo di amministratore di gestione deve prima essere assegnato a un altro amministratore.],
    ),
    postcondizioni: [Il ruolo dell'account non viene modificato.],
  ),
  (
    id: "09.4",
    titolo: [Blocco della retrocessione di un amministratore che possiede dashboard],
    errore-di: ("09",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la retrocessione di un amministratore a utente base.],
    trigger: [Il sistema rileva che l'amministratore possiede almeno una dashboard.],
    scenario: (
      [Il sistema blocca l'operazione.],
      [Il sistema informa che le dashboard devono prima essere trasferite a un altro amministratore (si veda @uc-41) o eliminate (si veda @uc-40).],
    ),
    postcondizioni: [Il ruolo dell'account non viene modificato.],
  ),
  (
    id: "09.5",
    titolo: [Visualizzazione dell'errore di email esterna al dominio nella modifica],
    errore-di: ("09",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la modifica dell'email di un account.],
    trigger: [Il sistema rileva che l'email non appartiene al dominio `{{DOMINIO_AZIENDALE}}`.],
    scenario: (
      [Il sistema segnala che l'email non fa parte del dominio dell'azienda.],
      [L'amministratore di gestione visualizza il messaggio e può correggerla.],
    ),
    postcondizioni: [L'account non viene modificato.],
  ),
  (
    id: "10",
    titolo: [Gestione delle impostazioni generali della piattaforma],
    attori-primari: [Amministratore di gestione],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per accedere alle impostazioni generali.],
    trigger: [L'amministratore di gestione richiede di visualizzare o modificare le impostazioni della piattaforma.],
    scenario: (
      [L'amministratore di gestione accede alla sezione delle impostazioni generali.],
      [Il sistema mostra le impostazioni attualmente salvate, senza visualizzare in chiaro le chiavi API.],
      [L'amministratore di gestione modifica una o più impostazioni: chiavi API, fornitore e modello linguistico, limiti di utilizzo dell'assistente AI a livello aziendale e per singolo utente, durata di inattività dopo la quale scade la sessione.],
      [L'amministratore di gestione conferma le modifiche.],
      [Il sistema verifica la validità delle impostazioni. Se è stata inserita una chiave API, la verifica avviene con una chiamata al fornitore del modello linguistico.],
      [Il sistema registra le nuove impostazioni nella persistenza.],
    ),
    postcondizioni: [Le impostazioni generali della piattaforma risultano aggiornate.],
    errori: (
      [*Chiave API non valida.* La chiave non viene registrata (si veda @uc-10.1).],
      [*Impostazioni non valide.* Le modifiche non vengono registrate (si veda @uc-10.2).],
    ),
  ),
  (
    id: "10.1",
    titolo: [Visualizzazione dell'errore di chiave API non valida],
    errore-di: ("10",),
    attori-primari: [Amministratore di gestione],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'amministratore di gestione ha confermato l'inserimento o l'aggiornamento di una chiave API.],
    trigger: [Il fornitore del modello linguistico rifiuta la chiave.],
    scenario: (
      [Il sistema segnala che la chiave API non è valida.],
      [L'amministratore di gestione visualizza il messaggio e può inserirne un'altra.],
    ),
    postcondizioni: [La chiave non viene registrata.],
  ),
  (
    id: "10.2",
    titolo: [Visualizzazione dell'errore di impostazioni non valide],
    errore-di: ("10",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la modifica delle impostazioni generali.],
    trigger: [Il sistema rileva che uno o più valori inseriti non sono validi.],
    scenario: (
      [Il sistema segnala i valori non validi.],
      [L'amministratore di gestione visualizza il messaggio e può correggerli.],
    ),
    postcondizioni: [Le impostazioni non vengono modificate.],
  ),
  (
    id: "11",
    titolo: [Abilitazione e disabilitazione delle funzionalità],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire le funzionalità della piattaforma.],
    trigger: [L'amministratore di gestione richiede di abilitare o disabilitare una funzionalità.],
    scenario: (
      [L'amministratore di gestione accede alla sezione di gestione delle funzionalità.],
      [Il sistema mostra lo stato delle funzionalità che possono essere disabilitate. Al momento è prevista la sola esportazione, per singolo utente.],
      [L'amministratore di gestione seleziona la funzionalità e l'utente interessato.],
      [L'amministratore di gestione abilita o disabilita la funzionalità.],
      [L'amministratore di gestione conferma la modifica.],
      [Il sistema aggiorna lo stato della funzionalità nella persistenza.],
    ),
    postcondizioni: [Lo stato della funzionalità risulta aggiornato e viene applicato dalla piattaforma. Una funzionalità disabilitata non viene mostrata all'utente interessato.],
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
    trigger: [La sessione resta inattiva oltre il tempo massimo previsto, pari a 25 minuti oppure alla durata impostata dall'amministratore di gestione (si veda @uc-10).],
    scenario: (
      [Il sistema rileva che la sessione è rimasta inattiva oltre il tempo massimo previsto.],
      [Il sistema termina la sessione dell'utente.],
      [Alla richiesta successiva dell'utente, il sistema mostra la schermata di accesso.],
    ),
    postcondizioni: [L'utente non è più autenticato. Le modifiche non salvate, ad esempio in una dashboard aperta nell'editor, vanno perse. Per accedere nuovamente alle funzionalità riservate deve autenticarsi di nuovo.],
  ),
  (
    id: "14",
    titolo: [Reimpostazione della password di un utente],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account. L'utente di cui reimpostare la password è registrato nella piattaforma.],
    trigger: [L'amministratore di gestione richiede di reimpostare la password di un utente.],
    scenario: (
      [L'amministratore di gestione seleziona l'account dell'utente.],
      [Conferma la reimpostazione della password.],
      [Il sistema genera una nuova password conforme ai criteri previsti.],
      [Il sistema registra la nuova password in sostituzione della precedente.],
    ),
    postcondizioni: [L'utente può autenticarsi con la nuova password, che può mantenere o modificare in seguito. La password precedente non consente più l'accesso. L'amministratore di gestione può comunicare all'utente le nuove credenziali (si veda @uc-17).],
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
      [Il sistema aggiorna lo stato dell'account nella persistenza, senza eliminarne i dati. In caso di disabilitazione termina subito le sessioni attive dell'account.],
    ),
    postcondizioni: [Lo stato dell'account risulta aggiornato. Un account disabilitato non consente l'accesso al sistema e le modifiche che l'utente non aveva salvato vanno perse. I dati dell'account e la tracciabilità delle operazioni svolte dall'utente restano conservati.],
    errori: (
      [*Disabilitazione dell'ultimo amministratore di gestione.* L'operazione è bloccata (si veda @uc-15.1).],
      [*Disabilitazione di un amministratore che possiede dashboard.* L'operazione è bloccata (si veda @uc-15.2).],
    ),
  ),
  (
    id: "15.1",
    titolo: [Blocco della disabilitazione dell'ultimo amministratore di gestione],
    errore-di: ("15",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la disabilitazione di un amministratore di gestione.],
    trigger: [Il sistema rileva che si tratta dell'unico amministratore di gestione attivo.],
    scenario: (
      [Il sistema blocca l'operazione.],
      [Il sistema informa che il ruolo di amministratore di gestione deve prima essere assegnato a un altro amministratore.],
    ),
    postcondizioni: [L'account resta attivo.],
  ),
  (
    id: "15.2",
    titolo: [Blocco della disabilitazione di un amministratore che possiede dashboard],
    errore-di: ("15",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la disabilitazione di un amministratore.],
    trigger: [Il sistema rileva che l'amministratore possiede almeno una dashboard.],
    scenario: (
      [Il sistema blocca l'operazione.],
      [Il sistema informa che le dashboard devono prima essere trasferite a un altro amministratore (si veda @uc-41) o eliminate (si veda @uc-40).],
    ),
    postcondizioni: [L'account resta attivo.],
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
      [Definisce il nome del gruppo e aggiunge o rimuove i membri. Un utente può appartenere a più gruppi.],
      [Conferma le modifiche.],
      [Il sistema registra il gruppo e i suoi membri nella persistenza.],
    ),
    postcondizioni: [I gruppi di utenti e i relativi membri risultano aggiornati nella persistenza. Ai membri di un gruppo sono visibili le dashboard assegnate al gruppo.],
    alternativi: (
      [*Eliminazione di un gruppo.* L'amministratore di gestione seleziona un gruppo esistente e ne richiede l'eliminazione. Il sistema avverte che i membri perderanno l'accesso alle dashboard assegnate al gruppo e chiede conferma. Dopo la conferma elimina il gruppo dalla persistenza, senza modificare gli account dei suoi membri.],
    ),
    errori: (
      [*Nome del gruppo già in uso.* Le modifiche non vengono registrate (si veda @uc-16.1).],
      [*Gruppo senza membri.* Le modifiche non vengono registrate (si veda @uc-16.2).],
      [*Errore di salvataggio.* Le modifiche non vengono registrate (si veda @uc-16.3).],
    ),
  ),
  (
    id: "16.1",
    titolo: [Visualizzazione dell'errore di nome del gruppo già in uso],
    errore-di: ("16",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la creazione o la modifica di un gruppo.],
    trigger: [Il sistema rileva che esiste già un gruppo con lo stesso nome.],
    scenario: (
      [Il sistema segnala che il nome del gruppo è già in uso.],
      [L'amministratore di gestione visualizza il messaggio e può sceglierne un altro.],
    ),
    postcondizioni: [Le modifiche non vengono registrate.],
  ),
  (
    id: "16.2",
    titolo: [Visualizzazione dell'errore di gruppo senza membri],
    errore-di: ("16",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la creazione o la modifica di un gruppo.],
    trigger: [Il sistema rileva che il gruppo non ha membri.],
    scenario: (
      [Il sistema segnala che il gruppo deve avere almeno un membro.],
      [L'amministratore di gestione visualizza il messaggio e può aggiungere i membri.],
    ),
    postcondizioni: [Le modifiche non vengono registrate.],
  ),
  (
    id: "16.3",
    titolo: [Visualizzazione dell'errore di salvataggio del gruppo],
    errore-di: ("16",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato la creazione o la modifica di un gruppo e i dati inseriti sono validi.],
    trigger: [La registrazione del gruppo nella persistenza non va a buon fine.],
    scenario: (
      [Il sistema segnala che il salvataggio non è riuscito e che le modifiche non sono state registrate, mantenendo i dati inseriti.],
      [L'amministratore di gestione visualizza il messaggio e può riprovare.],
    ),
    postcondizioni: [Le modifiche non vengono registrate.],
  ),
  (
    id: "17",
    titolo: [Comunicazione delle credenziali di un utente],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha appena creato un account (@uc-08) o reimpostato la password di un utente (@uc-14), e il sistema ha generato una password.],
    trigger: [L'amministratore di gestione richiede di comunicare le credenziali all'utente.],
    scenario: (
      [Il sistema propone le modalità di comunicazione disponibili.],
      [L'amministratore di gestione sceglie una modalità.],
      [Il sistema rende disponibili username e password nella modalità scelta.],
    ),
    postcondizioni: [Le credenziali sono state rese disponibili per la comunicazione all'utente.],
    note: (
      ([Disponibilità della password], [la password generata può essere comunicata solo al termine dell'operazione che l'ha prodotta, perché il sistema ne conserva soltanto l'hash. In seguito occorre una nuova reimpostazione (@uc-14).]),
    ),
    generalizzazioni: (
      [@uc-17.1: invio delle credenziali via email.],
      [@uc-17.2: visualizzazione delle credenziali a schermo.],
    ),
  ),
  (
    id: "17.1",
    titolo: [Invio delle credenziali via email],
    attori-primari: [Amministratore di gestione],
    attori-secondari: [Servizio email],
    precondizioni: [Il sistema ha appena generato la password dell'utente.],
    trigger: [L'amministratore di gestione sceglie l'invio via email.],
    scenario: (
      [L'amministratore di gestione conferma l'invio.],
      [Il sistema invia le credenziali all'email dell'utente tramite il servizio email.],
      [Il sistema comunica l'esito dell'invio.],
    ),
    postcondizioni: [Le credenziali sono state inviate all'email dell'utente.],
  ),
  (
    id: "17.2",
    titolo: [Visualizzazione delle credenziali a schermo],
    attori-primari: [Amministratore di gestione],
    precondizioni: [Il sistema ha appena generato la password dell'utente.],
    trigger: [L'amministratore di gestione sceglie la visualizzazione a schermo.],
    scenario: (
      [Il sistema mostra le credenziali a schermo.],
      [L'amministratore di gestione le legge per comunicarle a voce all'utente.],
    ),
    postcondizioni: [L'amministratore di gestione ha visualizzato le credenziali da comunicare all'utente.],
  ),
  (
    id: "18",
    titolo: [Visualizzazione del profilo],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva.],
    trigger: [L'utente richiede di visualizzare il proprio profilo.],
    scenario: (
      [L'utente apre il proprio profilo.],
      [Il sistema mostra nome, cognome, username, email, ruolo e, se impostata, la foto.],
    ),
    postcondizioni: [L'utente visualizza i dati del proprio profilo.],
  ),
  (
    id: "19",
    titolo: [Modifica dei dati del profilo],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva e sta visualizzando il proprio profilo.],
    trigger: [L'utente richiede di modificare i dati del proprio profilo.],
    scenario: (
      [L'utente modifica il nome, il cognome o la foto del profilo.],
      [L'utente conferma le modifiche.],
      [Il sistema registra le modifiche.],
    ),
    postcondizioni: [Il profilo contiene i nuovi dati. La password si modifica con @uc-02.],
    errori: (
      [*Dati non validi.* Le modifiche non vengono registrate (si veda @uc-19.1).],
      [*Foto non valida.* La foto non viene aggiornata (si veda @uc-19.2).],
    ),
  ),
  (
    id: "19.1",
    titolo: [Visualizzazione dell'errore di dati del profilo non validi],
    errore-di: ("19",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha confermato la modifica del proprio profilo.],
    trigger: [Il sistema rileva che i dati inseriti non sono validi, ad esempio perché un campo obbligatorio è vuoto.],
    scenario: (
      [Il sistema segnala i dati non validi.],
      [L'utente visualizza il messaggio e può correggerli.],
    ),
    postcondizioni: [Le modifiche al profilo non vengono registrate.],
  ),
  (
    id: "19.2",
    titolo: [Visualizzazione dell'errore di foto non valida],
    errore-di: ("19",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha scelto una nuova foto per il proprio profilo.],
    trigger: [Il sistema rileva che il formato non è JPEG, PNG o WebP, oppure che l'immagine supera i 3000 × 3000 pixel.],
    scenario: (
      [Il sistema segnala che la foto non è valida e indica i formati e le dimensioni ammesse.],
      [L'utente visualizza il messaggio e può scegliere un'altra foto.],
    ),
    postcondizioni: [La foto del profilo non viene modificata.],
  ),
  (
    id: "20",
    titolo: [Selezione del tema chiaro o scuro],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha una sessione autenticata attiva. Se non ha mai scelto un tema, è attivo quello scuro.],
    trigger: [L'utente richiede di cambiare il tema dell'interfaccia.],
    scenario: (
      [L'utente sceglie il tema chiaro o quello scuro.],
      [Il sistema applica il tema senza ricaricare la pagina.],
      [Il sistema salva la preferenza nel profilo dell'utente.],
    ),
    postcondizioni: [L'interfaccia usa il tema scelto, anche negli accessi successivi.],
  ),
  (
    id: "21",
    titolo: [Consultazione di una dashboard],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone del permesso di visualizzare la dashboard.],
    trigger: [L'utente seleziona una dashboard dall'elenco.],
    scenario: (
      [Il sistema recupera la configurazione salvata della dashboard e applica gli eventuali filtri predefiniti.],
      [Ogni widget esegue la propria interrogazione sul Data Warehouse.],
      [Il sistema mostra i widget, i filtri attivi e la data dell'ultimo aggiornamento dei dati.],
    ),
    postcondizioni: [L'utente visualizza la dashboard e può interagire con i suoi widget. Se il permesso viene revocato durante la consultazione, la revoca ha effetto dalla richiesta successiva.],
    note: (
      ([Dispositivi mobili], [la consultazione è disponibile in sola lettura, senza l'editor.]),
    ),
    alternativi: (
      [*Widget senza dati.* Il widget mostra uno stato vuoto e gli altri restano consultabili.],
    ),
    errori: (
      [*Errore di caricamento di un widget.* Il messaggio compare solo nel widget interessato (si veda @uc-21.1).],
    ),
  ),
  (
    id: "21.1",
    titolo: [Visualizzazione dell'errore di caricamento di un widget],
    errore-di: ("21", "22"),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'interrogazione di un widget non va a buon fine.],
    scenario: (
      [Il sistema mostra un messaggio di errore al posto del contenuto del widget interessato.],
      [L'utente visualizza il messaggio e può continuare a consultare gli altri widget.],
    ),
    postcondizioni: [Il widget interessato non mostra dati. Il resto della dashboard resta consultabile.],
  ),
  (
    id: "22",
    titolo: [Aggiornamento manuale dei dati della dashboard],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente preme il pulsante di aggiornamento.],
    scenario: (
      [Il sistema riesegue le interrogazioni dei widget sul Data Warehouse.],
      [Il sistema mostra i widget aggiornati e la nuova data di aggiornamento.],
    ),
    postcondizioni: [La dashboard mostra i dati presenti nel Data Warehouse al momento della richiesta. L'operazione non avvia un nuovo caricamento dal gestionale.],
    errori: (
      [*Errore di caricamento di un widget.* Il messaggio compare solo nel widget interessato (si veda @uc-21.1).],
    ),
  ),
  (
    id: "23",
    titolo: [Consultazione di una scheda KPI],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard che contiene una scheda KPI.],
    trigger: [L'utente richiede di consultare la scheda per conoscere il valore di un indicatore.],
    scenario: (
      [Il sistema mostra il nome e il valore dell'indicatore.],
      [Se il confronto è stato configurato, il sistema mostra la variazione percentuale rispetto al valore di confronto: il valore dell'anno precedente oppure l'obiettivo del periodo.],
    ),
    postcondizioni: [L'utente conosce il valore dell'indicatore e, se previsto, il suo andamento rispetto al valore di confronto.],
  ),
  (
    id: "24",
    titolo: [Consultazione di un grafico],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard che contiene un grafico a barre, a linee, a torta o un indicatore a quadrante.],
    trigger: [L'utente richiede di consultare il grafico per analizzare i dati.],
    scenario: (
      [Il sistema mostra i dati nella forma grafica configurata, con la legenda e le percentuali quando previste dal tipo di grafico.],
      [L'utente legge i valori.],
      [L'utente può indicare un elemento del grafico, ad esempio una barra, un punto o una fetta. Il sistema mostra in un tooltip il valore esatto dell'elemento.],
      [L'utente può selezionare una voce della legenda. Il sistema nasconde la serie o la fetta corrispondente oppure, se è già nascosta, la mostra di nuovo.],
      [Nei grafici a barre e a linee l'utente può selezionare un intervallo dell'asse. Il sistema mostra in dettaglio i soli dati dell'intervallo selezionato.],
    ),
    postcondizioni: [L'utente ha consultato i dati rappresentati dal grafico. Il grafico mostra solo gli elementi attivi nella legenda e l'intervallo selezionato. La configurazione salvata non cambia.],
  ),
  (
    id: "25",
    titolo: [Consultazione di una tabella],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard che contiene una tabella.],
    trigger: [L'utente richiede di consultare la tabella per analizzare i dati.],
    scenario: (
      [Il sistema mostra le intestazioni e le prime 50 righe della tabella.],
      [L'utente legge i dati.],
      [L'utente può selezionare l'intestazione di una colonna. Il sistema ordina le righe in base ai valori della colonna selezionata.],
      [Se la tabella ha altre righe, l'utente può scorrerla fino alle ultime righe mostrate. Il sistema carica le righe successive senza ricaricare la pagina.],
    ),
    postcondizioni: [L'utente ha consultato i dati della tabella, nell'ordine scelto. La configurazione salvata non cambia.],
  ),
  (
    id: "26",
    titolo: [Consultazione di una tabella pivot],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard che contiene una tabella pivot.],
    trigger: [L'utente richiede di consultare la tabella pivot per analizzare dati aggregati.],
    scenario: (
      [Il sistema mostra le prime 50 righe dei dati aggregati, secondo le righe, le colonne e le misure configurate.],
      [L'utente legge i dati.],
      [Se la tabella pivot ha più livelli, l'utente può selezionare un livello da espandere o comprimere. Il sistema mostra le righe di dettaglio del livello oppure, se sono già visibili, le nasconde.],
      [Se la tabella pivot ha altre righe, l'utente può scorrerla fino alle ultime righe mostrate. Il sistema carica le righe successive senza ricaricare la pagina.],
    ),
    postcondizioni: [L'utente ha consultato i dati aggregati, ai livelli scelti. La configurazione salvata non cambia.],
  ),
  (
    id: "27",
    titolo: [Consultazione di una mappa geografica],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard che contiene una mappa geografica.],
    trigger: [L'utente richiede di consultare la mappa per analizzare la distribuzione dei dati sul territorio.],
    scenario: (
      [Il sistema mostra le bolle sulla mappa, con sfondo OpenStreetMap, posizionate per latitudine e longitudine e associate a un valore.],
      [L'utente legge i dati.],
      [L'utente può indicare una bolla. Il sistema mostra in un tooltip la posizione e il valore associati alla bolla.],
      [L'utente può cambiare il livello di zoom o trascinare la mappa. Il sistema mostra la nuova area e adegua il dettaglio dei dati allo zoom: più aggregati con uno zoom minore, più dettagliati con uno zoom maggiore.],
    ),
    postcondizioni: [L'utente ha consultato i dati geografici nell'area e al livello di dettaglio scelti. La configurazione salvata non cambia.],
    alternativi: (
      [*Dati senza coordinate.* I dati privi di latitudine e longitudine non vengono rappresentati sulla mappa.],
    ),
  ),
  (
    id: "28",
    titolo: [Visualizzazione di un widget a schermo intero],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente richiede di ingrandire un widget.],
    scenario: (
      [Il sistema mostra il widget a schermo intero.],
      [L'utente consulta il widget e, al termine, chiude la visualizzazione a schermo intero.],
      [Il sistema mostra di nuovo la dashboard.],
    ),
    postcondizioni: [L'utente è tornato alla dashboard. La configurazione salvata non cambia.],
  ),
  (
    id: "29",
    titolo: [Applicazione di un filtro alla dashboard],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente richiede di filtrare i dati.],
    scenario: (
      [L'utente sceglie un filtro e uno o più valori.],
      [Il sistema combina in OR i valori dello stesso filtro e in AND i filtri diversi, senza che un filtro prevalga su un altro.],
      [Il sistema aggiorna tutti i widget che hanno una relazione con il filtro. Gli altri non cambiano.],
    ),
    postcondizioni: [La dashboard mostra i dati che soddisfano i filtri attivi. Alla riapertura della dashboard i filtri tornano a quelli predefiniti.],
    alternativi: (
      [*Nessun dato soddisfa i filtri.* I widget interessati mostrano uno stato vuoto.],
      [*Filtro locale.* Se l'utente applica il filtro a un gruppo di widget, il sistema aggiorna solo i widget del gruppo, combinando il filtro in AND con i filtri globali. Se i due filtri sono incompatibili, ad esempio una regione e una città di un'altra regione, i widget del gruppo mostrano uno stato vuoto.],
    ),
    generalizzazioni: (
      [@uc-29.1: filtro per periodo.],
      [@uc-29.2: filtro per area geografica.],
      [@uc-29.3: filtro per linea di prodotto.],
      [@uc-29.4: filtro per agente.],
    ),
  ),
  (
    id: "29.1",
    titolo: [Applicazione di un filtro per periodo],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente richiede di filtrare i dati per periodo.],
    scenario: (
      [L'utente indica la data di inizio, la data di fine o entrambe. Dopo la scelta di una data, il sistema non consente di selezionare una data di fine precedente alla data di inizio, né una data di inizio successiva alla data di fine.],
      [Il sistema aggiorna i widget che hanno una relazione con il periodo.],
    ),
    postcondizioni: [I widget interessati mostrano solo i dati del periodo scelto.],
    alternativi: (
      [*Una sola data indicata.* Se manca la data di fine, il periodo comprende tutti i dati dalla data di inizio in poi. Se manca la data di inizio, comprende tutti i dati fino alla data di fine. In entrambi i casi non viene eseguito alcun controllo sull'ordine delle date.],
      [*Nessuna data indicata.* Il filtro per periodo non viene applicato.],
    ),
    note: (
      ([Controllo sul server], [se il back end riceve comunque un intervallo con la data di inizio successiva alla data di fine, lo rifiuta e il filtro non viene applicato.]),
    ),
  ),
  (
    id: "29.2",
    titolo: [Applicazione di un filtro per area geografica],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente richiede di filtrare i dati per area geografica.],
    scenario: (
      [L'utente sceglie una o più aree geografiche.],
      [Il sistema aggiorna i widget che hanno una relazione con l'area geografica.],
    ),
    postcondizioni: [I widget interessati mostrano solo i dati delle aree scelte.],
  ),
  (
    id: "29.3",
    titolo: [Applicazione di un filtro per linea di prodotto],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente richiede di filtrare i dati per linea di prodotto.],
    scenario: (
      [L'utente sceglie una o più linee di prodotto.],
      [Il sistema aggiorna i widget che hanno una relazione con la linea di prodotto.],
    ),
    postcondizioni: [I widget interessati mostrano solo i dati delle linee di prodotto scelte.],
  ),
  (
    id: "29.4",
    titolo: [Applicazione di un filtro per agente],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard.],
    trigger: [L'utente richiede di filtrare i dati per agente.],
    scenario: (
      [L'utente sceglie uno o più agenti.],
      [Il sistema aggiorna i widget che hanno una relazione con l'agente.],
    ),
    postcondizioni: [I widget interessati mostrano solo i dati degli agenti scelti.],
  ),
  (
    id: "30",
    titolo: [Rimozione di un filtro],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard con almeno un filtro attivo.],
    trigger: [L'utente richiede di rimuovere un filtro.],
    scenario: (
      [L'utente seleziona il filtro da rimuovere.],
      [Il sistema rimuove il filtro e aggiorna i widget interessati.],
    ),
    postcondizioni: [Il filtro non è più attivo. Gli altri filtri restano applicati.],
  ),
  (
    id: "31",
    titolo: [Azzeramento di tutti i filtri],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard con almeno un filtro attivo.],
    trigger: [L'utente richiede di azzerare i filtri.],
    scenario: (
      [Il sistema rimuove tutti i filtri attivi.],
      [Il sistema aggiorna i widget interessati.],
    ),
    postcondizioni: [Nessun filtro è attivo sulla dashboard.],
  ),
  (
    id: "32",
    titolo: [Esplorazione di dettaglio di un widget (drill-down)],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando un widget i cui dati appartengono a una gerarchia e non sono già al livello più basso.],
    trigger: [L'utente seleziona un elemento del widget.],
    scenario: (
      [Il sistema individua il livello inferiore della gerarchia.],
      [Il widget mostra i dati dell'elemento selezionato al livello inferiore.],
    ),
    postcondizioni: [Il widget mostra un livello di maggiore dettaglio. Gli altri widget e i filtri della dashboard non cambiano.],
    note: (
      ([Gerarchie], [Tipo articolo → Linea → Settore → Famiglia → Sottofamiglia → Articolo; Gruppo d'acquisto → Gruppo → Intestatario → Insegna → Punto di consegna; Paese → Regione → Provincia → Punto di consegna; Anno → Trimestre → Mese, con il trimestre ricavato dal mese. Nei dati del gestionale la gerarchia dei clienti ha spesso valorizzati solo l'intestatario e il punto di consegna.]),
    ),
  ),
  (
    id: "33",
    titolo: [Risalita di livello in un widget (drill-up)],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha effettuato almeno un'esplorazione di dettaglio sul widget (@uc-32).],
    trigger: [L'utente richiede di tornare al livello superiore.],
    scenario: (
      [Il widget mostra i dati al livello superiore della gerarchia.],
    ),
    postcondizioni: [Il widget mostra un livello di minore dettaglio. Gli altri widget e i filtri della dashboard non cambiano.],
  ),
  (
    id: "34",
    titolo: [Esportazione della dashboard in PDF],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard e l'esportazione è abilitata per il suo account.],
    trigger: [L'utente richiede di esportare la dashboard.],
    scenario: (
      [Il sistema prepara la vista di stampa della dashboard, con i widget disposti uno dopo l'altro su una o più pagine, i filtri attivi e la data e l'ora dell'esportazione.],
      [Il sistema genera il file PDF.],
      [L'utente ottiene il file.],
    ),
    postcondizioni: [L'utente dispone del PDF della dashboard. La dashboard non cambia.],
    errori: (
      [*Errore di esportazione.* Il file non viene prodotto (si veda @uc-34.1).],
    ),
  ),
  (
    id: "34.1",
    titolo: [Visualizzazione dell'errore di esportazione della dashboard],
    errore-di: ("34",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha richiesto l'esportazione della dashboard in PDF.],
    trigger: [La generazione del file non va a buon fine.],
    scenario: (
      [Il sistema segnala che l'esportazione non è riuscita.],
      [L'utente visualizza il messaggio e può riprovare.],
    ),
    postcondizioni: [Il file non viene prodotto. La dashboard non cambia.],
  ),
  (
    id: "35",
    titolo: [Esportazione di una tabella in Excel],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una tabella o una tabella pivot e l'esportazione è abilitata per il suo account.],
    trigger: [L'utente richiede di esportare la tabella in Excel.],
    scenario: (
      [Il sistema genera un file Excel con un foglio per tabella, che riporta senza formule tutte le righe che soddisfano i filtri attivi, comprese quelle non ancora caricate nella visualizzazione. Le tabelle pivot hanno tutti i livelli espansi.],
      [L'utente ottiene il file.],
    ),
    postcondizioni: [L'utente dispone del file Excel. La dashboard non cambia.],
    errori: (
      [*Errore di esportazione.* Il file non viene prodotto (si veda @uc-35.1).],
    ),
  ),
  (
    id: "35.1",
    titolo: [Visualizzazione dell'errore di esportazione della tabella],
    errore-di: ("35",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha richiesto l'esportazione di una tabella in Excel.],
    trigger: [La generazione del file non va a buon fine.],
    scenario: (
      [Il sistema segnala che l'esportazione non è riuscita.],
      [L'utente visualizza il messaggio e può riprovare.],
    ),
    postcondizioni: [Il file non viene prodotto. La dashboard non cambia.],
  ),
  (
    id: "36",
    titolo: [Interrogazione dei dati in linguaggio naturale],
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e può visualizzare almeno una dashboard. Nella piattaforma è configurata una chiave API valida.],
    trigger: [L'utente desidera ottenere un'informazione sui dati senza costruire un'interrogazione.],
    scenario: (
      [L'utente scrive una domanda in italiano nel pannello della chat.],
      [Il sistema invia la domanda al fornitore del modello linguistico, insieme al contesto della conversazione.],
      [L'assistente AI interroga il Data Warehouse in sola lettura, limitandosi ai dati delle dashboard accessibili all'utente.],
      [Il sistema mostra la risposta nel pannello della chat, come testo, grafico o tabella.],
    ),
    postcondizioni: [L'utente visualizza la risposta, che resta solo nel pannello della chat. La conversazione non viene conservata al termine della sessione.],
    note: (
      ([Interruzione], [l'utente può interrompere in qualsiasi momento l'elaborazione della richiesta. In quel caso la richiesta non riceve risposta e l'utente può formularne una nuova.]),
    ),
    errori: (
      [*Limite di utilizzo raggiunto.* La domanda non riceve risposta (si veda @uc-36.1).],
      [*Domanda fuori ambito.* L'utente può riformulare la domanda (si veda @uc-36.2).],
      [*Nessun dato per la domanda.* L'utente può riformulare la domanda (si veda @uc-36.3).],
      [*Fornitore del modello linguistico non raggiungibile.* La domanda non riceve risposta (si veda @uc-36.4).],
      [*Chiave API non valida o scaduta.* La domanda non riceve risposta (si veda @uc-36.5).],
      [*Interrogazione non valida.* L'utente può riformulare la domanda (si veda @uc-36.6).],
    ),
  ),
  (
    id: "36.1",
    titolo: [Visualizzazione dell'avviso di limite di utilizzo raggiunto],
    errore-di: ("36", "38", "39", "42"),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha inviato una richiesta all'assistente AI.],
    trigger: [Il sistema rileva che il limite di utilizzo dell'assistente AI è stato raggiunto.],
    scenario: (
      [Il sistema informa l'utente che il limite di utilizzo è stato raggiunto.],
      [L'utente visualizza il messaggio nel pannello della chat.],
    ),
    postcondizioni: [La richiesta non riceve risposta. Il resto della piattaforma resta utilizzabile.],
  ),
  (
    id: "36.2",
    titolo: [Visualizzazione dell'avviso di domanda fuori ambito],
    errore-di: ("36",),
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha inviato una domanda all'assistente AI.],
    trigger: [L'assistente AI rileva che la domanda non riguarda i dati della piattaforma.],
    scenario: (
      [Il sistema informa l'utente che la domanda è fuori ambito.],
      [L'utente visualizza il messaggio e può riformulare la domanda.],
    ),
    postcondizioni: [La domanda non riceve una risposta sui dati.],
  ),
  (
    id: "36.3",
    titolo: [Visualizzazione dell'avviso di assenza di dati],
    errore-di: ("36",),
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha inviato una domanda all'assistente AI.],
    trigger: [L'assistente AI non trova dati accessibili all'utente che rispondano alla domanda.],
    scenario: (
      [Il sistema informa l'utente che non ci sono dati per rispondere.],
      [L'utente visualizza il messaggio e può riformulare la domanda.],
    ),
    postcondizioni: [La domanda non riceve una risposta sui dati.],
  ),
  (
    id: "36.4",
    titolo: [Visualizzazione dell'errore di fornitore del modello linguistico non raggiungibile],
    errore-di: ("36", "38", "39", "42"),
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha inviato una richiesta all'assistente AI.],
    trigger: [Il sistema rileva che il fornitore del modello linguistico non è raggiungibile.],
    scenario: (
      [Il sistema informa l'utente che l'assistente AI non è al momento disponibile e che può riprovare più tardi.],
      [L'utente visualizza il messaggio nel pannello della chat.],
    ),
    postcondizioni: [La richiesta non riceve risposta. Il resto della piattaforma resta utilizzabile.],
  ),
  (
    id: "36.5",
    titolo: [Visualizzazione dell'errore di chiave API non valida o scaduta],
    errore-di: ("36", "38", "39", "42"),
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha inviato una richiesta all'assistente AI.],
    trigger: [Il fornitore del modello linguistico rifiuta la richiesta perché la chiave API non è valida o è scaduta.],
    scenario: (
      [Il sistema informa l'utente che l'assistente AI non è utilizzabile per un problema di configurazione e che deve rivolgersi all'amministratore di gestione.],
      [L'utente visualizza il messaggio nel pannello della chat.],
    ),
    postcondizioni: [La richiesta non riceve risposta. Il resto della piattaforma resta utilizzabile. L'amministratore di gestione può aggiornare la chiave (si veda @uc-10).],
  ),
  (
    id: "36.6",
    titolo: [Visualizzazione dell'errore di interrogazione non valida],
    errore-di: ("36", "42"),
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente ha inviato una richiesta all'assistente AI.],
    trigger: [Il sistema rileva che l'interrogazione generata dall'assistente AI non è valida.],
    scenario: (
      [Il sistema interrompe l'interrogazione e informa l'utente che non è stato possibile ottenere i dati richiesti.],
      [L'utente visualizza il messaggio e può riformulare la richiesta.],
    ),
    postcondizioni: [La richiesta non riceve risposta sui dati. Il resto della piattaforma resta utilizzabile.],
  ),
  (
    id: "37",
    titolo: [Visualizzazione del dettaglio di una risposta],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha ricevuto una risposta dall'assistente AI.],
    trigger: [L'utente desidera sapere come è stata ottenuta la risposta.],
    scenario: (
      [L'utente espande il riquadro di dettaglio della risposta.],
      [Il sistema mostra le tabelle consultate e i passaggi seguiti dall'assistente AI.],
    ),
    postcondizioni: [L'utente visualizza le tabelle consultate e i passaggi seguiti per elaborare la risposta.],
  ),
  (
    id: "38",
    titolo: [Richiesta di insight sulla dashboard],
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente sta consultando una dashboard. Nella piattaforma è configurata una chiave API valida.],
    trigger: [L'utente richiede all'assistente AI di individuare informazioni rilevanti nella dashboard.],
    scenario: (
      [Il sistema invia la richiesta al fornitore del modello linguistico, insieme ai dati della dashboard necessari all'analisi.],
      [L'assistente AI individua anomalie, tendenze, stagionalità e scostamenti significativi.],
      [Il sistema mostra gli insight come brevi descrizioni testuali.],
    ),
    postcondizioni: [L'utente visualizza gli insight sulla dashboard.],
    note: (
      ([Interruzione], [l'utente può interrompere in qualsiasi momento l'elaborazione della richiesta. In quel caso la richiesta non riceve risposta e l'utente può formularne una nuova.]),
    ),
    errori: (
      [*Limite di utilizzo raggiunto.* La richiesta non riceve risposta (si veda @uc-36.1).],
      [*Fornitore del modello linguistico non raggiungibile.* La richiesta non riceve risposta (si veda @uc-36.4).],
      [*Chiave API non valida o scaduta.* La richiesta non riceve risposta (si veda @uc-36.5).],
    ),
  ),
  (
    id: "39",
    titolo: [Richiesta di spiegazione su un widget],
    attori-primari: [Utente autenticato],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'utente sta consultando una dashboard che contiene almeno un widget con dati. Nella piattaforma è configurata una chiave API valida.],
    trigger: [L'utente richiede una spiegazione dal pannello del widget o dalla chat.],
    scenario: (
      [Il sistema invia la richiesta al fornitore del modello linguistico, insieme ai dati del widget.],
      [L'assistente AI elabora una spiegazione basata sui dati del widget.],
      [Il sistema mostra la spiegazione all'utente.],
    ),
    postcondizioni: [L'utente visualizza la spiegazione dei dati mostrati dal widget.],
    note: (
      ([Interruzione], [l'utente può interrompere in qualsiasi momento l'elaborazione della richiesta. In quel caso la richiesta non riceve risposta e l'utente può formularne una nuova.]),
    ),
    errori: (
      [*Limite di utilizzo raggiunto.* La richiesta non riceve risposta (si veda @uc-36.1).],
      [*Fornitore del modello linguistico non raggiungibile.* La richiesta non riceve risposta (si veda @uc-36.4).],
      [*Chiave API non valida o scaduta.* La richiesta non riceve risposta (si veda @uc-36.5).],
    ),
  ),
  (
    id: "40",
    titolo: [Eliminazione di una dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è il proprietario della dashboard, oppure è l'amministratore di gestione.],
    trigger: [L'amministratore richiede di eliminare una dashboard.],
    scenario: (
      [L'amministratore seleziona la dashboard e ne richiede l'eliminazione.],
      [Il sistema chiede conferma.],
      [L'amministratore conferma.],
      [Il sistema elimina la dashboard dalla persistenza.],
    ),
    postcondizioni: [La dashboard non esiste più e non è accessibile ad alcun utente.],
    alternativi: (
      [*Annullamento.* Se l'amministratore non conferma, la dashboard non viene eliminata.],
      [*Richiesta tramite l'assistente AI.* Se l'eliminazione è richiesta tramite l'assistente AI, il sistema chiede comunque la conferma esplicita dell'amministratore prima di eliminare la dashboard.],
    ),
  ),
  (
    id: "41",
    titolo: [Trasferimento della proprietà di una dashboard],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema. Esiste almeno un altro amministratore a cui trasferire la dashboard.],
    trigger: [L'amministratore di gestione richiede di cambiare il proprietario di una dashboard.],
    scenario: (
      [L'amministratore di gestione seleziona la dashboard.],
      [Il sistema mostra l'elenco degli amministratori a cui può essere trasferita.],
      [L'amministratore di gestione sceglie il nuovo proprietario e conferma.],
      [Il sistema aggiorna il proprietario della dashboard.],
    ),
    postcondizioni: [La dashboard appartiene al nuovo proprietario, che può modificarla e gestirne i permessi di visualizzazione.],
  ),
  (
    id: "42",
    titolo: [Creazione e modifica di una dashboard tramite assistente AI],
    attori-primari: [Amministratore],
    attori-secondari: [Fornitore del modello linguistico],
    precondizioni: [L'amministratore sta creando o modificando una dashboard nell'editor. Nella piattaforma è configurata una chiave API valida.],
    trigger: [L'amministratore richiede all'assistente AI di comporre o modificare la dashboard.],
    scenario: (
      [L'amministratore descrive in linguaggio naturale ciò che desidera.],
      [Il sistema invia la richiesta al fornitore del modello linguistico, insieme alla configurazione della dashboard.],
      [L'assistente AI propone i widget da aggiungere o da rimuovere, oppure le modifiche alla configurazione e ai dati dei widget esistenti, senza cambiarne l'aspetto grafico.],
      [L'amministratore accetta esplicitamente le modifiche proposte. Una rimozione di widget non viene mai applicata senza questa conferma.],
      [Il sistema le applica alla dashboard nell'editor.],
    ),
    postcondizioni: [La dashboard nell'editor contiene le modifiche accettate, che diventano definitive con il salvataggio (si vedano @uc-05 e @uc-06).],
    note: (
      ([Interruzione], [l'utente può interrompere in qualsiasi momento l'elaborazione della richiesta. In quel caso la richiesta non riceve risposta e l'utente può formularne una nuova.]),
    ),
    alternativi: (
      [*Proposta non accettata.* La dashboard non cambia e l'amministratore può riformulare la richiesta.],
    ),
    errori: (
      [*Limite di utilizzo raggiunto.* La richiesta non riceve risposta (si veda @uc-36.1).],
      [*Fornitore del modello linguistico non raggiungibile.* La richiesta non riceve risposta (si veda @uc-36.4).],
      [*Chiave API non valida o scaduta.* La richiesta non riceve risposta (si veda @uc-36.5).],
      [*Interrogazione non valida.* L'amministratore può riformulare la richiesta (si veda @uc-36.6).],
    ),
  ),
  (
    id: "43",
    titolo: [Visualizzazione dell'elenco degli utenti],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account.],
    trigger: [L'amministratore di gestione richiede di visualizzare gli utenti registrati.],
    scenario: (
      [L'amministratore di gestione accede alla sezione di gestione degli utenti.],
      [Il sistema mostra l'elenco degli utenti registrati.],
    ),
    postcondizioni: [L'amministratore di gestione visualizza gli utenti e può selezionarne uno da gestire.],
  ),
  (
    id: "44",
    titolo: [Consultazione del registro delle operazioni],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è un amministratore di gestione.],
    trigger: [L'amministratore di gestione richiede di consultare le operazioni svolte dagli utenti.],
    scenario: (
      [L'amministratore di gestione accede al registro delle operazioni.],
      [Il sistema mostra le operazioni registrate.],
    ),
    postcondizioni: [L'amministratore di gestione visualizza le operazioni svolte dagli utenti. Il registro non viene modificato.],
  ),
  (
    id: "45",
    titolo: [Esportazione di un widget in PDF],
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente sta consultando una dashboard e l'esportazione è abilitata per il suo account.],
    trigger: [L'utente richiede di esportare un singolo widget.],
    scenario: (
      [Il sistema genera un file PDF con il widget, i filtri attivi e la data e l'ora dell'esportazione.],
      [L'utente ottiene il file.],
    ),
    postcondizioni: [L'utente dispone del PDF del widget. La dashboard non cambia.],
    errori: (
      [*Errore di esportazione.* Il file non viene prodotto (si veda @uc-45.1).],
    ),
  ),
  (
    id: "45.1",
    titolo: [Visualizzazione dell'errore di esportazione del widget],
    errore-di: ("45",),
    attori-primari: [Utente autenticato],
    precondizioni: [L'utente ha richiesto l'esportazione di un widget in PDF.],
    trigger: [La generazione del file non va a buon fine.],
    scenario: (
      [Il sistema segnala che l'esportazione non è riuscita.],
      [L'utente visualizza il messaggio e può riprovare.],
    ),
    postcondizioni: [Il file non viene prodotto. La dashboard non cambia.],
  ),
  (
    id: "46",
    titolo: [Duplicazione di una dashboard],
    attori-primari: [Amministratore],
    precondizioni: [L'utente ha effettuato l'accesso al sistema ed è il proprietario della dashboard, oppure è l'amministratore di gestione.],
    trigger: [L'amministratore richiede di duplicare una dashboard.],
    scenario: (
      [L'amministratore seleziona la dashboard da duplicare.],
      [Il sistema crea una copia con la stessa configurazione, propone come titolo «Copia di» seguito dal titolo originale e apre l'editor.],
      [L'amministratore può modificare il titolo e la composizione della copia con le funzioni dell'editor, descritte nei sottocasi di @uc-06.],
      [L'amministratore conferma il salvataggio.],
      [Il sistema registra la copia nella persistenza come nuova dashboard.],
    ),
    postcondizioni: [La copia è stata salvata, appartiene all'amministratore che l'ha creata ed è indipendente dalla dashboard originale. I permessi di visualizzazione dell'originale non vengono copiati.],
    alternativi: (
      [*Annullamento.* Se l'amministratore esce dall'editor senza confermare il salvataggio, la copia non viene creata e la dashboard originale non cambia.],
    ),
    errori: (
      [*Dati non validi.* La copia non viene salvata finché i dati non sono corretti, ad esempio perché manca il titolo (si veda @uc-05.1).],
    ),
    note: (
      ([Titolo], [I titoli delle dashboard non devono essere univoci: la copia può avere lo stesso titolo dell'originale.]),
      ([Conflitto di salvataggio], [La copia è una nuova dashboard: il suo salvataggio non può sovrascrivere le modifiche di un altro utente.]),
    ),
  ),
  (
    id: "47",
    titolo: [Eliminazione di un account],
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account. L'account da eliminare è registrato nella piattaforma.],
    trigger: [L'amministratore di gestione richiede di eliminare un account.],
    scenario: (
      [L'amministratore di gestione seleziona l'account da eliminare e ne richiede l'eliminazione.],
      [Il sistema avverte che l'operazione non è reversibile e chiede conferma.],
      [L'amministratore di gestione conferma.],
      [Il sistema anonimizza username, email e password dell'account e ne termina le sessioni attive.],
    ),
    postcondizioni: [L'account non consente più l'accesso e non è più riconducibile all'utente. Il resto della sua storia, come il registro delle operazioni, resta conservato in forma anonima.],
    alternativi: (
      [*Annullamento.* Se l'amministratore di gestione non conferma, l'account non viene modificato.],
    ),
    errori: (
      [*Eliminazione dell'ultimo amministratore di gestione.* L'operazione è bloccata (si veda @uc-47.1).],
      [*Eliminazione di un amministratore che possiede dashboard.* L'operazione è bloccata (si veda @uc-47.2).],
    ),
  ),
  (
    id: "47.1",
    titolo: [Blocco dell'eliminazione dell'ultimo amministratore di gestione],
    errore-di: ("47",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato l'eliminazione di un amministratore di gestione.],
    trigger: [Il sistema rileva che si tratta dell'unico amministratore di gestione attivo.],
    scenario: (
      [Il sistema blocca l'operazione.],
      [Il sistema informa che il ruolo di amministratore di gestione deve prima essere assegnato a un altro amministratore.],
    ),
    postcondizioni: [L'account non viene modificato.],
  ),
  (
    id: "47.2",
    titolo: [Blocco dell'eliminazione di un amministratore che possiede dashboard],
    errore-di: ("47",),
    attori-primari: [Amministratore di gestione],
    precondizioni: [L'amministratore di gestione ha confermato l'eliminazione di un amministratore.],
    trigger: [Il sistema rileva che l'amministratore possiede almeno una dashboard.],
    scenario: (
      [Il sistema blocca l'operazione.],
      [Il sistema informa che le dashboard devono prima essere trasferite a un altro amministratore (si veda @uc-41) o eliminate (si veda @uc-40).],
    ),
    postcondizioni: [L'account non viene modificato.],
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

// Etichette: intestazione di un caso d'uso e riga di un requisito nella sua tabella.
#let _etichetta-uc(id) = label("uc-" + id)
#let _etichetta-req(codice) = label("req-" + codice)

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
    table.cell(breakable: false)[#metadata(r.codice)#_etichetta-req(r.codice)#r.codice],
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
  errore-di: (),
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
    [#metadata(r.codice)#link-req(r.codice)],
    _o-trattino(r.uc.map(link-uc), [, ]),
  )),
  [Tracciamento dai requisiti ai casi d'uso],
)


#let riepilogo-errori() = _tabella(
  (auto, 1fr, auto),
  ([Caso d'uso], [Condizione], [Richiamato da]),
  casi-uso.filter(c => c.at("errore-di", default: ()).len() > 0).map(c => (
    table.cell(breakable: false, link-uc(c.id)),
    table.cell(breakable: false, align: left, {
      set par(justify: false)
      c.at("trigger", default: c.titolo)
    }),
    table.cell(breakable: false, c.at("errore-di").map(link-uc).join(linebreak())),
  )),
  [Riepilogo dei casi d'uso di errore],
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
  for caso in casi-uso {
    for padre in caso.at("errore-di", default: ()) {
      assert(padre in ids, message: "UC_" + caso.id + " è indicato come errore di UC_" + padre + ", che non esiste")
    }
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
