
#import "/docs/5_Templates/documento.typ": *
#import "/docs/3_RTB/Documenti_interni/Glossario.typ": termini

#let gruppo = "ByteClub"
#let linkCapitolato = "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf"
#let linkLezioneAnalisi = "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf"
#let linkVerbaleEsterno = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/2_Candidatura/Verbali/Esterni/VE_2026-11-13.pdf"
#let linkNormeProgetto = "InserireLinkNormeProgetto"

#show: documento.with(
  titolo: "Analisi dei Requisiti",
  versione: "0.3.0",
  mostraInformazioni: true,
  mostraRegistro: true,
  stato: "Da Approvare",
  redazione: BG,
  verifica: LS,
  approvazione: "",
  proprietario: gruppo,
  uso: "Esterno",
  destinatari: gruppo + "\nErgon Informatica S.r.l.\nProf. Vardanega Tullio \nProf. Cardin Riccardo",
  indice: true,
  registroModifiche: (
    ("0.3.0", "2026-12-06", "Aggiunti requisiti funzionali desiderabili", EH, MMI),
    ("0.2.0", "2026-12-04", "Aggiunti requisiti funzionali obbligatori", EH, MMI),
    ("0.1.6", "2026-11-26", "Corretti errori e modificato il documento in base alle indicazioni ricevute dopo la verifica", BG, LS),
    ("0.1.5", "2026-11-24", "Modificato codice del documento per interagire con i termini tecnici presenti nel glossario", BG, LS),
    ("0.1.4", "2026-11-17", "Aggiunto paragrafo 2.2, 3; inizializzati paragrafi 2.3, 3.1, 3.2, 3.3, 3.4, 3.5", BG, LS),
    ("0.1.3", "2026-11-16", "Aggiunti indici tabelle e immagini", BG, LS),
    ("0.1.2", "2026-11-15", "Aggiunti paragrafi 1.5, 1.6, 2, 2.1", BG, LS),
    ("0.1.1", "2026-11-13", "Aggiunti paragrafi 1.1, 1.2, 1.3, 1.4", BG, LS),
    ("0.1.0", "2026-11-12", "Formattazione e divisione in paragrafi del documento", BG, LS),
  ),
  glossario: termini,
  tabelle:true,
  immagini:true,
)

/*
Per inserire e far indicizzare le immagini e le tabelle nel documento usa i seguenti blocchi di codice:
TABELLA
#figure(
  table(
    columns: (1fr, 1fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Intestazione 1]], [#strong[Intestazione 2]],
    [Valore 1], [Valore 2],
  ),
  caption: [Titolo della tabella]
) <nome_tabella>

IMMAGINE
#figure(
  image("percorso/immagine.formato", width: 60%),
  caption: [Titolo dell'immagine]
) \
*/

= Introduzione
== Glossario
Per tutti i termini tecnici, gli acronimi e le definizioni utilizzate nel documento si rimanda al #underline[@glossario].
Ogni parola presente nel @glossario viene segnata come segue: \
#align(center)[termine#super[G]]
== Scopo del documento
Il presente documento di "@analisi-dei-requisiti" definisce in modo formale, completo e strutturato i requisiti funzionali e non funzionali del sistema software *SmartDashboard*, da sviluppare nell'ambito del @progetto didattico del corso di Ingegneria del Software.
Descrive i casi d'uso principali del sistema, corredati da diagrammi @uml per visualizzare le interazioni tra attori e funzionalità.

Rappresenta il fondamento per le successive fasi di @progettazione, implementazione, testing e @validazione, garantendo l'allineamento del prodotto finale con le specifiche del @proponente *Ergon Informatica Srl* e con gli obiettivi delineati nel @capitolato C7.

I requisiti identificati sono classificati secondo le seguenti priorità:
- *Obbligatori*: essenziali per il funzionamento minimo del sistema e irrinunciabili per il @proponente;
- *Desiderabili*: non critici, ma in grado di apportare un valore aggiunto significativo all'utente finale;
- *Opzionali*: implementabili in fasi successive o in estensioni future.

Il documento è redatto dal gruppo "*ByteClub*" ed è destinato a:
- il *@proponente* (Ergon Informatica S.r.l.), per la @verifica della corretta interpretazione delle richieste;
- il *team di @sviluppo* come linea guida per la @progettazione architetturale e la codifica;
- il *team di @verifica* per la definizione delle strategie di test e validazione.

Il documento è inoltre destinato ad altre figure professionali coinvolte nello @sviluppo, quali Amministratori e @responsabile di Progetto, per consentire loro di acquisire una piena comprensione delle specifiche di Sistema.

== Prospettiva del prodotto
SmartDashboard si propone come una piattaforma intelligente e multimodale per la visualizzazione e l'analisi dei dati aziendali, permettendo agli utenti di monitorare le performance del business in tempo reale.
Il sistema è progettato secondo un'architettura modulare e scalabile, in grado di integrare modelli avanzati di @intelligenza-artificiale (@llm) e di adattarsi a volumi elevati di dati mantenendo fluidità nelle prestazioni.

== Funzioni del prodotto
Il sistema dovrà offrire le seguenti @funzionalita principali:
- *Costruzione self-service delle @dashboard*: l'utente potrà creare e personalizzare le proprie @dashboard in modo intuitivo tramite un'interfaccia @drag-and-drop, selezionando e ridimensionando i @widget secondo le proprie esigenze. Avrà inoltre la possibilità di salvare le @dashboard per un utilizzo futuro;
- *Libreria di @widget*: il sistema fornirà una vasta gamma di @widget predefiniti:
  - Grafici (a barre, a torta e a linee);
  - Tabelle (normali e @tabelle-pivot);
  - Mappe geografiche; 
  - @schede-kpi:cap;
  - @indicatori-a-quadrante:cap (@gauge);
- *Filtraggio*: il sistema dovrà consentire agli utenti di filtrare i dati visualizzati nelle @dashboard, facilitando l'analisi e la comprensione delle informazioni.
- *Personalizzazione e usabilità*: sono previsti temi chiaro/scuro, un'@interfaccia-responsive e tempi di caricamento dei dati contenuti.
- *Esportazione dei dati*: il sistema dovrà consentire l'esportazione dei dati visualizzati in formati standard (@pdf, @excel) per la condivisione.
- *Gestione utenti e persistenza*: il sistema dovrà supportare la gestione degli utenti, con @autenticazione e @autorizzazione basata su ruoli, e garantire la persistenza dei dati attraverso un @database sicuro e affidabile. Le configurazioni delle @dashboard e le preferenze degli utenti sono salvate lato @server e associate al singolo utente.
- *Assistente AI*: il sistema dovrà integrare un assistente virtuale basato su modelli di @llm per affiancare gli utenti per:
  - la creazione delle @dashboard, facendo da assistente designer;
  - la comprensione dei dati, spiegando le visualizzazioni e gli indicatori;
  - l'ottimizzazione delle analisi, creando insight automatizzati.
- *Esportazione delle @dashboard*: il sistema dovrà consentire agli utenti di esportare le proprie @dashboard in formati standard (@pdf, @excel).

I requisiti obbligatori sono stati definiti in accordo con le indicazioni del @proponente e con quanto emerso dai colloqui preliminari.

== Caratteristiche dell'utente
Il sistema si rivolge a utenti aziendali con competenze di base nell'uso di strumenti informatici e nella lettura di dati. In particolare:
- *Dipendente*: utilizzatore della @dashboard per l'analisi e la visualizzazione dei dati aziendali.
- *@amministratore:cap*: gestisce gli utenti e i relativi permessi; crea delle @dashboard aziendali.
- *@amministratore:cap di gestione*: crea altri utenti, ne imposta i ruoli e gli abilita o disabilita le autorizzazioni; ha accesso alle impostazioni generali della piattaforma (configurazione @api).
Ogni ruolo eredita i permessi e le funzionalità del ruolo precedente, con l'aggiunta di privilegi specifici.\
Gli utenti dovranno essere in grado di interagire con l'interfaccia del sistema, comprendere le visualizzazioni dei dati e utilizzare le funzionalità di filtraggio e personalizzazione delle @dashboard.
== Riferimenti
=== Riferimenti normativi
- #link(linkNormeProgetto)[#underline[@norme-di-progetto:cap]]. Ultima consultazione: 2026-xx-yy.
- #link(linkCapitolato)[#underline[@capitolato:cap] C7 - Ergon Informatica S.r.l. - SmartDashboard]. Ultima consultazione: 2026-11-13.
=== Riferimenti informativi
- #link(linkVerbaleEsterno)[#underline[Verbale esterno del 2026-11-13]]. Ultima consultazione: 2026-11-13.
- #link(linkLezioneAnalisi)[#underline[Lezione del prof. Tullio sull'@analisi-dei-requisiti]]. Ultima consultazione: 2026-11-15.
- #underline[@glossario:cap]. Ultima consultazione: 2026-11-13.
= Casi d'uso
== Descrizione associata al caso d'uso
Ogni @caso-d-uso si  compone di tutte le informazioni presenti nella seguente
tabella, salvo i casi in cui uno specifico campo non risulti rilevante.
#figure(
  table(
    columns: (0.3fr, 1fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Campo]], [#strong[Descrizione]],
    [Grafico @uml], [Rappresenta lo scenario del @caso-d-uso in oggetto.],
    [@attore:cap primario], [Rappresenta coloro che interagiscono in quel sistema, senza il controllo da parte del sistema.],
    [@attore:cap secondario], [Rappresenta coloro che che il sistema contatta o utilizza per completare il @caso-d-uso, oppure che riceve notifiche/dati in risposta all'azione avviata dall'@attore primario.],
    [Scenario principale], [La sequenza ragionevole delle operazioni che l’@attore deve effettuare per portare a compimento lo scenario.],
    [Precondizioni], [Lista di elementi necessari per far sì che l’@attore possa soddisfare il @caso-d-uso in oggetto.],
    [Postcondizioni], [Lista di elementi che descrive le modifiche effettuate internamente dopo il corretto avvenimento dello scenario principale.],
    [Scenario alternativo], [Rappresenta un comportamento valido ma non principale, che devia dal flusso base a causa di errori.],
    [Inclusioni], [Ulteriori Casi d’Uso che l’@attore deve compiere per portare a termine lo scenario.],
    [Estensioni], [Relazione che aggiunge comportamento opzionale o alternativo a un caso d’uso completo, attivata solo al verificarsi di una condizione specifica.],
    [Specializzazioni], [Rappresentazioni di varianti del caso d’uso generale, sono tra loro mutualmente esclusive. Non impongono un percorso di esecuzione obbligatorio.],
    [Trigger], [Evento o @funzionalita che avvia il @caso-d-uso.],
  ),
  caption: [Campi dei casi d'uso e loro descrizione]
) <DescrizioneCasoUso>
#pagebreak()
== Attori
#figure(
  image("Assets/attori.svg", width: 30%),
  caption: [Attori principali del sistema SmartDashboard]
) \
#figure(
  table(
    columns: (0.4fr, 1fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Attore]], [#strong[Descrizione]],
    [Utente non autenticato], [Accede alla piattaforma senza aver effettuato l'autenticazione e può utilizzare le funzionalità pubbliche, come l'accesso al sistema.],
    [Utente autenticato], [Accede al sistema per visualizzare le @dashboard per cui possiede i permessi, consultare i dati ed effettuare richieste all'assistente AI.],
    [@amministratore:cap], [Oltre alle funzionalità dell'utente autenticato, crea nuove @dashboard e assegna agli utenti i relativi permessi di visualizzazione.],
    [@amministratore:cap di gestione], [Oltre alle funzionalità dell'utente amministratore, crea e gestisce gli altri utenti, ne modifica i ruoli, abilita o disabilita funzionalità e accede alle impostazioni generali della piattaforma, comprese le configurazioni delle @api degli LLM e gli eventuali limiti di utilizzo.],
  ),
  caption: [Descrizione attori]
) <Attori>
#pagebreak()

== Lista casi d'uso
=== UC_01: Autenticazione con username e password <uc-login>

#figure(
  image("Assets/autenticazione.svg", width: 100%),
  caption: [Casi d'uso relativi all'autenticazione],
) <fig-autenticazione>

*Attore primario:* Utente.

*Precondizioni:* L'utente dispone di un account e non ha ancora effettuato
l'accesso al sistema.

*Trigger:* L'utente richiede di accedere a SmartDashboard.

*Scenario principale:*
+ L'utente inserisce il proprio username e la propria password.
+ L'utente conferma la richiesta di accesso.
+ Il sistema riconosce le credenziali e consente all'utente di accedere
  alle funzionalità previste dal suo ruolo.

*Postcondizioni:* L'autenticazione è avvenuta correttamente e l'utente
ha accesso alle funzionalità associate al proprio ruolo.

*Estensioni:*
- Se le credenziali inserite non sono valide, l'utente visualizza
  un messaggio di errore (si veda @uc-errore-login).
- Se l'utente accede per la prima volta con le credenziali fornite
  dall'amministratore di gestione, il sistema richiede la modifica
  della password prima di consentire l'accesso alle funzionalità
  del ruolo (si veda @uc-password-iniziale).

=== UC_02: Visualizzazione dell'errore di autenticazione <uc-errore-login>

*Attore primario:* Utente.

*Precondizioni:* L'utente ha inviato una richiesta di accesso
con username e password.

*Trigger:* Il sistema rileva che le credenziali inserite non sono valide.

*Scenario principale:*
+ Il sistema mostra un messaggio che informa l'utente che le credenziali
  inserite non sono valide.
+ L'utente visualizza il messaggio nella schermata di accesso.

*Postcondizioni:* L'utente rimane non autenticato e può effettuare
un nuovo tentativo di accesso.

=== UC_03: Modifica della password al primo accesso <uc-password-iniziale>

*Attore primario:* Utente.

*Precondizioni:* L'utente sta effettuando il primo accesso e il sistema
ha riconosciuto le credenziali fornite dall'amministratore di gestione.

*Trigger:* Il sistema richiede all'utente di sostituire la password iniziale.

*Scenario principale:*
+ L'utente inserisce una nuova password.
+ L'utente invia la richiesta di modifica.
+ Il sistema registra la nuova password in sostituzione di quella iniziale.

*Postcondizioni:* La password iniziale è stata sostituita.
Per gli accessi successivi, l'utente utilizza la nuova password.
#pagebreak()

= Requisiti
Vengono ora descritti i requisiti individuati dal gruppo ByteClub.\ I requisiti vengono classificati in:
- *Funzionali*: requisiti che individuano ciò che il sistema deve presentare per soddisfare l’aspettativa.
- *Qualità*: requisiti che individuano la qualità del @progetto realizzato.
- *Vincolo*: requisiti che individuano le restrizioni del sistema, come ad esempio l’utilizzo di determinate tecnologie e di specifiche caratteristiche tecniche.
Per chiarimenti sulla nomenclatura utilizzata si rimanda al documento #link(linkNormeProgetto)[#underline[@norme-di-progetto]].

== Requisiti funzionali
=== Requisiti funzionali obbligatori
==== RFOB1 Gestione dei dati
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB1.1], [Il sistema deve consentire l'acquisizione dei dati provenienti dal gestionale aziendale (ERP).], [Capitolato],
    [RFOB1.2], [Il sistema deve consentire la memorizzazione dei dati grezzi in un archivio dedicato (Raw Data Store).], [Capitolato],
    [RFOB1.3], [Il sistema deve consentire la trasformazione e la pulizia dei dati acquisiti.], [],
    [RFOB1.4], [Il sistema deve consentire il consolidamento dei dati in un Data Warehouse.], [],
    [RFOB1.5], [Il sistema deve organizzare i dati secondo un modello dimensionale adatto alle interrogazioni analitiche.], [],
  ),
  caption: [RFOB1 - Gestione dei dati]
) <RequisitiFunzionaliObbligatori>
==== RFOB2 Autenticazione e gestione utenti
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB2.1], [Il sistema deve consentire agli utenti di autenticarsi.], [Capitolato],
    [RFOB2.2], [Il sistema deve consentire agli utenti autenticati di accedere alle proprie dashboard.], [Capitolato],
    [RFOB2.3], [Il sistema deve associare le configurazioni delle dashboard al rispettivo utente.], []
  ),
  caption: [RFOB2 – Autenticazione e gestione utenti]
) <RequisitiFunzionaliObbligatori>
==== RFOB3 Creazione e gestione delle dashboard
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB3.1], [Il sistema deve consentire agli utenti di creare dashboard personalizzate.], [],
    [RFOB3.2], [Il sistema deve consentire l'aggiunta di widget mediante un'interfaccia drag & drop.], [],
    [RFOB3.3], [Il sistema deve consentire il posizionamento e il ridimensionamento dei widget su una griglia.], [],
    [RFOB3.3], [Il sistema deve consentire la modifica delle dashboard esistenti.], [],
    [RFOB3.4], [Il sistema deve consentire il salvataggio delle configurazioni delle dashboard.], [],
    [RFOB3.5], [Il sistema deve consentire il recupero delle dashboard precedentemente salvate.], [],
  ),
  caption: [RFOB3 – Autenticazione e gestione utenti]
) <RequisitiFunzionaliObbligatori>
==== RFOB4 Gestione dei widget
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB4.1], [Il sistema deve consentire la creazione di grafici a barre.], [],
    [RFOB4.2], [Il sistema deve consentire la creazione di grafici a linee.], [],
    [RFOB4.3], [Il sistema deve consentire la creazione di grafici a torta.], [],
    [RFOB4.4], [Il sistema deve consentire la visualizzazione di indicatori KPI.], [],
    [RFOB4.5], [Il sistema deve consentire la creazione di indicatori a quadrante (gauge).], [],
    [RFOB4.6], [Il sistema deve consentire la visualizzazione dei dati mediante tabelle.], [],
    [RFOB4.7], [Il sistema deve consentire la visualizzazione dei dati mediante tabelle pivot.], [],
    [RFOB4.8], [Il sistema deve consentire la visualizzazione di mappe geografiche.], [],
    [RFOB4.9], [Il sistema deve consentire la configurazione dei widget in base ai dati da visualizzare.], []
  ),
  caption: [RFOB4 - Gestione dei widget]
) <RequisitiFunzionaliObbligatori>
==== RFOB5 Interazione con i dati
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB5.1], [Il sistema deve consentire l'applicazione di filtri trasversali alle dashboard.], [],
    [RFOB5.2], [Il sistema deve consentire il filtraggio dei dati per periodo temporale.], [],
    [RFOB5.3], [Il sistema deve consentire il filtraggio dei dati per area geografica.], [],
    [RFOB5.4], [Il sistema deve consentire il filtraggio dei dati per linea di prodotto.], [],
    [RFOB5.5], [Il sistema deve consentire il filtraggio dei dati per agente.], [],
    [RFOB5.6], [Il sistema deve consentire l'esplorazione interattiva dei dati a diversi livelli di dettaglio.], [],
  ),
  caption: [RFOB5 - Interazione con i dati]
) <RequisitiFunzionaliObbligatori>
==== RFOB6 Esportazione
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB6.1], [Il sistema deve consentire l'esportazione delle dashboard in formato PDF.], [],
    [RFOB6.2], [Il sistema deve consentire l'esportazione dei dati delle dashboard in formato Excel.], [],
  ),
  caption: [RFOB6 - Esportazione]
) <RequisitiFunzionaliObbligatori>
==== RFOB7 Assistente basato sull'intelligenza artificiale
#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFOB7.1], [Il sistema deve mettere a disposizione un assistente AI integrato nell'interfaccia della web application.], [],
    [RFOB7.2], [Il sistema deve consentire agli utenti di formulare richieste relative ai dati utilizzando il linguaggio naturale.], [],
    [RFOB7.3], [L'assistente AI deve interpretare le richieste dell'utente utilizzando il modello dei dati disponibile.], [],
    [RFOB7.4], [Il sistema deve consentire la generazione automatica di visualizzazioni a partire dalle richieste in linguaggio naturale.], [],
    [RFOB7.5], [Il sistema deve consentire all'assistente AI di individuare e proporre widget pertinenti alle richieste dell'utente.], [],
    [RFOB7.6], [Il sistema deve consentire all'assistente AI di suggerire modifiche e integrazioni alla dashboard corrente.], [],
    [RFOB7.7], [Il sistema deve consentire l'individuazione automatica di anomalie nei dati visualizzati.], [],
    [RFOB7.8], [Il sistema deve consentire l'individuazione di tendenze, stagionalità e scostamenti significativi.], [],
    [RFOB7.9], [Il sistema deve presentare gli insight individuati mediante brevi descrizioni testuali.], [],
    [RFOB7.10], [Il sistema deve consentire all'utente di richiedere spiegazioni relative a specifici grafici o indicatori @kpi.], [],
  ),
  caption: [RFOB7 - Assistente basato sull'intelligenza artificiale]
) <RequisitiFunzionaliObbligatori>

=== Requisiti funzionali desiderabili
#figure(
  table(
    columns: (0.4fr, 1fr, 0.4fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [Codice requisito], [Testo della descrizione], [Link al riferimento],
  ),
  caption: [Requisiti funzionali desiderabili]
) <RequisitiFunzionaliDesiderabili>
== Requisiti di qualità

=== Requisiti di qualità obbligatori

#figure(
  table(
    columns: (0.4fr, 1fr, 0.4fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],

    [RQ-01],
    [L’interfaccia web deve adattare la disposizione dei contenuti
    alle dimensioni dello schermo, mantenendo consultabili dashboard
    e tabelle su desktop e tablet.],
    [#link(linkCapitolato)[C7 §2.1],
     #link(linkVerbaleEsterno)[VE 13/11/2026, D18.3]],

    [RQ-02],
    [La piattaforma deve mantenere contenuti i tempi di caricamento
    delle dashboard anche per dataset di grandi dimensioni.],
    [#link(linkCapitolato)[C7 §2.1]],

    [RQ-03],
    [Il sistema deve verificare la coerenza delle risposte generate
    dall’assistente AI con i dati e i metadati utilizzati per
    rispondere alla richiesta.],
    [#link(linkCapitolato)[C7 §3]],

    [RQ-09],
    [Il sistema deve impedire a un utente autenticato di consultare
    o modificare una dashboard per la quale non dispone dei permessi,
    anche in caso di richiesta diretta tramite API.],
    [#link(linkCapitolato)[C7 §2.1], Analisi interna del gruppo],
  ),
  caption: [Requisiti di qualità obbligatori],
) <RequisitiQualitaObbligatori>

=== Requisiti di qualità desiderabili

#let fonteIssue104 = link(
  "https://github.com/ByteClubUnipd/Progetto-SWE/issues/104"
)[Issue 104]

#figure(
  table(
    columns: (0.4fr, 1fr, 0.4fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],

    [RQ-04],
    [Per dataset fino a 100.000 righe, il tempo trascorso tra la
    richiesta di elaborazione di una tabella pivot e la disponibilità
    del risultato deve essere inferiore a 2 secondi.],
    [#fonteIssue104],

    [RQ-05],
    [A parità di dati, filtri, raggruppamenti e funzione di
    aggregazione, i valori aggregati e i totali generali mostrati
    nelle diverse visualizzazioni devono corrispondere a quelli
    calcolati sui dati restituiti dalle API.],
    [#fonteIssue104],

    [RQ-06],
    [Per un’operazione eseguita sullo stesso dataset da più utenti
    contemporaneamente, il tempo di risposta deve rientrare nella
    soglia prevista per il carico di prova. Il numero di richieste
    simultanee e la soglia di latenza sono da concordare.],
    [#fonteIssue104],

    [RQ-07],
    [Per la selezione esportata, le intestazioni, i valori e le
    aggregazioni presenti nel file devono corrispondere a quelli
    della visualizzazione di origine al momento dell’esportazione,
    senza omissioni.],
    [#fonteIssue104,
     #link(linkVerbaleEsterno)[VE 13/11/2026, D18.4]],

    [RQ-08],
    [Al passaggio tra tema chiaro e tema scuro, tutti i widget devono
    adottare il tema selezionato senza richiedere il ricaricamento
    della pagina. Testi, etichette e valori devono rimanere leggibili
    in entrambi i temi.],
    [#fonteIssue104, #link(linkCapitolato)[C7 §2.1]],
  ),
  caption: [Requisiti di qualità desiderabili],
) <RequisitiQualitaDesiderabili>
== Requisiti di vincolo
=== Requisiti di vincolo obbligatori
#figure(
  table(
    columns: (0.4fr, 1fr, 0.4fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RV-01],
    [L’architettura deve mantenere la separazione logica tra i componenti
    che acquisiscono i dati, quelli che li elaborano per l’analisi
    e quelli che li presentano tramite l’applicazione web.],
    [#link(linkCapitolato)[C7 §2.2]],

    [RV-02],
    [L’assistente AI deve operare esclusivamente sui dati e sui metadati
    messi a disposizione dalla piattaforma.],
    [#link(linkCapitolato)[C7 §3]],

    [RV-03],
    [Le interrogazioni rivolte al livello dati non devono essere esposte
    direttamente al frontend.],
    [#link(linkCapitolato)[C7 §3]],

    [RV-04],
    [Il codice sorgente prodotto deve essere reso disponibile tramite
    un repository pubblico.],
    [#link(linkCapitolato)[C7 §5]],

    [RV-05],
    [La documentazione di progetto deve descrivere l’architettura e le
    tecnologie utilizzate, lo schema della base di dati, il modello
    dimensionale del data warehouse e il funzionamento della piattaforma,
    con particolare riferimento al layer di intelligenza artificiale.],
    [#link(linkCapitolato)[C7 §5]],
  ),
  caption: [Requisiti di vincolo obbligatori]
) <RequisitiVincoloObbligatori>
== Tracciamento dei casi d'uso e riepilogo
#figure(
  table(
    columns: (0.4fr, 1fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[@caso-d-uso:cap]], [#strong[Requisiti associati]],
    [Codice caso d'uso], [Codici dei requisiti associati al caso d'uso],
  ),
  caption: [Tracciamento dei casi d'uso e riepilogo dei requisiti]
) <TracciamentoCasiUso>
== Riepilogo dei requisiti
#figure(
    table(
      columns: (1fr, 1fr, 1fr, 1fr),
      fill: (col, row) => if row == 0 { rgb("e8e8e8") },
      [#strong[Tipologia]], [#strong[Obbligatori]], [#strong[Desiderabili]], [#strong[Opzionali]],
      [*Funzionali*], [x], [y], [z],
      [*Qualità*], [4], [5], [0],
      [*Vincolo*], [5], [0], [0],
    ),
    caption: [Riepilogo dei requisiti]
  ) <RiepilogoRequisiti>