
#import "/docs/5_Templates/documento.typ": *
#import "/docs/5_Templates/base.typ": riempimentoTabella
#import "/docs/3_RTB/Documenti_interni/Glossario.typ": termini
#import "/docs/5_Templates/uml.typ": diagramma-uc, diagramma-dettaglio-uc, attore, attore-sistema, caso-uso, caso-uso-da, associazione, estende, includi, generalizza, diagramma-attori, diagramma-generale-uc, diagramma-attivita, nodo-iniziale, nodo-finale, azione, decisione, flusso

// Requisiti e casi d'uso (dati e funzioni che li impaginano) stanno nel file importato qui sotto.
// Per aggiungere o modificare un requisito o un caso d'uso si interviene solo lì.
#import "_requisiti_e_casi_duso.typ": casi-uso, linkCapitolato, linkVerbaleEsterno, linkVerbaleErgon04, linkVerbaleErgon2711, linkVerbaleErgon1412, linkVerbaleInterno1412, linkVerbaleErgon2312, linkVerbaleInterno2312, linkNist, linkOwasp, linkWcag, linkOpenUp, lista-casi-uso, tabelle-requisiti, matrice-uc-requisiti, matrice-requisiti-uc, riepilogo-requisiti, riepilogo-errori

#let gruppo = "ByteClub"
#let linkLezioneAnalisi = "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf"
#let linkLezioneUseCase = "https://www.math.unipd.it/~rcardin/swea/2022/Diagrammi%20Use%20Case.pdf"
#let linkNormeProgetto = "InserireLinkNormeProgetto"
// Sta prima del template perché l'indice viene generato lì: lo fa rientrare in una pagina.
#show outline: set text(size: 8.7pt)
#show: documento.with(
  titolo: "Analisi dei requisiti",
  versione: "0.8.4",
  mostraInformazioni: true,
  mostraRegistro: true,
  stato: "Da Approvare",
  redazione: (BG,EH,LS,RP,MMO),
  verifica: (LS,MMI,BG),
  approvazione: "",
  proprietario: gruppo,
  uso: "Esterno",
  destinatari: gruppo + "\nErgon Informatica S.r.l.\nProf. Vardanega Tullio \nProf. Cardin Riccardo",
  indice: true,
  registroModifiche: (
    ("0.8.4", "2026-12-26", "Aggiunto UC_16.3 e allineamento al verbale esterno del 2026-12-23.", MMO, BG),
    ("0.8.3", "2026-12-24", "Piccole correzioni al testo.", MMO, BG),
    ("0.8.2", "2026-12-23", "Aggiunta la sezione Dati persistiti, miglioria dei Grafici.", RP, BG),
    ("0.8.1", "2026-12-23", "Applicate le decisioni sui punti rimasti aperti dopo i verbali del 2026-12-23: intervallo temporale, visibilità delle dashboard tra amministratori, conflitto di modifica, indicatori KPI, valori di dettaglio e tempo di risposta dell'assistente AI, senza più un caso d'uso per il tempo massimo. Aggiunti RFDE2.1, UC_06.6 e UC_47. ", MMO, BG),
    ("0.8.0", "2026-12-23", "Aggiornati requisiti e casi d'uso con le decisioni del verbale esterno e del verbale interno del 2026-12-23: fonti, valori dei segnaposto, priorità e nuovi requisiti RFOB7.11, RFDE5.1, RFOP4.2, RFOP8.1 e RQOP1. Eliminati il salvataggio delle combinazioni di filtri, la durata della sessione scelta dall'utente e la stampa delle credenziali, con i relativi casi d'uso.", RP, BG),
    ("0.7.2", "2026-12-22", "Aggiunti i diagrammi dei casi d'uso da UC_17 a UC_49, i diagrammi di dettaglio dei sottocasi e i diagrammi di attività di UC_06, UC_39 e UC_45.", RP, BG),
    ("0.7.1", "2026-12-22", "Separata la definizione dei dati dal tipo di visualizzazione dei widget (RFOB4.1-4.9, RFOB4.18, UC_06.2) e unite le interazioni di UC_25-UC_28 nei casi d'uso padre.", RP, BG),
    ("0.7.0", "2026-12-21", "Aggiunti i casi d'uso da UC_17 a UC_49 e i relativi requisiti, con le aree 8 e 9. Rivisti i casi d'uso esistenti, gli attori e le fonti dei requisiti.", MMO, BG),
    ("0.6.1", "2026-12-18", "Aggiornati i diagrammi dei casi d'uso con UC_12-UC_16 e divisa la gestione degli utenti da quella della piattaforma. Aggiunti i diagrammi di attività di UC_01 e UC_16.", RP, BG),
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

#show ref: it => {
  let destinazione = str(it.target)
  if destinazione.starts-with("uc-") {
    link(it.target, underline("UC_" + destinazione.slice(3)))
  } else { it }
}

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
SmartDashboard si propone come una piattaforma intelligente e multimodale per la visualizzazione e l'analisi dei dati aziendali, permettendo agli utenti di monitorare le performance del business.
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
- *Costruzione self-service delle @dashboard*: l'amministratore potrà creare e personalizzare le proprie @dashboard in modo intuitivo tramite un'interfaccia @drag-and-drop, selezionando e ridimensionando i @widget secondo le proprie esigenze. Avrà inoltre la possibilità di salvare le @dashboard per un utilizzo futuro;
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
- *Esportazione delle @dashboard*: il sistema dovrà consentire agli utenti di esportare le @dashboard in formato @pdf e le singole tabelle in formato @excel.

I requisiti obbligatori sono stati definiti in accordo con le indicazioni del @proponente e con quanto emerso dai colloqui preliminari.

== Caratteristiche dell'utente
Il sistema si rivolge a utenti aziendali con competenze di base nell'uso di strumenti informatici e nella lettura di dati. In particolare:
- *Utente autenticato*: utilizzatore della @dashboard per l'analisi e la visualizzazione dei dati aziendali.
- *@amministratore:cap*: crea le @dashboard aziendali, può visualizzare tutte le @dashboard e sceglie a quali utenti o gruppi renderle visibili.
- *Amministratore di gestione*: gestisce gli utenti, i loro ruoli e i gruppi e abilita o disabilita le funzionalità; può visualizzare e modificare tutte le @dashboard; ha accesso alle impostazioni generali della piattaforma (configurazione @api).
Ogni ruolo eredita i permessi e le funzionalità del ruolo precedente, con l'aggiunta di privilegi specifici.\
Gli utenti dovranno essere in grado di interagire con l'interfaccia del sistema, comprendere le visualizzazioni dei dati e utilizzare le funzionalità di filtraggio e personalizzazione delle @dashboard.
== Piattaforma di esecuzione
SmartDashboard è un'applicazione web, composta da un @frontend eseguito nel browser dell'utente e da un @backend che espone le @api e gestisce l'accesso ai dati. La seguente tabella riporta l'ambiente di esecuzione previsto, distinguendo quanto è stato richiesto da quanto è stato solo consigliato dal @proponente.
#figure(
  table(
    columns: (0.35fr, 1fr, 0.4fr),
    fill: riempimentoTabella,
    table.header([#strong[Ambito]], [#strong[Indicazione]], [#strong[Fonte]]),
    [Dispositivi], [Desktop e tablet, su cui dashboard e tabelle devono restare consultabili. La versione mobile è desiderabile e orientata alla consultazione sintetica degli indicatori.], [#link(linkVerbaleEsterno)[VE 2026-11-13, D18.3]],
    [@frontend:cap], [Nessun vincolo specifico sulla libreria dei componenti dell'interfaccia.], [#link(linkVerbaleEsterno)[VE 2026-11-13, D18.5]],
    [@backend:cap], [Consigliato Python, preferibilmente con il framework FastAPI.], [#link(linkVerbaleEsterno)[VE 2026-11-13, D18.6]],
    [Base di dati], [Suggerito DuckDB; il suo utilizzo non è obbligatorio.], [#link(linkVerbaleErgon04)[VE 2026-11-04]],
    [Servizi AI], [@api:cap di modelli @llm, con credenziali e credito forniti dal @proponente.], [#link(linkVerbaleErgon04)[VE 2026-11-04]],
    [Rilascio], [Preferibilmente containerizzato tramite @docker.], [#link(linkVerbaleEsterno)[VE 2026-11-13, D18.1]],
    [Browser supportati], [Ultima versione stabile di Chrome, Edge e Firefox (requisito RVOB7).], [#link(linkVerbaleErgon2312)[VE 2026-12-23, D77]],
  ),
  caption: [Piattaforma di esecuzione],
) <PiattaformaEsecuzione>

== Dati persistiti
Il sistema conserva due famiglie di dati: i dati analitici, ricavati dal gestionale aziendale e usati dai @widget in sola lettura, e i dati applicativi, che il sistema crea e modifica durante l'uso. La tabella riporta i dati da conservare, i casi d'uso che li scrivono o li consultano e i requisiti da cui derivano. In fondo alla tabella sono indicati anche i dati che il sistema non conserva.
#figure(
  table(
    columns: (0.4fr, 1fr, 0.55fr, 0.55fr),
    fill: riempimentoTabella,
    table.header([#strong[Dato]], [#strong[Contenuto]], [#strong[Casi d'uso]], [#strong[Requisiti]]),
    [Account utente], [Username univoco, email del dominio aziendale, nome e cognome, foto del profilo, ruolo, stato (attivo o disabilitato), password in forma di hash, tema scelto. Con l'eliminazione dell'account, username, email e password vengono anonimizzati.], [@uc-02, @uc-03, @uc-08, @uc-09, @uc-14, @uc-15, @uc-19, @uc-20, @uc-47], [RFOB2.11, RFOB2.13, RFOB2.16, RQOB10, RFDE2.1, RFDE8.1, RFDE8.2, RFOP8.1],
    [Gruppi di utenti], [Nome univoco e membri del gruppo. Un utente può appartenere a più gruppi, un gruppo non può essere vuoto.], [@uc-08, @uc-16], [RFOB2.18],
    [@dashboard], [Titolo, proprietario, @widget con i dati che mostrano, il tipo di visualizzazione, la posizione e la dimensione, filtri predefiniti, gruppi di widget con i loro filtri locali, data dell'ultima modifica, usata anche per rilevare i conflitti di salvataggio.], [@uc-05, @uc-06, @uc-40, @uc-41, @uc-46], [RFOB2.3, RFOB3.5, RFOB3.6, RFOB3.11, RFOB3.16, RFDE5.1],
    [Permessi di visibilità], [Associazioni tra una dashboard e gli utenti o i gruppi che possono visualizzarla.], [@uc-07], [RFOB2.19],
    [Impostazioni generali], [Chiavi API dei fornitori dei modelli linguistici (mai mostrate in chiaro dopo il salvataggio), fornitore e modello predefiniti, limiti di utilizzo dell'assistente AI, durata di inattività della sessione.], [@uc-10], [RFOB9.1, RFOB9.3, RFOB9.4, RFDE9.1],
    [Stato delle funzionalità], [Abilitazione dell'esportazione per singolo utente.], [@uc-11], [RFOP6.1],
    [Dati di accesso], [Sessioni attive, tentativi di accesso falliti con il relativo blocco temporaneo, collegamenti per reimpostare la password (validi 15 minuti, utilizzabili una sola volta).], [@uc-01, @uc-03, @uc-12, @uc-13], [RFOB2.4, RFOB2.8, RFOB2.9],
    [Registro delle operazioni], [Operazioni svolte dagli utenti, registrate sul server e consultabili dall'amministratore di gestione. Dopo l'eliminazione di un account il registro resta, in forma anonima.], [@uc-44, @uc-47], [RFOB2.20, RFDE2.1],
    [Dati analitici], [Dati grezzi acquisiti dal gestionale (Raw Data Store) e dati consolidati nel @data-warehouse secondo un modello dimensionale. Il sistema li interroga in sola lettura.], [Tutti i casi d'uso che visualizzano dati, come @uc-21 e @uc-36], [RFOB1.2, RFOB1.4, RFOB1.5],
    [Dati non conservati], [La conversazione con l'assistente AI, che resta solo durante la sessione, e i filtri applicati a una dashboard, che alla riapertura tornano a quelli predefiniti.], [@uc-36, @uc-29], [RFOB7.7, RFOB5.8],
  ),
  caption: [Dati persistiti e operazioni di persistenza],
) <DatiPersistiti>

== Riferimenti
=== Riferimenti normativi
- #link(linkNormeProgetto)[#underline[@norme-di-progetto:cap]]. Ultima consultazione: 2026-xx-yy.
- #link(linkCapitolato)[#underline[@capitolato:cap] C7 - Ergon Informatica S.r.l. - SmartDashboard]. Ultima consultazione: 2026-11-13.
=== Riferimenti informativi
- #link(linkVerbaleEsterno)[#underline[Verbale esterno del 2026-11-13]]. Ultima consultazione: 2026-11-13.
- #link(linkVerbaleErgon04)[#underline[Verbale esterno del 2026-11-04]]. Ultima consultazione: 2026-12-13.
- #link(linkVerbaleErgon2711)[#underline[Verbale esterno del 2026-11-27]]. Ultima consultazione: 2026-12-19.
- #link(linkVerbaleErgon1412)[#underline[Verbale esterno del 2026-12-14]]. Ultima consultazione: 2026-12-19.
- #link(linkVerbaleInterno1412)[#underline[Verbale interno del 2026-12-14]]. Ultima consultazione: 2026-12-19.
- #link(linkVerbaleErgon2312)[#underline[Verbale esterno del 2026-12-23]]. Ultima consultazione: 2026-12-23.
- #link(linkVerbaleInterno2312)[#underline[Verbale interno del 2026-12-23]]. Ultima consultazione: 2026-12-23.
- #link(linkNist)[#underline[NIST SP 800-63B-4, Digital Identity Guidelines: Authentication and Authenticator Management]]. Ultima consultazione: 2026-12-19.
- #link(linkOwasp)[#underline[OWASP Web Security Testing Guide v4.2, Testing for Weak Lock Out Mechanism]]. Ultima consultazione: 2026-12-19.
- #link(linkWcag)[#underline[W3C, Web Content Accessibility Guidelines (WCAG) 2.2]]. Ultima consultazione: 2026-12-23.
- #link(linkOpenUp)[#underline[OpenUP, Guideline: Use-Case Model]]. Ultima consultazione: 2026-12-22.
- #link(linkLezioneAnalisi)[#underline[Lezione del prof. Vardanega sull'@analisi-dei-requisiti]]. Ultima consultazione: 2026-11-15.
- #link(linkLezioneUseCase)[#underline[Lezione del prof. Cardin sui diagrammi dei casi d'uso]]. Ultima consultazione: 2026-12-23.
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
    l'esito per l'attore e il caso d'uso di errore che la descrive.],    [Inclusioni], [Ulteriori Casi d’Uso che l’@attore deve compiere per portare a termine lo scenario.],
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
    [Utente autenticato], [Accede al sistema per visualizzare le @dashboard per cui possiede i permessi, consultare i dati, applicare filtri, esportare ed effettuare richieste all'assistente AI. Non può creare né modificare @dashboard.],
    [@amministratore:cap], [Oltre alle funzionalità dell'utente autenticato, crea nuove @dashboard tramite interfaccia drag-and-drop e, se disponibile, tramite assistente AI. Può visualizzare tutte le @dashboard, anche quelle create da altri amministratori; modifica quelle che possiede e sceglie a quali utenti o gruppi renderle visibili, ma non può modificare quelle degli altri amministratori.],
    [@amministratore:cap di gestione], [Oltre alle funzionalità dell'amministratore, visualizza e modifica tutte le @dashboard, crea e gestisce gli utenti e i gruppi, ne modifica i ruoli, abilita o disabilita funzionalità e accede alle impostazioni generali della piattaforma, comprese le configurazioni delle @api degli LLM e gli eventuali limiti di utilizzo.],
    [Servizio email (secondario)], [Servizio esterno (`{{SERVIZIO_EMAIL}}`) che invia il collegamento per reimpostare la password e, se l'amministratore di gestione lo sceglie, le credenziali degli utenti.],
    [Fornitore del modello linguistico (secondario)], [Servizio @llm esterno che riceve le richieste rivolte all'assistente AI e permette di verificare la validità della chiave @api.],
  ),
  caption: [Descrizione attori]
) <Attori>
== Lista casi d'uso
// Attori dei diagrammi di dettaglio.
#let att-non-aut = (nome: [Utente non \ autenticato])
#let att-aut = (nome: [Utente \ autenticato])
#let att-amm = (nome: [Amministratore])
#let att-gest = (nome: [Amministratore \ di gestione])
#let att-email = (nome: [Servizio email], sistema: true)

// Diagramma di dettaglio dentro la sua figura. La didascalia riporta il caso d'uso
// padre, o i padri di un errore comune a più casi d'uso, e dice se i sottocasi sono
// errori. `didascalia` la sostituisce quando i sottocasi sono divisi in più figure.
#let dettaglio(padri, didascalia: auto, ..argomenti) = {
  let lista = if type(padri) == str { (padri,) } else { padri }
  let titolo(id) = casi-uso.find(c => c.id == id).titolo
  let errori = argomenti.named().figli.all(f => casi-uso.find(c => c.id == f.id).at("errore-di", default: ()).len() > 0)
  let tipo = if errori [Casi d'uso di errore di] else [Sottocasi di]
  let didascalia = if didascalia != auto { didascalia } else if lista.len() == 1 [#tipo UC\_#lista.first(): #titolo(lista.first())] else {
    [#tipo #lista.map(id => "UC_" + id).join(", ", last: " e ")]
  }
  figure(
    diagramma-dettaglio-uc("SmartDashboard", casi: casi-uso, padri: lista, ..argomenti),
    caption: didascalia,
  )
}

// Caso d'uso di un diagramma d'area, con il titolo letto dai dati.
#let uc(pos, id, ..argomenti) = caso-uso-da(casi-uso, pos, id, ..argomenti)
// Condizione di un'estensione nei diagrammi d'area: il trigger del caso d'uso che estende.
#let condizione(id) = casi-uso.find(c => c.id == id).trigger

#lista-casi-uso(diagrammi: (
  "01": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc01>, <uc02>, <uc03>, <uc12>, <uc13>),
    spazio: (24mm, 8mm),
    attore((0, 0.5), [Utente non \ autenticato], <utente-non-aut>),
    attore((0, 3), [Utente \ autenticato], <utente-aut>),
    uc((1, 0), "01"),
    uc((1, 1), "03"),
    uc((1, 2), "02"),
    uc((1, 3), "12"),
    uc((1, 4), "13"),
    attore-sistema((2, 1), [Servizio email], <servizio-email>),
    associazione(<utente-non-aut>, <uc01>),
    associazione(<utente-non-aut>, <uc03>),
    associazione(<utente-aut>, <uc02>),
    associazione(<utente-aut>, <uc12>),
    associazione(<utente-aut>, <uc13>),
    associazione(<uc03>, <servizio-email>),
  ),
  caption: [Casi d'uso relativi all'autenticazione e alla sessione],
) <fig-autenticazione>
#dettaglio("01", attori: (att-non-aut,), figli: ((id: "01.1"), (id: "01.2"), (id: "01.3")))],
  "02": dettaglio("02", attori: (att-aut,), figli: ((id: "02.1"), (id: "02.2"), (id: "02.3"))),
  "03": dettaglio("03", attori: (att-non-aut,), figli: ((id: "03.1"), (id: "03.2"), (id: "03.3"), (id: "03.4"))),
  "04": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc04>, <uc05>, <uc06>, <uc07>, <uc40>, <uc46>, <uc41>),
    spazio: (28mm, 7mm),
    attore((0, 0), [Utente \ autenticato], <utente-aut>),
    attore((0, 3), "Amministratore", <amministratore>),
    attore((0, 6), [Amministratore \ di gestione], <amm-gestione>),
    uc((1, 0), "04"),
    uc((1, 1), "05"),
    uc((1, 2), "06"),
    uc((1, 3), "07"),
    uc((1, 4), "40"),
    uc((1, 5), "46"),
    uc((1, 6), "41"),
    associazione(<utente-aut>, <uc04>),
    associazione(<amministratore>, <uc05>),
    associazione(<amministratore>, <uc06>),
    associazione(<amministratore>, <uc07>),
    associazione(<amministratore>, <uc40>),
    associazione(<amministratore>, <uc46>),
    associazione(<amm-gestione>, <uc41>),
    generalizza(<amministratore>, <utente-aut>),
    generalizza(<amm-gestione>, <amministratore>),
  ),
  caption: [Casi d'uso relativi alla gestione delle dashboard],
) <fig-dashboard>
#dettaglio("04", attori: (att-aut,), figli: ((id: "04.1"),))],
  "05": dettaglio("05", attori: (att-amm,), figli: ((id: "05.1"),)),
  // Sette sottocasi con le loro note non stanno in una pagina: funzioni dell'editor
  // ed errori sono in due figure.
  "06": [#dettaglio("06", attori: (att-amm,),
    didascalia: [Funzioni dell'editor di UC\_06: Modifica di una dashboard],
    figli: ((id: "06.1"), (id: "06.2"), (id: "06.3"), (id: "06.4"), (id: "06.5"), (id: "06.6")),
  )
  #dettaglio("06", attori: (att-amm,),
    didascalia: [Casi d'uso di errore di UC\_06: Modifica di una dashboard],
    figli: ((id: "06.7"), (id: "06.8")),
  )],
  "06.1": dettaglio(("06.1", "06.2"), attori: (att-amm,), figli: ((id: "06.1.1"),)),
  "08": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc08>, <uc14>, <uc17>, <uc09>, <uc15>, <uc47>, <uc16>, <uc43>, <uc44>),
    spazio: (14mm, 7mm),
    // Colonna 0 libera: l'attore è più lontano dai casi d'uso.
    attore((-1, 3.5), [Amministratore \ di gestione], <amm-gestione>),
    uc((1, 0), "08", larghezza: 34mm),
    uc((1, 1), "14", larghezza: 34mm),
    uc((3, 0.5), "17", larghezza: 34mm),
    uc((1, 2), "09", larghezza: 34mm),
    uc((1, 3), "15", larghezza: 34mm),
    uc((1, 4), "47", larghezza: 34mm),
    uc((1, 5), "16", larghezza: 34mm),
    uc((1, 6), "43", larghezza: 34mm),
    uc((1, 7), "44", larghezza: 34mm),
    // Le linee verso il primo e l'ultimo caso d'uso si agganciano in basso e in alto
    // a sinistra, come quelle verso UC_09 e UC_16: verso il centro sfiorerebbero le
    // ellissi di UC_14 e UC_43.
    associazione(<amm-gestione>, <uc08>, mira: (0.6, 0.3)),
    associazione(<amm-gestione>, <uc14>),
    associazione(<amm-gestione>, <uc09>),
    associazione(<amm-gestione>, <uc15>),
    associazione(<amm-gestione>, <uc47>),
    associazione(<amm-gestione>, <uc16>),
    associazione(<amm-gestione>, <uc43>),
    associazione(<amm-gestione>, <uc44>, mira: (0.6, 6.7)),
    // Le note stanno sopra e sotto le due frecce, nella colonna libera tra i casi d'uso.
    estende(<uc17>, <uc08>, condizione: condizione("17"), nota: (2, -0.7)),
    estende(<uc17>, <uc14>, condizione: condizione("17"), nota: (2, 1.7)),
  ),
  caption: [Casi d'uso relativi alla gestione degli utenti e dei gruppi],
) <fig-gestione-utenti>
#dettaglio("08", attori: (att-gest,), figli: ((id: "08.1"), (id: "08.2"), (id: "08.3")))],
  "09": dettaglio("09", attori: (att-gest,), figli: (
    (id: "09.1"), (id: "09.2"), (id: "09.3"), (id: "09.4"), (id: "09.5"),
  )),
  "10": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc10>, <uc11>),
    spazio: (24mm, 12mm),
    attore((0, 0.5), [Amministratore \ di gestione], <amm-gestione>),
    uc((1, 0), "10"),
    uc((1, 1), "11"),
    attore-sistema((2, 0), [Fornitore del \ modello linguistico], <fornitore-llm>),
    associazione(<amm-gestione>, <uc10>),
    associazione(<amm-gestione>, <uc11>),
    associazione(<uc10>, <fornitore-llm>),
  ),
  caption: [Casi d'uso relativi alla gestione della piattaforma],
) <fig-gestione-piattaforma>
#dettaglio("10", attori: (att-gest,), figli: ((id: "10.1"), (id: "10.2")))],
  "15": dettaglio("15", attori: (att-gest,), figli: ((id: "15.1"), (id: "15.2"))),
  "16": dettaglio("16", attori: (att-gest,), figli: ((id: "16.1"), (id: "16.2"), (id: "16.3"))),
  "47": dettaglio("47", attori: (att-gest,), figli: ((id: "47.1"), (id: "47.2"))),
  "17": dettaglio("17", attori: (att-gest,), figli: (
    (id: "17.1", specializza: true, attori: (att-email,)),
    (id: "17.2", specializza: true),
  )),
  "18": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc18>, <uc19>, <uc20>),
    spazio: (28mm, 8mm),
    attore((0, 1), [Utente \ autenticato], <utente-aut>),
    uc((1, 0), "18"),
    uc((1, 1), "19"),
    uc((1, 2), "20"),
    associazione(<utente-aut>, <uc18>),
    associazione(<utente-aut>, <uc19>),
    associazione(<utente-aut>, <uc20>),
  ),
  caption: [Casi d'uso relativi al profilo e alle preferenze dell'utente],
) <fig-profilo>],
  "19": dettaglio("19", attori: (att-aut,), figli: ((id: "19.1"), (id: "19.2"))),
  "21": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc21>, <uc22>, <uc23>, <uc24>, <uc25>, <uc26>, <uc27>, <uc28>),
    spazio: (64mm, 6mm),
    attore((0, 3.5), [Utente \ autenticato], <utente-aut>),
    uc((1, 0), "21"),
    uc((1, 1), "22"),
    uc((1, 2), "23"),
    uc((1, 3), "24"),
    uc((1, 4), "25"),
    uc((1, 5), "26"),
    uc((1, 6), "27"),
    uc((1, 7), "28"),
    associazione(<utente-aut>, <uc21>),
    associazione(<utente-aut>, <uc22>),
    associazione(<utente-aut>, <uc23>),
    associazione(<utente-aut>, <uc24>),
    associazione(<utente-aut>, <uc25>),
    associazione(<utente-aut>, <uc26>),
    associazione(<utente-aut>, <uc27>),
    associazione(<utente-aut>, <uc28>),
  ),
  caption: [Casi d'uso relativi alla consultazione delle dashboard e dei widget],
) <fig-consultazione>
#dettaglio(("21", "22"), attori: (att-aut,), figli: ((id: "21.1"),))],
  "29": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc29>, <uc30>, <uc31>, <uc32>, <uc33>),
    spazio: (52mm, 6mm),
    attore((0, 2), [Utente \ autenticato], <utente-aut>),
    uc((1, 0), "29"),
    uc((1, 1), "30"),
    uc((1, 2), "31"),
    uc((1, 3), "32"),
    uc((1, 4), "33"),
    associazione(<utente-aut>, <uc29>),
    associazione(<utente-aut>, <uc30>),
    associazione(<utente-aut>, <uc31>),
    associazione(<utente-aut>, <uc32>),
    associazione(<utente-aut>, <uc33>),
  ),
  caption: [Casi d'uso relativi ai filtri e all'esplorazione dei dati],
) <fig-filtri>
#dettaglio("29", attori: (att-aut,), figli: (
  (id: "29.1", specializza: true),
  (id: "29.2", specializza: true),
  (id: "29.3", specializza: true),
  (id: "29.4", specializza: true),
))],
  "34": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc34>, <uc35>, <uc45>),
    spazio: (28mm, 8mm),
    attore((0, 1), [Utente \ autenticato], <utente-aut>),
    uc((1, 0), "34"),
    uc((1, 1), "35"),
    uc((1, 2), "45"),
    associazione(<utente-aut>, <uc34>),
    associazione(<utente-aut>, <uc35>),
    associazione(<utente-aut>, <uc45>),
  ),
  caption: [Casi d'uso relativi all'esportazione],
) <fig-esportazione>
#dettaglio("34", attori: (att-aut,), figli: ((id: "34.1"),))],
  "35": dettaglio("35", attori: (att-aut,), figli: ((id: "35.1"),)),
  "36": [#figure(
  diagramma-uc(
    "SmartDashboard",
    racchiudi: (<uc37>, <uc36>, <uc38>, <uc39>, <uc42>),
    spazio: (14mm, 8mm),
    attore((0, 3), [Utente \ autenticato], <utente-aut>),
    attore((0, 5), "Amministratore", <amministratore>),
    // La riga 1 resta libera: la freccia «extend» ha lo spazio per l'etichetta.
    uc((1, 0), "37"),
    uc((1, 2), "36"),
    uc((1, 3), "38"),
    uc((1, 4), "39"),
    uc((1, 5), "42"),
    attore-sistema((3, 3.5), [Fornitore del \ modello linguistico], <fornitore-llm>),
    associazione(<utente-aut>, <uc36>),
    associazione(<utente-aut>, <uc38>),
    associazione(<utente-aut>, <uc39>),
    associazione(<amministratore>, <uc42>),
    generalizza(<amministratore>, <utente-aut>),
    estende(<uc37>, <uc36>, condizione: condizione("37"), nota: (2, 1)),
    associazione(<uc36>, <fornitore-llm>),
    associazione(<uc38>, <fornitore-llm>),
    associazione(<uc39>, <fornitore-llm>),
    associazione(<uc42>, <fornitore-llm>),
  ),
  caption: [Casi d'uso relativi all'assistente AI],
) <fig-assistente-ai>
#dettaglio("36", didascalia: [Casi d'uso di errore di UC\_36: limite di utilizzo, domanda fuori ambito e assenza di dati], attori: (att-aut,), figli: ((id: "36.1"), (id: "36.2"), (id: "36.3")))
#dettaglio("36", didascalia: [Casi d'uso di errore di UC\_36: errori del servizio e dell'interrogazione], attori: (att-aut,), figli: ((id: "36.4"), (id: "36.5"), (id: "36.6")))],
  "38": dettaglio(("38", "39"), attori: (att-aut,), figli: ((id: "36.1"), (id: "36.4"), (id: "36.5"))),
  "42": dettaglio("42", attori: (att-aut,), figli: ((id: "36.1"), (id: "36.4"), (id: "36.5"), (id: "36.6"))),
  "45": dettaglio("45", attori: (att-aut,), figli: ((id: "45.1"),)),
), attivita: (
  // Corsie: Utente nella colonna 0, Sistema nelle colonne 1 e 2.
  "01": diagramma-attivita(
    corsie: (([Utente], 0, 0), ([Sistema], 1, 2)),
    nodo-iniziale((0, 0), <a01-inizio>),
    decisione((0, 1), <a01-fusione>),
    azione((0, 2), [Inserisce username e password], <a01-inserisce>),
    azione((0, 3), [Conferma la richiesta di accesso], <a01-conferma>),
    azione((1, 3), [Verifica le credenziali], <a01-verifica>),
    decisione((1, 4), <a01-credenziali>),
    azione((2, 4), [Mostra l'errore di autenticazione (UC\_01.1)], <a01-errore>),
    decisione((1, 5), <a01-stato>),
    azione((2, 5), [Segnala che l'account è disabilitato], <a01-disabilitato>),
    nodo-finale((2, 6), <a01-fine-disabilitato>),
    azione((1, 6), [Crea la sessione autenticata], <a01-sessione>),
    azione((1, 7), [Consente l'accesso alle funzionalità del ruolo], <a01-accesso>),
    nodo-finale((1, 8), <a01-fine>),
    flusso(<a01-inizio>, <a01-fusione>),
    flusso(<a01-fusione>, <a01-inserisce>),
    flusso(<a01-inserisce>, <a01-conferma>),
    flusso(<a01-conferma>, <a01-verifica>),
    flusso(<a01-verifica>, <a01-credenziali>),
    flusso(<a01-credenziali>, <a01-errore>, guardia: [non valide]),
    flusso(<a01-errore>, <a01-fusione>, via: ((2, 1),)),
    flusso(<a01-credenziali>, <a01-stato>, guardia: [valide], lato: right),
    flusso(<a01-stato>, <a01-disabilitato>, guardia: [account disabilitato]),
    flusso(<a01-disabilitato>, <a01-fine-disabilitato>),
    flusso(<a01-stato>, <a01-sessione>, guardia: [account attivo], lato: right),
    flusso(<a01-sessione>, <a01-accesso>),
    flusso(<a01-accesso>, <a01-fine>),
  ),
  // Corsie: Utente nelle colonne 0 e 1, Sistema nelle colonne 2 e 3.
  // Il ritorno per la correzione dei dati risale lungo la colonna 3 ed entra
  // nella seconda fusione dalla riga 5, che è libera: così non incrocia altri flussi.
  "16": diagramma-attivita(
    corsie: (([Utente], 0, 1), ([Sistema], 2, 3)),
    spazio: (11mm, 7.5mm),
    larghezza: 100%,
    nodo-iniziale((0, 0), <a16-inizio>),
    azione((0, 1), [Accede alla sezione di gestione dei gruppi], <a16-accede>),
    azione((2, 1), [Mostra i gruppi esistenti e i relativi membri], <a16-mostra>),
    decisione((1, 2), <a16-scelta>),
    azione((0, 3), [Crea un nuovo gruppo], <a16-crea>),
    azione((1, 3), [Seleziona un gruppo esistente], <a16-seleziona>),
    decisione((0, 4), <a16-fusione>),
    decisione((1, 4), <a16-operazione>),
    azione((2, 4), [Elimina il gruppo, senza modificare gli account dei membri], <a16-elimina>),
    nodo-finale((3, 4), <a16-fine-eliminazione>),
    decisione((0, 5), <a16-fusione-correzione>),
    azione((0, 6), [Definisce il nome del gruppo e aggiunge o rimuove i membri], <a16-definisce>),
    azione((0, 7), [Conferma le modifiche], <a16-conferma>),
    azione((2, 7), [Verifica i dati inseriti], <a16-verifica>),
    decisione((2, 8), <a16-validi>),
    azione((3, 8), [Segnala gli errori e richiede la correzione], <a16-errori>),
    azione((2, 9), [Registra il gruppo e i suoi membri], <a16-registra>),
    decisione((2, 10), <a16-salvataggio>),
    azione((3, 10), [Segnala che le modifiche non sono state registrate], <a16-non-registrate>),
    nodo-finale((2, 11), <a16-fine>),
    nodo-finale((3, 11), <a16-fine-errore>),
    flusso(<a16-inizio>, <a16-accede>),
    flusso(<a16-accede>, <a16-mostra>),
    flusso(<a16-mostra>, <a16-scelta>, via: ((2, 2),)),
    flusso(<a16-scelta>, <a16-crea>, via: ((0, 2),), guardia: [nuovo gruppo], lato: right, posizione: 30%),
    flusso(<a16-scelta>, <a16-seleziona>, guardia: [gruppo esistente], lato: left),
    flusso(<a16-crea>, <a16-fusione>),
    flusso(<a16-seleziona>, <a16-operazione>),
    flusso(<a16-operazione>, <a16-fusione>, guardia: [modifica], lato: right),
    flusso(<a16-operazione>, <a16-elimina>, guardia: [eliminazione confermata], posizione: 30%),
    flusso(<a16-elimina>, <a16-fine-eliminazione>),
    flusso(<a16-fusione>, <a16-fusione-correzione>),
    flusso(<a16-fusione-correzione>, <a16-definisce>),
    flusso(<a16-definisce>, <a16-conferma>),
    flusso(<a16-conferma>, <a16-verifica>),
    flusso(<a16-verifica>, <a16-validi>),
    flusso(<a16-validi>, <a16-errori>, guardia: [dati non validi]),
    flusso(<a16-errori>, <a16-fusione-correzione>, via: ((3, 5),)),
    flusso(<a16-validi>, <a16-registra>, guardia: [dati validi], lato: right),
    flusso(<a16-registra>, <a16-salvataggio>),
    flusso(<a16-salvataggio>, <a16-non-registrate>, guardia: [errore di salvataggio]),
    flusso(<a16-non-registrate>, <a16-fine-errore>),
    flusso(<a16-salvataggio>, <a16-fine>, guardia: [salvataggio riuscito], lato: right),
  ),
  // Corsie: Utente nella colonna 0, Sistema nelle colonne 1-3.
  // I due ritorni all'editor (uscita annullata, dati non validi) si uniscono nella
  // fusione in (2, 3); il secondo risale lungo la colonna 3, che è libera.
  "06": diagramma-attivita(
    corsie: (([Utente], 0, 0), ([Sistema], 1, 3)),
    spazio: (11mm, 6mm),
    larghezza: 100%,
    nodo-iniziale((0, 0), <a06-inizio>),
    azione((0, 1), [Seleziona la dashboard da modificare], <a06-seleziona>),
    azione((1, 1), [Recupera la configurazione salvata e apre l'editor], <a06-apre>),
    decisione((0, 3), <a06-fusione>),
    decisione((2, 3), <a06-ritorno>),
    azione((0, 4), [Modifica il titolo, i widget o i filtri predefiniti], <a06-modifica>),
    decisione((0, 5), <a06-scelta>),
    azione((1, 5), [Chiede di confermare l'uscita], <a06-chiede>),
    decisione((2, 5), <a06-uscita>),
    nodo-finale((2, 6), <a06-fine-uscita>),
    azione((0, 7), [Conferma le modifiche], <a06-conferma>),
    azione((1, 7), [Verifica i dati inseriti], <a06-verifica>),
    decisione((1, 8), <a06-validi>),
    azione((2, 8), [Segnala i dati non validi (UC\_06.7)], <a06-errori>),
    decisione((1, 9), <a06-conflitto>),
    azione((2, 9), [Segnala il conflitto e propone le alternative (UC\_06.8)], <a06-segnala>),
    azione((1, 10), [Aggiorna la configurazione della dashboard], <a06-aggiorna>),
    decisione((2, 10), <a06-alternativa>),
    azione((3, 10), [Scarta le proprie modifiche e ricarica la versione aggiornata], <a06-ricarica>),
    nodo-finale((1, 11), <a06-fine>),
    azione((2, 11), [Sovrascrive la versione salvata con le proprie modifiche], <a06-nuova>),
    nodo-finale((3, 11), <a06-fine-ricarica>),
    nodo-finale((2, 12), <a06-fine-nuova>),
    flusso(<a06-inizio>, <a06-seleziona>),
    flusso(<a06-seleziona>, <a06-apre>),
    flusso(<a06-apre>, <a06-fusione>, via: ((1, 2), (0, 2))),
    flusso(<a06-fusione>, <a06-modifica>),
    flusso(<a06-modifica>, <a06-scelta>),
    flusso(<a06-scelta>, <a06-chiede>, guardia: [esce dall'editor]),
    flusso(<a06-chiede>, <a06-uscita>),
    flusso(<a06-uscita>, <a06-ritorno>, guardia: [annulla], lato: right),
    flusso(<a06-uscita>, <a06-fine-uscita>, guardia: [conferma l'uscita], lato: right),
    flusso(<a06-ritorno>, <a06-fusione>),
    flusso(<a06-scelta>, <a06-conferma>, guardia: [salva], lato: right),
    flusso(<a06-conferma>, <a06-verifica>),
    flusso(<a06-verifica>, <a06-validi>),
    flusso(<a06-validi>, <a06-errori>, guardia: [dati non validi]),
    flusso(<a06-errori>, <a06-ritorno>, via: ((3, 8), (3, 3))),
    flusso(<a06-validi>, <a06-conflitto>, guardia: [dati validi], lato: right),
    flusso(<a06-conflitto>, <a06-segnala>, guardia: [salvata da un altro utente]),
    flusso(<a06-conflitto>, <a06-aggiorna>, guardia: [nessun conflitto], lato: right),
    flusso(<a06-aggiorna>, <a06-fine>),
    flusso(<a06-segnala>, <a06-alternativa>),
    flusso(<a06-alternativa>, <a06-ricarica>, guardia: [scarta]),
    flusso(<a06-alternativa>, <a06-nuova>, guardia: [sovrascrive], lato: right),
    flusso(<a06-ricarica>, <a06-fine-ricarica>),
    flusso(<a06-nuova>, <a06-fine-nuova>),
  ),
  // Corsie: Utente nella colonna 0, Sistema nelle colonne 1-4.
  // Le domande da riformulare tornano alla fusione in (0, 1) risalendo la colonna 4.
  "36": diagramma-attivita(
    corsie: (([Utente], 0, 0), ([Sistema], 1, 4)),
    spazio: (11mm, 4.5mm),
    larghezza: 100%,
    nodo-iniziale((0, 0), <a36-inizio>),
    decisione((0, 1), <a36-fusione>),
    azione((0, 2), [Scrive una domanda nel pannello della chat], <a36-scrive>),
    azione((1, 2), [Verifica il limite di utilizzo], <a36-verifica>),
    decisione((1, 3), <a36-limite>),
    azione((2, 3), [Mostra l'avviso di limite raggiunto (UC\_36.1)], <a36-avviso>),
    nodo-finale((2, 4), <a36-fine-limite>),
    azione((1, 4), [Invia la domanda e il contesto al fornitore del modello linguistico], <a36-invia>),
    decisione((1, 5), <a36-servizio>),
    azione((2, 5), [Segnala l'errore del servizio (UC\_36.4, UC\_36.5)], <a36-errore>),
    nodo-finale((3, 5), <a36-fine-errore>),
    decisione((1, 6), <a36-ambito>),
    azione((2, 6), [Segnala che la domanda è fuori ambito (UC\_36.2)], <a36-fuori>),
    decisione((4, 6), <a36-ritorno>),
    azione((1, 7), [Interroga il Data Warehouse in sola lettura], <a36-interroga>),
    decisione((1, 8), <a36-valida>),
    azione((2, 8), [Segnala l'errore di interrogazione (UC\_36.6)], <a36-errore-query>),
    decisione((1, 9), <a36-dati>),
    azione((2, 9), [Segnala l'assenza di dati (UC\_36.3)], <a36-nessun-dato>),
    azione((1, 10), [Mostra la risposta come testo, grafico o tabella], <a36-risposta>),
    nodo-finale((1, 11), <a36-fine>),
    flusso(<a36-inizio>, <a36-fusione>),
    flusso(<a36-fusione>, <a36-scrive>),
    flusso(<a36-scrive>, <a36-verifica>),
    flusso(<a36-verifica>, <a36-limite>),
    flusso(<a36-limite>, <a36-avviso>, guardia: [limite raggiunto]),
    flusso(<a36-avviso>, <a36-fine-limite>),
    flusso(<a36-limite>, <a36-invia>, guardia: [entro il limite], lato: right),
    flusso(<a36-invia>, <a36-servizio>),
    flusso(<a36-servizio>, <a36-errore>, guardia: [errore del servizio]),
    flusso(<a36-errore>, <a36-fine-errore>),
    flusso(<a36-servizio>, <a36-ambito>, guardia: [risposta ricevuta], lato: right),
    flusso(<a36-ambito>, <a36-fuori>, guardia: [fuori ambito]),
    flusso(<a36-fuori>, <a36-ritorno>),
    flusso(<a36-ambito>, <a36-interroga>, guardia: [nell'ambito], lato: right),
    flusso(<a36-interroga>, <a36-valida>),
    flusso(<a36-valida>, <a36-errore-query>, guardia: [non valida]),
    flusso(<a36-errore-query>, <a36-ritorno>, via: ((4, 8),)),
    flusso(<a36-valida>, <a36-dati>, guardia: [valida], lato: right),
    flusso(<a36-dati>, <a36-nessun-dato>, guardia: [nessun dato]),
    flusso(<a36-nessun-dato>, <a36-ritorno>, via: ((4, 9),)),
    flusso(<a36-dati>, <a36-risposta>, guardia: [dati presenti], lato: right),
    flusso(<a36-risposta>, <a36-fine>),
    flusso(<a36-ritorno>, <a36-fusione>, via: ((4, 1),)),
  ),
  // Corsie: Utente nelle colonne 0 e 1, Sistema nelle colonne 2 e 3.
  // Una proposta non accettata torna alla fusione in (1, 1) risalendo la colonna 0.
  "42": diagramma-attivita(
    corsie: (([Utente], 0, 1), ([Sistema], 2, 3)),
    spazio: (11mm, 5mm),
    larghezza: 100%,
    nodo-iniziale((1, 0), <a42-inizio>),
    decisione((1, 1), <a42-fusione>),
    azione((1, 2), [Descrive in linguaggio naturale le modifiche desiderate], <a42-descrive>),
    azione((2, 2), [Verifica il limite di utilizzo], <a42-verifica>),
    decisione((2, 3), <a42-limite>),
    azione((3, 3), [Mostra l'avviso di limite raggiunto (UC\_36.1)], <a42-avviso>),
    nodo-finale((3, 4), <a42-fine-limite>),
    azione((2, 4), [Invia la richiesta e la configurazione della dashboard al fornitore del modello linguistico], <a42-invia>),
    decisione((2, 5), <a42-servizio>),
    azione((3, 5), [Segnala l'errore del servizio o dell'interrogazione (UC\_36.4-UC\_36.6)], <a42-errore>),
    nodo-finale((3, 6), <a42-fine-errore>),
    azione((2, 6), [Propone i widget da aggiungere o rimuovere e le modifiche a configurazione e dati], <a42-proposta>),
    decisione((1, 7), <a42-accetta>),
    azione((2, 8), [Applica le modifiche alla dashboard nell'editor], <a42-applica>),
    nodo-finale((2, 9), <a42-fine>),
    flusso(<a42-inizio>, <a42-fusione>),
    flusso(<a42-fusione>, <a42-descrive>),
    flusso(<a42-descrive>, <a42-verifica>),
    flusso(<a42-verifica>, <a42-limite>),
    flusso(<a42-limite>, <a42-avviso>, guardia: [limite raggiunto]),
    flusso(<a42-avviso>, <a42-fine-limite>),
    flusso(<a42-limite>, <a42-invia>, guardia: [entro il limite], lato: right),
    flusso(<a42-invia>, <a42-servizio>),
    flusso(<a42-servizio>, <a42-errore>, guardia: [errore]),
    flusso(<a42-errore>, <a42-fine-errore>),
    flusso(<a42-servizio>, <a42-proposta>, guardia: [proposta ricevuta], lato: right),
    flusso(<a42-proposta>, <a42-accetta>, via: ((2, 7),)),
    flusso(<a42-accetta>, <a42-fusione>, via: ((0, 7), (0, 1)), guardia: [non accettata]),
    flusso(<a42-accetta>, <a42-applica>, via: ((1, 8),), guardia: [accettata], lato: right),
    flusso(<a42-applica>, <a42-fine>),
  ),
))

== Riepilogo dei casi d'uso di errore
I casi d'uso di errore descrivono che cosa accade quando un caso d'uso non può raggiungere le proprie postcondizioni di successo. Sono casi d'uso a sé, con precondizioni, trigger e postcondizioni propri.

Per la tracciabilità i casi d'uso di errore sono numerati come sottocasi del caso d'uso in cui si verificano, ad esempio UC\_01.1 per UC\_01, e sono richiamati nei suoi scenari di errore. La tabella seguente li raccoglie, con la condizione che li provoca e i casi d'uso che li richiamano.

#riepilogo-errori()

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

=== Requisiti di qualità opzionali
#tabelle-requisiti("Q", "OP")

== Requisiti prestazionali
=== Requisiti prestazionali obbligatori
#tabelle-requisiti("P", "OB")

=== Requisiti prestazionali desiderabili
#tabelle-requisiti("P", "DE")

== Requisiti di vincolo
=== Requisiti di vincolo obbligatori
#tabelle-requisiti("V", "OB")

=== Requisiti di vincolo desiderabili
#tabelle-requisiti("V", "DE")

== Tracciamento
=== Casi d'uso - requisiti
#matrice-uc-requisiti()

=== Requisiti - casi d'uso
#matrice-requisiti-uc()

// La tabella finale resta intera, su una sola pagina.
#pagebreak(weak: true)
== Riepilogo dei requisiti
#riepilogo-requisiti()
