#import "/docs/5_Templates/verbale.typ": verbale
#import "/docs/5_Templates/base.typ": tutti, BG, EH, MMI, MMO, RP, LS

#show: doc => verbale(
  titolo: "Verbale riunione",
  data: "2026-12-18",
  versione: false,
  autori: (LS,),
  mostraRegistro: false,
  redattore: LS,
  verificatore: BG,
  uso: "Interno",
  stato: "Approvato",

  tipoRiunione: "Riunione interna",
  luogo: "Canale vocale Discord",
  oraInizio: "14:30",
  oraFine: "16:00",
  responsabile: EH,
  scriba: LS,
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
    [Verifica dello stato di avanzamento dello sprint 3],
    [Pianificazione delle attività durante le festività e in vista della RTB],
    [Ripartizione delle sperimentazioni del Proof of Concept],
    [Rappresentazione degli scenari di errore nell'Analisi dei Requisiti],
    [Gestione dei grafici e modellazione dell'assistente AI nei casi d'uso],
    [Confronto tra periodi nelle schede KPI],
    [Organizzazione del prossimo incontro di SAL con Ergon],
  ),

  discussione: (
    (
      id: none,
      titolo: "Stato di avanzamento dello sprint 3",
      descrizione: [
        Il gruppo ha riesaminato le attività rimaste aperte al termine dello sprint 2. L'aggiornamento del Piano di Progetto (issue \#91) e i test delle risposte dell'assistente AI sui dati disponibili (issue \#96) sono stati completati. Resta da formalizzare la chiusura delle due issue.

        Per il Piano di Progetto è stata esaminata la correzione del diagramma di burndown (issue \#134). Il calcolo precedente considerava le sole issue in lavorazione ed escludeva dal conteggio del lavoro residuo le attività già pianificate ma ancora da avviare.

        Per ricostruire l'andamento dello sprint, il gruppo ha incluso nel file TSV la data di creazione di ciascuna issue. Il grafico tiene così conto sia delle attività aggiunte a sprint iniziato sia di quelle completate.

        I diagrammi dei casi d'uso sono stati aggiornati sulla base dei nuovi requisiti. Il gruppo ha concordato di sottoporre le modifiche al Verificatore tramite una pull request.
      ],
      decisione: none,
    ),

    (
      id: 95,
      titolo: "Pianificazione delle attività fino alla RTB",
      descrizione: [
        Il gruppo ha riesaminato la pianificazione definita nella riunione interna del 2026-12-14. Il completamento dell'Analisi dei Requisiti rientra negli obiettivi della milestone M2, fissata per il 2026-12-23. Un rinvio a gennaio comporterebbe quindi il superamento della scadenza prevista.

        Il gruppo ha riconosciuto che durante lo sviluppo del Proof of Concept (PoC) potrebbero emergere ulteriori requisiti. Gli Analisti potranno integrarli nel documento anche dopo la milestone, senza rinviare le attività già pianificate.

        Nel definire il carico di lavoro per gennaio, il gruppo ha tenuto conto degli esami del 2027-01-20 e del 2027-01-22. Per evitare di concentrare a ridosso degli esami il completamento del PoC e la stesura del Piano di Qualifica, il gruppo intende dedicare a queste attività la prima parte di gennaio.

        Per la presentazione RTB è stata proposta la settimana del 2027-01-25, compatibilmente con le date disponibili.
      ],
      decisione: [
        Il gruppo conferma l'obiettivo di completare l'Analisi dei Requisiti entro il 2026-12-23. Tra Natale e Capodanno non si terranno riunioni interne e ciascun componente proseguirà le attività secondo la propria disponibilità. Il Responsabile riporterà la pianificazione nel diario di bordo del 2026-12-21.
      ],
    ),

    (
      id: 96,
      titolo: "Ripartizione delle sperimentazioni del Proof of Concept",
      descrizione: [
        Il gruppo ha verificato con i Progettisti lo stato delle sperimentazioni previste dalla decisione D54.

        Per completare la sperimentazione delle schede KPI occorre un chiarimento da Ergon sui periodi di confronto. Per le mappe geografiche, la proponente ha già chiarito il requisito (issue \#116) durante l'incontro del 2026-12-14. Come riportato nella decisione D56, la sperimentazione ha priorità bassa. Resta da verificare che i dati di prova contengano latitudine, longitudine e un valore numerico per ogni punto da visualizzare (issue \#117).

        Nel riesame delle assegnazioni, i Progettisti hanno chiarito che lavoreranno insieme alla verifica dei permessi dell'assistente AI. La prototipazione dei filtri rientra tra le attività individuali.
      ],
      decisione: [
        #MMI prosegue la sperimentazione delle schede KPI (issue \#115) e verifica i dati di prova per il prototipo delle mappe geografiche (issue \#117). #LS si occupa dei filtri, dell'esportazione in PDF di singole card e dashboard e dell'esportazione in Excel delle tabelle (issue \#118, \#119 e \#120). Entrambi verificano che l'assistente AI rispetti i permessi dei tre ruoli utente (issue \#121).
      ],
    ),

    (
      id: 97,
      titolo: "Rappresentazione degli scenari di errore",
      descrizione: [
        Il gruppo ha discusso se inserire gli scenari di errore in coda al rispettivo caso d'uso oppure raccoglierli in una sezione dedicata dell'Analisi dei Requisiti.

        Come esempio è stata esaminata l'autenticazione. Se le credenziali sono corrette, l'utente accede alla propria dashboard. Se sono errate, il sistema segnala l'errore e l'utente rimane non autenticato. La differenza tra le postcondizioni ha portato il gruppo a discutere quando descrivere l'errore come caso d'uso autonomo e come rappresentarlo nel diagramma UML.

        Il gruppo ha valutato se adottare una sigla distinta per i casi d'uso di errore. Una numerazione unica semplifica il tracciamento verso i requisiti, mentre una tabella riepilogativa permette di consultare insieme gli errori individuati.
      ],
      decisione: [
        I casi d'uso relativi agli errori mantengono la sigla UC e la numerazione comune agli altri casi d'uso. Gli Analisti li riepilogheranno in una tabella nella sezione dedicata ai casi limite.
      ],
    ),

    (
      id: 98,
      titolo: "Gestione dei grafici nella dashboard",
      descrizione: [
        Durante la revisione dei diagrammi, il gruppo ha discusso se l'utente debba necessariamente rivolgersi all'assistente AI per creare un grafico e quali operazioni debbano essere disponibili direttamente nella dashboard.

        Il gruppo ha esaminato il caso in cui l'assistente generi un grafico corretto nei dati ma diverso da quanto richiesto nella rappresentazione. L'utente dovrebbe poter intervenire sulla singola card per modificare, ad esempio, il tipo di grafico, le etichette o il colore delle colonne, senza dover formulare una nuova richiesta all'assistente.

        Il dubbio da sottoporre a Ergon riguarda solo la creazione di un nuovo grafico. Occorre chiarire se l'utente debba poter selezionare i dati e il tipo di grafico direttamente dalla dashboard, senza avviare una conversazione con l'assistente.
      ],
      decisione: [
        L'utente potrà modificare ed eliminare manualmente anche i grafici generati dall'assistente AI. Gli Analisti verificheranno la copertura di queste operazioni nei casi d'uso. La creazione manuale resta da confermare con la proponente.
      ],
    ),

    (
      id: none,
      titolo: "Questioni aperte sulla modellazione dei casi d'uso",
      descrizione: [
        I dati restituiti dalla stessa interrogazione possono essere rappresentati con grafici diversi. Resta da stabilire se descrivere la scelta del tipo di grafico all'interno di un unico caso d'uso o prevedere casi d'uso distinti in funzione delle operazioni richieste all'utente.

        Un secondo dubbio riguarda il ruolo dell'assistente AI. Per le operazioni eseguibili anche manualmente, il gruppo ha valutato se descrivere separatamente l'interazione con l'assistente oppure rappresentarne l'intervento nello stesso caso d'uso.

        Entrambe le questioni restano aperte.
      ],
      decisione: none,
    ),

    (
      id: none,
      titolo: "Confronto tra periodi nelle schede KPI",
      descrizione: [
        È emersa una criticità nel confronto tra il valore di un indicatore nell'anno corrente e quello dell'anno precedente. Se l'utente consulta la dashboard a giugno, il valore accumulato nei primi sei mesi dell'anno corrente verrebbe confrontato con il valore di dodici mesi dell'anno precedente.

        Il gruppo ha considerato la possibilità di confrontare i primi sei mesi di entrambi gli anni. In alternativa, l'utente potrebbe selezionare un intervallo, ad esempio da febbraio a giugno, e confrontarlo con gli stessi mesi dell'anno precedente. La scelta incide sui filtri da rendere disponibili nelle schede KPI e richiede un chiarimento da parte di Ergon.
      ],
      decisione: none,
    ),

    pagebreak(),

    (
      id: 99,
      titolo: "Organizzazione dell'incontro di SAL con Ergon",
      descrizione: [
        Il gruppo ha ripreso le disponibilità comunicate dalla proponente durante l'incontro del 2026-12-14 e ha raccolto i quesiti emersi durante la riunione per inviarli in un'unica comunicazione.

        Il verbale esterno del 2026-12-14 era già stato inviato alla proponente per la firma. Il gruppo ha concordato di inserire un promemoria nella stessa email.
      ],
      decisione: [
        Il gruppo ha fissato con Ergon l'incontro di SAL per il 2026-12-23 alle ore 14:30. Il Responsabile chiederà alla proponente quali periodi confrontare nelle schede KPI e se consentire la creazione di un grafico senza ricorrere all'assistente AI.
      ],
    ),
  ),

  statoAzioni: (
    ([A40], [In corso], [Mantenere aggiornato il Glossario (issue \#90)]),
    ([A41], [Completata], [Aggiornare il Piano di Progetto per lo sprint 2 (issue \#91)]),
    ([A45], [Completata], [Valutare le risposte dell'assistente AI sui dati disponibili (issue \#96)]),
    ([A55], [Completata], [Concordare con Ergon la data e l'orario del SAL]),
    ([A56], [In corso], [Integrare nell'Analisi dei Requisiti le decisioni del SAL del 2026-12-14]),
    ([A57], [Da verificare], [Ripetere i test sulle tabelle pivot e completare la scelta della libreria]),
    ([A58], [Da verificare], [Gestire il contesto della chat con una finestra mobile o un riassunto]),
    ([A59], [Da verificare], [Configurare la nuova chiave API di Anthropic e confrontare i modelli]),
    ([A60], [Completata], [Inviare il verbale esterno del 2026-12-14 per la firma]),
    ([A61], [Completata], [Redigere il verbale interno del 2026-12-14 (issue \#123)]),
    ([A62], [Completata], [Redigere il verbale esterno del 2026-12-14 (issue \#124)]),
    ([A63], [In attesa dei requisiti], [Aggiornare il Piano di Progetto per lo sprint 3 (issue \#126)]),
    ([A64], [Non iniziata], [Redigere il diario di bordo del 2026-12-21 (issue \#127)]),
    ([A65], [Completata], [Definire lo standard grafico dei diagrammi (issue \#112)]),
    ([A66], [Completata], [Valutare una libreria Typst per i diagrammi (issue \#125)]),
    ([A67], [In corso], [Uniformare i diagrammi dei casi d'uso (issue \#113)]),
    ([A68], [Non iniziata], [Verificare la struttura dell'Analisi dei Requisiti (issue \#114)]),
    ([A69], [In corso], [Integrare i casi d'uso dell'autenticazione (issue \#128)]),
    ([A70], [In corso], [Integrare i casi d'uso della persistenza (issue \#129)]),
    ([A71], [In attesa di Ergon], [Completare la sperimentazione delle schede KPI (issue \#115)]),
    ([A72], [Dati da verificare], [Sperimentare le mappe geografiche (issue \#117)]),
    ([A73], [In corso], [Prototipare il sistema di filtraggio dei dati (issue \#118)]),
    ([A74], [In attesa dei requisiti], [Verificare l'esportazione in PDF di card e dashboard (issue \#119)]),
    ([A75], [In corso], [Verificare l'esportazione in Excel delle tabelle (issue \#120)]),
    ([A76], [Non iniziata], [Verificare i permessi dei tre ruoli nell'assistente AI (issue \#121)]),
    ([A77], [Non svolto], [Ricevimento sull'Analisi dei Requisiti (D57)]),
  ),

  azioni: (
    (
      [A83],
      [Verificare i diagrammi dei casi d'uso aggiornati (A67, PR \#137)],
      BG,
      [2026-12-23],
      [D54],
    ),
    (
      [A84],
      [Inserire nel diario di bordo il calendario delle attività fino alla RTB (A64, issue \#127)],
      EH,
      [2026-12-21],
      [D95],
    ),
    (
      [A85],
      [Verificare la presenza di coordinate e valori numerici nei dati di prova per le mappe (issue \#117)],
      MMI,
      [2026-12-23],
      [D96],
    ),
    (
      [A86],
      [Riepilogare i casi d'uso di errore nella sezione sui casi limite, mantenendo la numerazione UC],
      RP + ", " + MMO,
      [2026-12-23],
      [D97],
    ),
    (
      [A87],
      [Controllare i casi d'uso dei grafici e segnalare a #MMO le integrazioni necessarie],
      RP,
      [2026-12-23],
      [D98],
    ),
    (
      [A88],
      [Chiedere a Ergon chiarimenti sui periodi di confronto dei KPI e sulla creazione manuale dei grafici. Sollecitare la firma del verbale del 2026-12-14],
      EH,
      [2026-12-18],
      [D99],
    ),
    (
      [A89],
      [Redigere il verbale interno del 2026-12-18 (issue \#138)],
      LS,
      [2026-12-31],
      [D95-D99],
    ),
  ),
  doc,
)