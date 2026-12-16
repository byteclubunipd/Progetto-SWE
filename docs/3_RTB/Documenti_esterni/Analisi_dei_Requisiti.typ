
#import "/docs/5_Templates/documento.typ": *
#import "/docs/3_RTB/Documenti_interni/Glossario.typ": termini
#import "/docs/5_Templates/uml.typ": diagramma-uc, attore, caso-uso, associazione, estende, includi, generalizza, diagramma-attori

#let gruppo = "ByteClub"
#let linkCapitolato = "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf"
#let linkLezioneAnalisi = "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf"
#let linkVerbaleEsterno = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Esterni/VE_2026-11-13.pdf"
#let linkVerbaleErgon04 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/2_Candidatura/Verbali/Esterni/VE_2026-11-04.pdf"
#let linkNormeProgetto = "InserireLinkNormeProgetto"
#show: documento.with(
  titolo: "Analisi dei Requisiti",
  versione: "0.4.2",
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
    ("0.4.2", "2026-12-13", "Aggiornati il diagramma e gli scenari di autenticazione.", LS, MMI),
    ("0.4.1", "2026-12-11", "Rivisti i requisiti di vincolo e riclassificata la consegna del codice sorgente tra i requisiti di qualità. Aggiornata la tabella di riepilogo.", LS, MMI),
    ("0.4.0", "2026-12-11", "Aggiunti casi d'uso da 1 a 11", LS, MMI),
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
- *Utente autenticato*: utilizzatore della @dashboard per l'analisi e la visualizzazione dei dati aziendali.
- *@amministratore:cap*: gestisce gli utenti e i relativi permessi; crea delle @dashboard aziendali.
- *Amministratore di gestione*: crea altri utenti, ne imposta i ruoli e gli abilita o disabilita le autorizzazioni; ha accesso alle impostazioni generali della piattaforma (configurazione @api).
Ogni ruolo eredita i permessi e le funzionalità del ruolo precedente, con l'aggiunta di privilegi specifici.\
Gli utenti dovranno essere in grado di interagire con l'interfaccia del sistema, comprendere le visualizzazioni dei dati e utilizzare le funzionalità di filtraggio e personalizzazione delle @dashboard.
== Riferimenti
=== Riferimenti normativi
- #link(linkNormeProgetto)[#underline[@norme-di-progetto:cap]]. Ultima consultazione: 2026-xx-yy.
- #link(linkCapitolato)[#underline[@capitolato:cap] C7 - Ergon Informatica S.r.l. - SmartDashboard]. Ultima consultazione: 2026-11-13.
=== Riferimenti informativi
- #link(linkVerbaleEsterno)[#underline[Verbale esterno del 2026-11-13]]. Ultima consultazione: 2026-11-13.
- #link(linkVerbaleErgon04)[#underline[Verbale esterno del 2026-11-04]]. Ultima consultazione: 2026-12-13.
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
    [@attore:cap secondario], [Rappresenta coloro che il sistema contatta o utilizza per completare il @caso-d-uso, oppure che riceve notifiche/dati in risposta all'azione avviata dall'@attore primario.],
    [Scenario principale], [La sequenza ragionevole delle operazioni che l’@attore deve effettuare per portare a compimento lo scenario.],
    [Precondizioni], [Lista di elementi necessari per far sì che l’@attore possa soddisfare il @caso-d-uso in oggetto.],
    [Postcondizioni], [Lista di elementi che descrive le modifiche effettuate internamente dopo il corretto avvenimento dello scenario principale.],
    [Scenari alternativi],
    [Percorsi diversi dallo scenario principale che conducono
    alle medesime postcondizioni di successo.],

    [Scenari di errore],
    [Situazioni in cui il caso d'uso non raggiunge le postcondizioni
    di successo. Per ciascuna si indicano la condizione che la provoca,
    l'esito per l'attore e l'eventuale caso d'uso collegato.],    [Inclusioni], [Ulteriori Casi d’Uso che l’@attore deve compiere per portare a termine lo scenario.],
    [Estensioni], [Relazione che aggiunge comportamento opzionale o alternativo a un caso d’uso completo, attivata solo al verificarsi di una condizione specifica.],
    [Specializzazioni], [Rappresentazioni di varianti del caso d’uso generale, sono tra loro mutualmente esclusive. Non impongono un percorso di esecuzione obbligatorio.],
    [Trigger], [Evento o @funzionalita che avvia il @caso-d-uso.],
  ),
  caption: [Campi dei casi d'uso e loro descrizione]
) <DescrizioneCasoUso>
#pagebreak()
== Attori
#figure(
  diagramma-attori(
    attore((0, 0), [Utente non \ autenticato], <a-non-aut>),
    attore((1, 0), [Utente \ autenticato], <a-aut>),
    attore((1, 1), "Amministratore", <a-amm>),
    attore((1, 2), [Amministratore \ di gestione], <a-gest>),
    generalizza(<a-amm>, <a-aut>),
    generalizza(<a-gest>, <a-amm>),
  ),
  caption: [Attori principali del sistema SmartDashboard]
) \
#figure(
  table(
    columns: (0.4fr, 1fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Attore]], [#strong[Descrizione]],
    [Utente non autenticato], [Accede alla piattaforma senza aver effettuato l'autenticazione e può utilizzare le funzionalità pubbliche, come l'accesso al sistema.],
    [Utente autenticato], [Accede al sistema per visualizzare le @dashboard per cui possiede i permessi, consultare i dati, applicare filtri ed effettuare richieste all'assistente AI.],
    [@amministratore:cap], [Oltre alle funzionalità dell'utente autenticato, crea nuove @dashboard tramite interfaccia drag-and-drop o assistente AI e assegna agli utenti i relativi permessi di visualizzazione.],
    [@amministratore:cap di gestione], [Oltre alle funzionalità dell'utente amministratore, crea e gestisce gli altri utenti, ne modifica i ruoli, abilita o disabilita funzionalità e accede alle impostazioni generali della piattaforma, comprese le configurazioni delle @api degli LLM e gli eventuali limiti di utilizzo.],
  ),
  caption: [Descrizione attori]
) <Attori>
#pagebreak()

== Lista casi d'uso
=== UC_01: Autenticazione con username e password <uc-login>

#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc1>, <uc2>, <uc3>, <uc12>, <uc13>),
    titolo-pos: (1, -0.6),
    spazio: (30mm, 20mm),
    attore((0, 1.5), "Utente", <utente>),
    caso-uso((1, 0), "UC_02", [Visualizzazione dell'errore \ di autenticazione], <uc2>),
    caso-uso((1, 1), "UC_01", [Autenticazione con \ username e password], <uc1>),
    caso-uso((1, 2), "UC_12", [Modifica volontaria \ della password], <uc12>),
    caso-uso((1, 3), "UC_13", [Reimpostazione della \ password dimenticata], <uc13>),
    caso-uso((3, 1), "UC_03", [Modifica della password \ al primo accesso], <uc3>),
    associazione(<utente>, <uc2>),
    associazione(<utente>, <uc1>),
    associazione(<utente>, <uc12>),
    associazione(<utente>, <uc13>),
    estende(<uc3>, <uc1>, condizione: "primo accesso con credenziali iniziali valide"),
  ),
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

*Postcondizioni:* Al termine del login, l'utente dispone di una sessione
autenticata e può accedere alle funzionalità previste dal proprio ruolo.

*Scadenza della sessione:* Dopo un periodo di inattività, il sistema
termina la sessione. Per accedere nuovamente alle funzionalità riservate,
l'utente deve autenticarsi di nuovo.

*Scenari alternativi:*
- *Primo accesso con credenziali iniziali valide.* Il sistema richiede
  la modifica della password iniziale (si veda @uc-password-iniziale).
  Completata la modifica, l'utente accede alle funzionalità previste
  dal proprio ruolo.

*Scenari di errore:*
- *Credenziali non valide.* Il sistema segnala che l'autenticazione
  non è riuscita (si veda @uc-errore-login). L'utente rimane
  non autenticato e può effettuare un nuovo tentativo.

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

=== UC_04: Visualizzazione delle dashboard salvate <uc-visualizzazione-dashboard>

#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc4>, <uc5>, <uc6>, <uc7>),
    titolo-pos: (1, -0.7),
    spazio: (36mm, 15mm),
    attore((0, 0), [Utente \ autenticato], <utente-aut>),
    attore((0, 2), "Amministratore", <amministratore>),
    caso-uso((1, 0), "UC_04", [Visualizzazione delle \ dashboard salvate], <uc4>),
    caso-uso((1, 1), "UC_05", [Creazione e salvataggio \ di una dashboard], <uc5>),
    caso-uso((1, 2), "UC_06", [Modifica e salvataggio \ di una dashboard], <uc6>),
    caso-uso((1, 3), "UC_07", [Gestione dei permessi di \ visualizzazione delle dashboard], <uc7>),
    associazione(<utente-aut>, <uc4>),
    associazione(<amministratore>, <uc5>),
    associazione(<amministratore>, <uc6>),
    associazione(<amministratore>, <uc7>),
    generalizza(<amministratore>, <utente-aut>),
  ),
  caption: [Casi d'uso relativi alle dashboard],
) <fig-dashboard>

*Attore primario:* Utente autenticato.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e possiede i permessi necessari per visualizzare almeno una dashboard.

*Trigger:* L'utente richiede di visualizzare le dashboard disponibili.

*Scenario principale:*
+ L'utente accede alla sezione dedicata alle dashboard.
+ Il sistema recupera le dashboard associate all'utente e per le quali possiede i permessi di visualizzazione.
+ Il sistema mostra all'utente l'elenco delle dashboard disponibili.
+ L'utente seleziona una dashboard.
+ Il sistema recupera la configurazione salvata e mostra la dashboard selezionata.

*Postcondizioni:* L'utente visualizza una dashboard recuperata dalla persistenza del sistema.

*Estensioni:*
- Se l'utente non possiede dashboard accessibili, il sistema mostra un messaggio informativo.
- Se la dashboard selezionata non è più disponibile, il sistema segnala l'impossibilità di recuperarla.

=== UC_05: Creazione e salvataggio di una dashboard <uc-creazione-dashboard>

*Attore primario:* Utente amministratore.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per creare dashboard.

*Trigger:* L'utente richiede la creazione di una nuova dashboard.

*Scenario principale:*
+ L'utente avvia la creazione di una nuova dashboard.
+ L'utente definisce il nome e le caratteristiche della dashboard.
+ L'utente aggiunge e configura i widget desiderati.
+ L'utente organizza i widget all'interno della dashboard.
+ L'utente conferma il salvataggio.
+ Il sistema registra la dashboard e la relativa configurazione nella persistenza.

*Postcondizioni:* La nuova dashboard è stata salvata e risulta disponibile per le successive consultazioni.

*Estensioni:*
- Se i dati inseriti non sono validi, il sistema segnala gli errori e richiede la correzione.
- Se si verifica un errore durante il salvataggio, il sistema informa l'utente che la dashboard non è stata registrata correttamente.

=== UC_06: Modifica e salvataggio di una dashboard <uc-modifica-dashboard>

*Attore primario:* Utente amministratore.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per modificare la dashboard selezionata. La dashboard esiste nella persistenza.

*Trigger:* L'utente richiede la modifica di una dashboard esistente.

*Scenario principale:*
+ L'utente seleziona la dashboard da modificare.
+ Il sistema recupera la configurazione precedentemente salvata.
+ L'utente modifica le caratteristiche della dashboard, i widget o la loro disposizione.
+ L'utente conferma le modifiche.
+ Il sistema aggiorna la configurazione della dashboard nella persistenza.

*Postcondizioni:* La dashboard contiene la nuova configurazione, che risulta disponibile per le successive consultazioni.

*Estensioni:*
- Se la dashboard non è più disponibile, il sistema informa l'utente.
- Se si verifica un errore durante il salvataggio, il sistema segnala che le modifiche non sono state registrate.

=== UC_07: Gestione dei permessi di visualizzazione delle dashboard <uc-gestione-permessi-dashboard>

*Attore primario:* Utente amministratore.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire le autorizzazioni delle dashboard. Esistono almeno una dashboard e un utente registrato.

*Trigger:* L'utente richiede di modificare i permessi di visualizzazione di una dashboard.

*Scenario principale:*
+ L'utente seleziona la dashboard di cui desidera gestire i permessi.
+ Il sistema recupera gli utenti e i relativi permessi associati alla dashboard.
+ L'utente seleziona gli utenti a cui concedere o revocare il permesso di visualizzazione.
+ L'utente conferma le modifiche.
+ Il sistema aggiorna nella persistenza le associazioni tra utenti e dashboard.

*Postcondizioni:* I permessi di visualizzazione della dashboard risultano aggiornati e vengono applicati alle successive richieste di accesso.

*Estensioni:*
- Se uno degli utenti selezionati non esiste, il sistema segnala l'errore.
- Se si verifica un errore durante il salvataggio, il sistema informa l'utente che le modifiche non sono state registrate.

=== UC_08: Creazione di un nuovo utente <uc-creazione-utente>

#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc8>, <uc9>, <uc10>, <uc11>),
    titolo-pos: (1, -0.7),
    spazio: (36mm, 15mm),
    attore((0, 1.5), [Amministratore \ di gestione], <amm-gestione>),
    caso-uso((1, 0), "UC_08", [Creazione di un \ nuovo utente], <uc8>),
    caso-uso((1, 1), "UC_09", [Modifica dei dati e \ del ruolo di un utente], <uc9>),
    caso-uso((1, 2), "UC_10", [Gestione delle impostazioni \ generali della piattaforma], <uc10>),
    caso-uso((1, 3), "UC_11", [Abilitazione e disabilitazione \ delle funzionalità], <uc11>),
    associazione(<amm-gestione>, <uc8>),
    associazione(<amm-gestione>, <uc9>),
    associazione(<amm-gestione>, <uc10>),
    associazione(<amm-gestione>, <uc11>),
  ),
  caption: [Casi d'uso relativi alla gestione degli utenti e della piattaforma],
) <fig-gestione-utenti>

*Attore primario:* Utente amministratore di gestione.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per creare nuovi utenti.

*Trigger:* L'utente amministratore di gestione richiede la registrazione di un nuovo utente.

*Scenario principale:*
+ L'utente amministratore di gestione accede alla sezione di gestione degli utenti.
+ Inserisce le informazioni richieste per il nuovo account.
+ Seleziona il ruolo da assegnare al nuovo utente.
+ Conferma la creazione dell'account.
+ Il sistema registra le informazioni dell'utente e il ruolo assegnato nella persistenza.
+ Il sistema conferma l'avvenuta creazione dell'account.

*Postcondizioni:* Il nuovo utente è registrato nella piattaforma e dispone del ruolo assegnato.

*Estensioni:*
- Se le informazioni inserite non sono valide, il sistema segnala gli errori.
- Se esiste già un account con lo stesso username, il sistema impedisce la registrazione e informa l'amministratore.
- Se si verifica un errore durante il salvataggio, il sistema segnala che l'account non è stato creato.

=== UC_09: Modifica dei dati e del ruolo di un utente <uc-modifica-utente>

*Attore primario:* Utente amministratore di gestione.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire gli account. L'utente da modificare è registrato nella piattaforma.

*Trigger:* L'utente amministratore di gestione richiede la modifica delle informazioni o del ruolo di un account.

*Scenario principale:*
+ L'utente amministratore di gestione seleziona l'account da modificare.
+ Il sistema recupera le informazioni associate all'account.
+ L'utente amministratore di gestione modifica i dati o il ruolo assegnato.
+ Conferma le modifiche.
+ Il sistema aggiorna le informazioni dell'account nella persistenza.

*Postcondizioni:* Le informazioni e il ruolo dell'utente risultano aggiornati nella piattaforma.

*Estensioni:*
- Se l'account selezionato non esiste, il sistema segnala l'impossibilità di effettuare la modifica.
- Se i dati inseriti non sono validi, il sistema richiede la loro correzione.
- Se si verifica un errore durante il salvataggio, il sistema informa l'amministratore che le modifiche non sono state registrate.

=== UC_10: Gestione delle impostazioni generali della piattaforma <uc-gestione-impostazioni>

*Attore primario:* Utente amministratore di gestione.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per accedere alle impostazioni generali.

*Trigger:* L'utente amministratore di gestione richiede di visualizzare o modificare le impostazioni della piattaforma.

*Scenario principale:*
+ L'utente amministratore di gestione accede alla sezione delle impostazioni generali.
+ Il sistema recupera le configurazioni attualmente salvate.
+ L'utente modifica le impostazioni desiderate, comprese le configurazioni delle API degli LLM e gli eventuali limiti di utilizzo.
+ L'utente conferma le modifiche.
+ Il sistema verifica la validità delle configurazioni inserite.
+ Il sistema registra le nuove impostazioni nella persistenza.

*Postcondizioni:* Le impostazioni generali della piattaforma risultano aggiornate.

*Estensioni:*
- Se le configurazioni inserite non sono valide, il sistema segnala gli errori e richiede la correzione.
- Se si verifica un errore durante il salvataggio, il sistema informa l'utente che le modifiche non sono state registrate.

=== UC_11: Abilitazione e disabilitazione delle funzionalità <uc-gestione-funzionalita>

*Attore primario:* Utente amministratore di gestione.

*Precondizioni:* L'utente ha effettuato l'accesso al sistema e dispone dei permessi necessari per gestire le funzionalità della piattaforma.

*Trigger:* L'utente amministratore di gestione richiede di abilitare o disabilitare una funzionalità.

*Scenario principale:*
+ L'utente amministratore di gestione accede alla sezione di gestione delle funzionalità.
+ Il sistema recupera lo stato delle funzionalità attualmente disponibili.
+ L'utente seleziona la funzionalità da modificare.
+ L'utente ne modifica lo stato, abilitandola o disabilitandola.
+ L'utente conferma la modifica.
+ Il sistema aggiorna lo stato della funzionalità nella persistenza.

*Postcondizioni:* Lo stato della funzionalità risulta aggiornato e viene applicato dalla piattaforma.

*Estensioni:*
- Se la funzionalità selezionata non è disponibile, il sistema segnala l'impossibilità di modificarne lo stato.
- Se si verifica un errore durante il salvataggio, il sistema informa l'utente che la modifica non è stata registrata.

=== UC_12: Modifica volontaria della password <uc-modifica-password>

*Attore primario:* Utente.

*Precondizioni:* L'utente ha una sessione autenticata attiva.

*Trigger:* L'utente richiede di modificare la propria password.

*Scenario principale:*
+ L'utente accede alla funzione di modifica della password.
+ L'utente inserisce la nuova password e invia la richiesta.
+ Il sistema aggiorna la password e comunica l'esito all'utente.

*Postcondizioni:* Per gli accessi successivi è valida la nuova
password. La password precedente non consente più l'accesso.

=== UC_13: Reimpostazione della password dimenticata <uc-password-dimenticata>

*Attore primario:* Utente.

*Precondizioni:* L'utente dispone di un account e non ricorda
la password necessaria per accedere.

*Trigger:* L'utente necessita di recuperare l'accesso al proprio account
a causa della password dimenticata.

*Scenario principale:*
+ Viene avviata la procedura di reimpostazione della password
  (chi la avvia e la esegue è da chiarire con la proponente).
+ Viene verificata l'identità dell'utente (le modalità di verifica
  sono da chiarire con la proponente).
+ Viene impostata una nuova password (i passaggi richiesti
  sono da chiarire con la proponente).
+ Il sistema registra la nuova password in sostituzione di quella dimenticata.

*Postcondizioni:* L'utente può autenticarsi con la nuova password.
#pagebreak()

= Requisiti
Vengono ora descritti i requisiti individuati dal gruppo ByteClub.\ I requisiti vengono classificati in:
- *Funzionali*: requisiti che individuano ciò che il sistema deve presentare per soddisfare l’aspettativa.
- *Qualità*: requisiti che individuano la qualità del @progetto realizzato.
- *Prestazionali*: requisiti che specificano il comportamento atteso
  del sistema in termini misurabili, come i tempi di elaborazione
  e di risposta al variare del carico.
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
  ),
  caption: [RFOB7 - Assistente basato sull'intelligenza artificiale]
) <RequisitiFunzionaliObbligatori>

=== Requisiti Funzionali Desiderabili

#figure(
  table(
    columns: (0.2fr, 1fr, 0.3fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],
    [RFDE1], [Il sistema dovrebbe consentire all'assistente AI di individuare e proporre widget pertinenti alle richieste dell'utente.], [],
    [RFDE2], [Il sistema dovrebbe consentire all'assistente AI di suggerire modifiche e integrazioni alla dashboard corrente.], [],
    [RFDE3], [Il sistema dovrebbe consentire l'individuazione automatica di anomalie nei dati visualizzati.], [],
    [RFDE4], [Il sistema dovrebbe consentire l'individuazione di tendenze, stagionalità e scostamenti significativi.], [],
    [RFDE5], [Il sistema dovrebbe presentare gli insight individuati mediante brevi descrizioni testuali.], [],
    [RFDE6], [Il sistema dovrebbe consentire all'utente di richiedere spiegazioni relative a specifici grafici o indicatori @kpi.], [],
  ),
  caption: [RFD7 - Assistente basato sull'intelligenza artificiale]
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

    [RQ-03],
    [Le risposte generate dall’assistente AI devono essere coerenti
    con i dati e i metadati pertinenti alla richiesta dell’utente.],
    [#link(linkCapitolato)[C7 §3],
     #link(linkVerbaleErgon04)[VE 04/11/2026, §3.3]],

    [RQ-09],
    [Il sistema deve impedire a un utente autenticato di consultare
    o modificare una dashboard per la quale non dispone dei permessi,
    anche in caso di richiesta diretta tramite API.],
    [#link(linkCapitolato)[C7 §2.1],
     #link(linkVerbaleErgon04)[VE 04/11/2026, §3.4],
     Analisi interna del gruppo],

    [RQ-10],
    [La documentazione di progetto deve descrivere l’architettura e le
    tecnologie utilizzate, lo schema della base di dati, il modello
    dimensionale del data warehouse e il funzionamento della piattaforma,
    con particolare riferimento al layer di intelligenza artificiale.],
    [#link(linkCapitolato)[C7 §5]],

    [RQ-11],
    [Il codice sorgente prodotto deve essere reso disponibile
    tramite un repository pubblico.],
    [#link(linkCapitolato)[C7 §5]],

    [RQ-12],
    [Il gruppo deve verificare le risposte dell’assistente AI mediante
    una suite di test empirici che associ a ciascuna richiesta di prova
    una risposta attesa con cui confrontare il risultato ottenuto.],
    [#link(linkVerbaleErgon04)[VE 04/11/2026, §3.3]],

    [RQ-13],
    [Le attività di progetto devono essere svolte secondo le procedure
    definite nelle Norme di Progetto del gruppo ByteClub.],
    [Norme di Progetto, decisione interna del gruppo],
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


    [RQ-05],
    [A parità di dati, filtri, raggruppamenti e funzione di
    aggregazione, i valori aggregati e i totali generali mostrati
    nelle diverse visualizzazioni devono corrispondere a quelli
    calcolati sui dati restituiti dalle API.],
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
== Requisiti prestazionali

=== Requisiti prestazionali obbligatori

#figure(
  table(
    columns: (0.4fr, 1fr, 0.4fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],

    [RQ-02],
    [La piattaforma deve mantenere contenuti i tempi di caricamento
    delle dashboard anche per dataset di grandi dimensioni.
    Il volume di riferimento e il tempo massimo di caricamento
    sono da concordare con la proponente.],
    [#link(linkCapitolato)[C7 §2.1]],
  ),
  caption: [Requisiti prestazionali obbligatori],
) <RequisitiPrestazionaliObbligatori>

=== Requisiti prestazionali desiderabili

#figure(
  table(
    columns: (0.4fr, 1fr, 0.4fr),
    fill: (col, row) => if row == 0 { rgb("e8e8e8") },
    [#strong[Codice]], [#strong[Descrizione]], [#strong[Fonti]],

    [RQ-04],
    [Per dataset fino a 100.000 righe, il tempo trascorso tra la
    richiesta di elaborazione di una tabella pivot e la disponibilità
    del risultato deve essere inferiore a 2 secondi. Per dataset
    più grandi, il tempo accettabile è da concordare con la proponente.],
    [#fonteIssue104],

    [RQ-06],
    [Il tempo di risposta a richieste simultanee deve rispettare
    la soglia prevista per il carico di prova. Il numero di richieste
    concorrenti, l’operazione di riferimento e la soglia di latenza
    sono da concordare con la proponente.],
    [#fonteIssue104],
  ),
  caption: [Requisiti prestazionali desiderabili],
) <RequisitiPrestazionaliDesiderabili>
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
      [*Qualità*], [7], [3], [0],
      [*Vincolo*], [3], [0], [0],
      [*Prestazionali*], [1], [2], [0],
    ),
    caption: [Riepilogo dei requisiti]
  ) <RiepilogoRequisiti>