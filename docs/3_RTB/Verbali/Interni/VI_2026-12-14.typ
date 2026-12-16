#import "/docs/5_Templates/verbale.typ": verbale
#import "/docs/5_Templates/base.typ": tutti, BG, EH, MMI, MMO, RP, LS

#show: doc => verbale(
  titolo: "Verbale riunione",
  data: "2026-12-14",
  versione: false,
  autori: (EH,),
  mostraRegistro: false,
  redattore: EH,
  verificatore: BG,
  uso: "Interno",
  stato: "Da approvare",

  tipoRiunione: "Riunione interna",
  luogo: "Canale vocale Discord",
  oraInizio: "15:30",
  oraFine: "17:00",
  responsabile: BG,
  scriba: MMI,
  partecipanti: (
    EH + " (Responsabile)",
    RP + " (Analista)",
    MMO + " (Analista)",
    MMI + " (Progettista)",
    LS + " (Progettista)",
    BG + " (Verificatore)",
  ),
  assenti: (),

  ordineDelGiorno: (
    [Resoconto sprint 2],
    [Pianificazione attività sprint 3],
    [Rotazione ruoli],
    [Discussione riguardo alla riunione tenuta con la proponente lo stesso giorno],
    [Decisione riguardo al ricevimento con il professore Cardin]
  ),

  discussione: (
    (
      id: none,
      titolo: "Resoconto dello sprint 2",
      descrizione: [
        Il gruppo ha aperto la riunione con il riesame del secondo sprint, iniziato il 2026-11-30 e concluso il 2026-12-14, confrontando il lavoro svolto con gli obiettivi fissati nella riunione interna del 2026-11-27: consolidare i requisiti, avviare la validazione tecnologica e aggiornare la documentazione.

        Per quanto riguarda l'Analisi dei Requisiti, sono state completate le seguenti attività:

        - Definizione dei requisiti funzionali obbligatori (issue \#95) e desiderabili (issue \#102);
        - Definizione dei requisiti non funzionali (issue \#104) e di vincolo (issue \#106);
        - Definizione dei casi d'uso dell'autenticazione (issue \#93) e della persistenza (issue \#94).

        Sul fronte della validazione tecnologica sono state valutate e sperimentate le librerie di charting (issue \#100 e \#103) e di layout (issue \#99 e \#105), i cui risultati sono stati presentati alla proponente nell'incontro dello stesso giorno, ed è stata svolta la sperimentazione del framework frontend (issue \#98). Sono stati inoltre redatti e verificati i verbali del 2026-11-27 e del 2026-12-04 e i diari di bordo del 2026-11-30 e del 2026-12-14.

        Restano aperte due issue: l'aggiornamento del Piano di Progetto (issue \#91) e il test delle risposte AI con i dati (issue \#96). Per quest'ultima il lavoro è stato svolto, ma le issue sono rimaste aperte perché richiedono decisioni progettuali da prendere con il gruppo.

        Il consuntivo evidenzia uno scostamento rispetto alle 29 ore preventivate. La scomposizione delle issue, inizialmente troppo generiche, e il consolidamento dell'Analisi dei Requisiti hanno richiesto più ore del previsto al ruolo di Analista, mentre le assenze per malattia e per impegni accademici o lavorativi hanno ridotto l'operatività di alcuni componenti negli ultimi giorni dello sprint.

        Tra i rischi incontrati il gruppo ha individuato:

        - RO1: sovrapposizione delle responsabilità, dovuta all'assegnazione dello stesso ruolo a più componenti;
        - RO2: sottostima delle attività, che ha reso necessaria una seconda definizione delle issue;
        - RT5: raggiungimento del limite di token della chiave API fornita dalla proponente durante i test;
        - RP1: disponibilità ridotta di alcuni componenti per malattia e impegni personali.

        Come miglioramenti per lo sprint successivo, il gruppo ha individuato la creazione di issue più atomiche e dotate di una Definition of Done già in fase di pianificazione, il controllo preventivo del consumo di token con l'uso di mock o dataset ridotti nelle fasi preliminari, e l'associazione esplicita di ciascun componente a specifiche aree di lavoro quando più persone ricoprono lo stesso ruolo.
      ],
      decisione: none,
    ),
    (
      id: 53,
      titolo: "Conclusione dello sprint 2",
      descrizione: [
        Considerato che le attività principali dello sprint sono state completate e che le issue aperte dipendono da decisioni da prendere insieme, il gruppo ha valutato di non prolungare lo sprint e di riportare le attività residue nello sprint 3.
      ],
      decisione: [Lo sprint 2 è dichiarato concluso. La issue \#96 viene riportata nello sprint 3, insieme al mantenimento del Glossario (issue \#90).],
    ),
    (
      id: 54,
      titolo: "Pianificazione delle attività dello sprint 3",
      descrizione: [
        Il terzo sprint si svolge dal 2026-12-15 al 2026-12-31. Il suo obiettivo è completare, verificare e approvare l'Analisi dei Requisiti e arrivare alla scelta definitiva delle tecnologie, in vista della milestone M2, con scadenza il 2026-12-23. Seguendo quanto deciso nella riunione del 2026-12-04, le issue dello sprint sono state create e descritte in un'unica sessione, ciascuna con la propria Definition of Done.

        Per l'Analisi dei Requisiti sono previste le seguenti attività:

        - Verificare e completare la struttura del documento (issue \#114);
        - Integrare le informazioni dei casi d'uso dell'autenticazione (issue \#128) e della persistenza (issue \#129);
        - Definire uno standard grafico condiviso per i diagrammi (issue \#112) e valutare una libreria Typst per i diagrammi dei casi d'uso (issue \#125);
        - Completare e uniformare i diagrammi dei casi d'uso (issue \#113).

        Per la validazione tecnologica e il Proof of Concept sono previste le seguenti attività:

        - Sperimentare la realizzazione delle schede KPI (issue \#115);
        - Chiarire il requisito delle mappe geografiche (issue \#116) e sperimentarne la realizzazione (issue \#117);
        - Progettare e prototipare il sistema di filtraggio dei dati (issue \#118);
        - Implementare e verificare l'esportazione in PDF di singole card e dashboard (issue \#119) e quella in Excel delle tabelle (issue \#120);
        - Verificare l'integrazione dei tre ruoli utente e il rispetto dei permessi da parte dell'assistente AI (issue \#121).

        Per le attività di gestione sono previsti la redazione dei verbali del 2026-12-14 (issue \#123 e \#124), l'aggiornamento del Piano di Progetto con le informazioni dello sprint 3 (issue \#126), il diario di bordo del 2026-12-21 (issue \#127) e il mantenimento del Glossario (issue \#90).

        Il preventivo dello sprint è di 41 ore produttive, concentrate sui ruoli di Analista e Progettista, coerentemente con le priorità della milestone.
      ],
      decisione: [Il gruppo adotta la pianificazione dello sprint 3 descritta, con le attività tracciate nelle issue associate allo sprint 3 sul repository.],
    ),
    (
      id: 55,
      titolo: "Rotazione dei ruoli",
      descrizione: [
        In vista dell'inizio del terzo sprint, il gruppo ha discusso la nuova assegnazione dei ruoli secondo le regole di rotazione definite nelle Norme di Progetto, tenendo conto delle attività pianificate.

        Poiché lo sprint è dedicato in gran parte al completamento dell'Analisi dei Requisiti e alla sperimentazione delle tecnologie per il Proof of Concept, il gruppo ha confermato la scelta di assegnare a due componenti sia il ruolo di Analista sia quello di Progettista, associando a ciascuno aree di lavoro distinte per evitare sovrapposizioni (RO1).

        La nuova assegnazione dei ruoli è la seguente:

        - Responsabile: #EH;
        - Analisti: #RP e #MMO;
        - Progettisti: #MMI e #LS;
        - Verificatore: #BG.

        Gli Analisti si occupano rispettivamente dei diagrammi dei casi d'uso (#RP) e della struttura e dei casi d'uso dell'Analisi dei Requisiti (#MMO), mentre i Progettisti si dividono le sperimentazioni del Proof of Concept.
      ],
      decisione: [Il gruppo adotta la nuova assegnazione dei ruoli per lo sprint 3: #EH Responsabile, #RP e #MMO Analisti, #MMI e #LS Progettisti, #BG Verificatore.],
    ),
    (
      id: 56,
      titolo: "Riunione con la proponente del 2026-12-14",
      descrizione: [
        Il gruppo ha ripreso i punti emersi nell'incontro di SAL con la proponente, tenuto lo stesso giorno e riportato nel verbale esterno del 2026-12-14, valutandone l'effetto sulle attività dello sprint 3.

        Le decisioni sul recupero e la reimpostazione della password, sulla gerarchia degli attori, sulla durata della sessione, sulla disabilitazione degli account, sui permessi di esportazione, sulla proprietà delle dashboard e sui gruppi di utenti (D43-D52) dovranno essere riportate nell'Analisi dei Requisiti, in particolare nei casi d'uso dell'autenticazione e della persistenza (issue \#128 e \#129).

        Le indicazioni sulle tabelle pivot (D36-D39) orientano le sperimentazioni sull'esportazione delle tabelle (issue \#120) e sul filtraggio dei dati (issue \#118): misure di base e conteggio distinto, aggregazione lato server e caricamento progressivo delle righe. Le mappe geografiche, invece, sono state indicate dalla proponente come requisito da sviluppare per ultimo (D40): il chiarimento del requisito (issue \#116) può considerarsi ottenuto, mentre la sperimentazione (issue \#117) ha priorità più bassa.

        Infine, la gestione del contesto della conversazione e la nuova chiave API di Anthropic (D41 e D42) interessano le attività legate all'assistente AI, ancora aperte (issue \#96 e \#121).
      ],
      decisione: [Le decisioni dell'incontro con la proponente vengono integrate nelle attività dello sprint 3. La sperimentazione delle mappe geografiche (issue \#117) passa a priorità bassa.],
    ),
    (
      id: 57,
      titolo: "Ricevimento con il professor Cardin",
      descrizione: [
        Durante la prima stesura dell'Analisi dei Requisiti sono emersi dubbi sulla modellazione degli attori e dei casi d'uso, già discussi nella riunione del 2026-12-04 (D32). Le risposte della proponente hanno chiarito gli aspetti funzionali, ma restano dubbi di natura metodologica sulla rappresentazione degli attori e delle relazioni tra casi d'uso.

        Il gruppo ha quindi valutato l'opportunità di chiedere un ricevimento al professor Cardin sull'Analisi dei Requisiti, da svolgere prima del prossimo incontro di SAL, in modo da presentare alla proponente un documento già rivisto.
      ],
      decisione: [Il gruppo richiede un ricevimento al professor Cardin sull'Analisi dei Requisiti, da svolgere prima del prossimo incontro di SAL con la proponente.],
    ),
  ),

  statoAzioni: (
    ([A40], [In corso, riportata nello sprint 3], [Mantenere aggiornato il Glossario (issue \#90)]),
    ([A41], [In attesa della chiusura delle issue], [Aggiornare il Piano di Progetto (issue \#91)]),
    ([A42], [Completata], [Definire i casi d'uso dell'autenticazione (issue \#93)]),
    ([A43], [Completata], [Definire i casi d'uso per la persistenza (issue \#94)]),
    ([A44], [Completata], [Definire i requisiti funzionali obbligatori (issue \#95)]),
    ([A45], [In attesa della nuova chiave API], [Testare e valutare le risposte AI in relazione ai dati disponibili (issue \#96)]),
    ([A46], [Completata], [Valutare i framework frontend (issue \#97)]),
    ([A47], [Completata], [Sperimentare i framework frontend (issue \#98)]),
    ([A48], [Completata], [Valutare le librerie di layout (issue \#99)]),
    ([A49], [Completata], [Valutare le librerie di charting (issue \#100)]),
    ([A50], [Completata], [Definire i requisiti funzionali desiderabili (issue \#102)]),
    ([A51], [Completata], [Definire i requisiti non funzionali (issue \#104)]),
    ([A52], [Completata], [Definire i requisiti di vincolo (issue \#106)]),
    ([A53], [Completata], [Sperimentare le librerie di charting (issue \#103)]),
    ([A54], [Completata], [Sperimentare la libreria di layout (issue \#105)]),
  ),

  // DA CONFERMARE: scadenze. Ho usato la fine dello sprint 3 (2026-12-31)
  // e la scadenza della milestone M2 (2026-12-23) per l'Analisi dei Requisiti.
  azioni: (
    ([A61], [Redigere il verbale interno del 2026-12-14 (issue \#123)], EH, [2026-12-16], [D53-D57]),
    ([A62], [Redigere il verbale esterno del 2026-12-14 (issue \#124)], EH, [2026-12-16], [D56]),
    ([A63], [Aggiornare il Piano di Progetto con le informazioni dello sprint 3 (issue \#126)], EH, [2026-12-31], [D54]),
    ([A64], [Redigere il diario di bordo del 2026-12-21 (issue \#127)], EH, [2026-12-21], [D54]),
    ([A65], [Definire uno standard grafico condiviso per i diagrammi dell'Analisi dei Requisiti (issue \#112)], RP, [2026-12-23], [D54]),
    ([A66], [Valutare una libreria Typst per i diagrammi dei casi d'uso (issue \#125)], RP, [2026-12-23], [D54]),
    ([A67], [Completare e uniformare i diagrammi dei casi d'uso (issue \#113)], RP, [2026-12-23], [D54]),
    ([A68], [Verificare e completare la struttura dell'Analisi dei Requisiti (issue \#114)], MMO, [2026-12-23], [D54]),
    ([A69], [Integrare le informazioni per i casi d'uso dell'autenticazione (issue \#128)], MMO, [2026-12-23], [D54, D56]),
    ([A70], [Integrare le informazioni per i casi d'uso della persistenza (issue \#129)], MMO, [2026-12-23], [D54, D56]),
    ([A71], [Sperimentare la realizzazione delle schede KPI (issue \#115)], MMI + ", " + LS, [2026-12-31], [D54]),
    ([A72], [Chiarire il requisito delle mappe geografiche (issue \#116)], MMI + ", " + LS, [2026-12-31], [D54, D56]),
    ([A73], [Sperimentare la realizzazione delle mappe geografiche (issue \#117)], MMI + ", " + LS, [2026-12-31], [D56]),
    ([A74], [Progettare e prototipare il sistema di filtraggio dei dati (issue \#118)], MMI + ", " + LS, [2026-12-31], [D54]),
    ([A75], [Implementare e verificare l'esportazione PDF di singole card e dashboard (issue \#119)], MMI + ", " + LS, [2026-12-31], [D54]),
    ([A76], [Implementare e verificare l'esportazione Excel delle tabelle (issue \#120)], MMI + ", " + LS, [2026-12-31], [D54]),
    ([A77], [Verificare l'integrazione dei tre ruoli utente e il rispetto dei permessi da parte dell'assistente AI (issue \#121)], MMI + ", " + LS, [2026-12-31], [D54]),
    ([A78], [Richiedere al professor Cardin un ricevimento sull'Analisi dei Requisiti], EH, [2026-12-18], [D57]),
  ),
  doc,
)
