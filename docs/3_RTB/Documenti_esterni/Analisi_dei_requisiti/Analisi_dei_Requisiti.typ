
#import "/docs/5_Templates/documento.typ": *
#import "/docs/5_Templates/base.typ": riempimentoTabella
#import "/docs/3_RTB/Documenti_interni/Glossario.typ": termini
#import "/docs/5_Templates/uml.typ": diagramma-uc, attore, caso-uso, associazione, estende, includi, generalizza, diagramma-attori, diagramma-generale-uc, diagramma-attivita, nodo-iniziale, nodo-finale, azione, decisione, flusso

// Requisiti e casi d'uso (dati e funzioni che li impaginano) stanno nel file importato qui sotto.
// Per aggiungere o modificare un requisito o un caso d'uso si interviene solo lì.
#import "_requisiti_e_casi_duso.typ": casi-uso, linkCapitolato, linkVerbaleEsterno, linkVerbaleErgon04, lista-casi-uso, tabelle-requisiti, matrice-uc-requisiti, matrice-requisiti-uc, riepilogo-requisiti

#let gruppo = "ByteClub"
#let linkLezioneAnalisi = "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf"
#let linkVerbaleErgon1412 = "https://byteclubunipd.github.io/Progetto-SWE/docs/6_Output/3_RTB/Verbali/Esterni/VE_2026-12-14.pdf"
#let linkNormeProgetto = "InserireLinkNormeProgetto"
// Sta prima del template perché l'indice viene generato lì: lo fa rientrare in una pagina.
#show outline: set text(size: 8.7pt)
#show: documento.with(
  titolo: "Analisi dei Requisiti",
  versione: "0.6.0",
  mostraInformazioni: true,
  mostraRegistro: true,
  stato: "Da Approvare",
  redazione: (BG,EH,LS,RP,MMO),
  verifica: (LS,MMI),
  approvazione: "",
  proprietario: gruppo,
  uso: "Esterno",
  destinatari: gruppo + "\nErgon Informatica S.r.l.\nProf. Vardanega Tullio \nProf. Cardin Riccardo",
  indice: true,
  registroModifiche: (
    ("0.6.0", "2026-12-17", "Aggiunti i casi d'uso da UC_12 a UC_16 e aggiornati di conseguenza UC_01, UC_04 e UC_07.", MMO, BG),
    ("0.5.2", "2026-12-17", "Rivisti i casi d'uso esistenti. Aggiunto il verbale esterno del 2026-12-14 tra i riferimenti.", MMO, BG),
    ("0.5.1", "2026-12-16", "Aggiunti obiettivi del prodotto e piattaforma di esecuzione.", RP, BG),
    ("0.5.0", "2026-12-16", "Modifica template con generazione automatica di tabelle, tracciamento e riepilogo.", RP, BG),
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

// Le tabelle lunghe continuano sulla pagina successiva invece di lasciare una pagina semivuota.
#show figure.where(kind: table): set block(breakable: true)

/*
Per inserire e far indicizzare le immagini e le tabelle nel documento usa i seguenti blocchi di codice:
TABELLA
#figure(
  table(
    columns: (1fr, 1fr),
    fill: riempimentoTabella,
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

== Obiettivi del prodotto
Con la realizzazione di SmartDashboard il gruppo si pone i seguenti obiettivi, in linea con quanto definito nel @piano-di-progetto:cap:
- fornire una pipeline dati riproducibile e verificabile, dall'acquisizione dei dati dal gestionale aziendale (@erp) fino al loro consolidamento nel @data-warehouse;
- rendere consultabili indicatori e visualizzazioni tramite un'interfaccia web, permettendo di costruire le @dashboard in modalità self-service;
- integrare le componenti del sistema mediante contratti @api documentati;
- supportare l'interrogazione e l'interpretazione dei dati tramite un layer di @intelligenza-artificiale, nel rispetto dei vincoli di sicurezza e tracciabilità;
- validare tecnologie, prestazioni, qualità dei dati e risposte del layer AI attraverso un @poc e successive evoluzioni incrementali;
- consegnare un @mvp verificato, documentato e coerente con i requisiti concordati con il @proponente.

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
== Piattaforma di esecuzione
SmartDashboard è un'applicazione web, composta da un @frontend eseguito nel browser dell'utente e da un @backend che espone le @api e gestisce l'accesso ai dati. La seguente tabella riporta l'ambiente di esecuzione previsto, distinguendo quanto è stato richiesto da quanto è stato solo consigliato dal @proponente.
#figure(
  table(
    columns: (0.35fr, 1fr, 0.4fr),
    fill: riempimentoTabella,
    table.header([#strong[Ambito]], [#strong[Indicazione]], [#strong[Fonte]]),
    [Dispositivi], [Desktop e tablet, su cui dashboard e tabelle devono restare consultabili. La versione mobile è desiderabile e orientata alla consultazione sintetica degli indicatori.], [#link(linkVerbaleEsterno)[VE 13/11/2026, D18.3]],
    [@frontend:cap], [Nessun vincolo specifico sulla libreria dei componenti dell'interfaccia.], [#link(linkVerbaleEsterno)[VE 13/11/2026, D18.5]],
    [@backend:cap], [Consigliato Python, preferibilmente con il framework FastAPI.], [#link(linkVerbaleEsterno)[VE 13/11/2026, D18.6]],
    [Base di dati], [Suggerito DuckDB; il suo utilizzo non è obbligatorio.], [#link(linkVerbaleErgon04)[VE 04/11/2026]],
    [Servizi AI], [@api:cap di modelli @llm, con credenziali e credito forniti dal @proponente.], [#link(linkVerbaleErgon04)[VE 04/11/2026]],
    [Rilascio], [Preferibilmente containerizzato tramite @docker.], [#link(linkVerbaleEsterno)[VE 13/11/2026, D18.1]],
    [Browser supportati], [Browser e versioni minime sono da concordare con il @proponente.], [---],
  ),
  caption: [Piattaforma di esecuzione],
) <PiattaformaEsecuzione>

== Riferimenti
=== Riferimenti normativi
- #link(linkNormeProgetto)[#underline[@norme-di-progetto:cap]]. Ultima consultazione: 2026-xx-yy.
- #link(linkCapitolato)[#underline[@capitolato:cap] C7 - Ergon Informatica S.r.l. - SmartDashboard]. Ultima consultazione: 2026-11-13.
=== Riferimenti informativi
- #link(linkVerbaleEsterno)[#underline[Verbale esterno del 2026-11-13]]. Ultima consultazione: 2026-11-13.
- #link(linkVerbaleErgon04)[#underline[Verbale esterno del 2026-11-04]]. Ultima consultazione: 2026-12-13.
- #link(linkVerbaleErgon1412)[#underline[Verbale esterno del 2026-12-14]]. Ultima consultazione: 2026-12-17.
- #link(linkLezioneAnalisi)[#underline[Lezione del prof. Tullio sull'@analisi-dei-requisiti]]. Ultima consultazione: 2026-11-15.
- #underline[@glossario:cap]. Ultima consultazione: 2026-11-13.
= Casi d'uso
== Descrizione associata al caso d'uso
Ogni @caso-d-uso si  compone di tutte le informazioni presenti nella seguente
tabella, salvo i casi in cui uno specifico campo non risulti rilevante.
#figure(
  table(
    columns: (0.3fr, 1fr),
    fill: riempimentoTabella,
    table.header([#strong[Campo]], [#strong[Descrizione]]),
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
    [Generalizzazioni], [Rappresentazioni di varianti del caso d’uso generale, sono tra loro mutualmente esclusive. Non impongono un percorso di esecuzione obbligatorio.],
    [Trigger], [Evento o @funzionalita che avvia il @caso-d-uso.],
  ),
  caption: [Campi dei casi d'uso e loro descrizione]
) <DescrizioneCasoUso>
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
    fill: riempimentoTabella,
    table.header([#strong[Attore]], [#strong[Descrizione]]),
    [Utente non autenticato], [Accede alla piattaforma senza aver effettuato l'autenticazione e può utilizzare le funzionalità pubbliche, come l'accesso al sistema.],
    [Utente autenticato], [Accede al sistema per visualizzare le @dashboard per cui possiede i permessi, consultare i dati, applicare filtri ed effettuare richieste all'assistente AI.],
    [@amministratore:cap], [Oltre alle funzionalità dell'utente autenticato, crea nuove @dashboard tramite interfaccia drag-and-drop o assistente AI e assegna agli utenti i relativi permessi di visualizzazione.],
    [@amministratore:cap di gestione], [Oltre alle funzionalità dell'utente amministratore, crea e gestisce gli altri utenti, ne modifica i ruoli, abilita o disabilita funzionalità e accede alle impostazioni generali della piattaforma, comprese le configurazioni delle @api degli LLM e gli eventuali limiti di utilizzo.],
  ),
  caption: [Descrizione attori]
) <Attori>
== Lista casi d'uso
#lista-casi-uso(diagrammi: (
  "01": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc1>, <uc2>, <uc3>, <uc12>, <uc13>),
    spazio: (30mm, 19mm),
    attore((0, 1.95), [Utente non \ autenticato], <utente-non-aut>),
    attore((0, 4), [Utente \ autenticato], <utente-registrato>),
    caso-uso((1, 1.3), "UC_01", [Autenticazione con \ username e password], <uc1>),
    caso-uso((1, 2.6), "UC_03", [Reimpostazione della \ password dimenticata], <uc13>),
    caso-uso((1, 4), "UC_02", [Modifica volontaria \ della password], <uc12>),
    caso-uso((3, -0.1), "UC_01.1", [Visualizzazione dell'errore \ di autenticazione], <uc2>),
    caso-uso((3, 2.9), "UC_01.2", [Modifica della password \ al primo accesso], <uc3>),
    associazione(<utente-non-aut>, <uc1>),
    associazione(<utente-non-aut>, <uc13>),
    associazione(<utente-registrato>, <uc12>),
    estende(<uc2>, <uc1>, condizione: [Credenziali non valide], nota: (3, 0.95)),
    estende(<uc3>, <uc1>, condizione: [Primo accesso con credenziali iniziali valide], nota: (3, 1.85)),
  ),
  caption: [Casi d'uso relativi all'autenticazione],
) <fig-autenticazione>],
  "04": [#figure(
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
) <fig-dashboard>],
  "08": [#figure(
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
) <fig-gestione-utenti>],
))

#pagebreak(weak: true)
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
#tabelle-requisiti("F", "OB")

=== Requisiti funzionali desiderabili
#tabelle-requisiti("F", "DE")

=== Requisiti funzionali opzionali
#tabelle-requisiti("F", "OP")

== Requisiti di qualità
=== Requisiti di qualità obbligatori
#tabelle-requisiti("Q", "OB")

=== Requisiti di qualità desiderabili
#tabelle-requisiti("Q", "DE")

== Requisiti prestazionali
=== Requisiti prestazionali obbligatori
#tabelle-requisiti("P", "OB")

=== Requisiti prestazionali desiderabili
#tabelle-requisiti("P", "DE")

== Requisiti di vincolo
=== Requisiti di vincolo obbligatori
#tabelle-requisiti("V", "OB")

== Tracciamento
=== Casi d'uso - requisiti
#matrice-uc-requisiti()

=== Requisiti - casi d'uso
#matrice-requisiti-uc()

== Riepilogo dei requisiti
#riepilogo-requisiti()
