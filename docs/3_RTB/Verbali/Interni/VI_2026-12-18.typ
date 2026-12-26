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
  stato: "Da approvare",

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
        Il gruppo ha esaminato lo stato delle attività rimaste aperte al termine dello sprint 2, in particolare l'aggiornamento del Piano di Progetto (issue \#91) e la valutazione delle risposte dell'assistente AI sui dati disponibili (issue \#96).

        Il gruppo ha esaminato la correzione apportata al diagramma di burndown del Piano di Progetto (issue \#134). Il calcolo precedente considerava le sole issue in lavorazione. Di conseguenza, le attività già pianificate ma non ancora avviate non comparivano nel conteggio del lavoro residuo.

        Per ricostruire l'andamento dello sprint, il gruppo ha incluso nel file TSV la data di creazione di ciascuna issue. Il grafico tiene così conto sia delle attività aggiunte a sprint iniziato sia di quelle completate.

        I diagrammi dei casi d'uso sono stati aggiornati sulla base dei nuovi requisiti. Il gruppo ha concordato di sottoporre le modifiche al Verificatore tramite una pull request.
      ],
      decisione: none,
    ),

    (
      id: 84,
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
      id: 85,
      titolo: "Ripartizione delle sperimentazioni del Proof of Concept",
      descrizione: [
        Il gruppo ha verificato con i Progettisti lo stato delle sperimentazioni previste dalla decisione D54.

        Per completare la sperimentazione delle schede KPI occorre un chiarimento da Ergon sui periodi di confronto. Per le mappe geografiche resta da verificare quali dati siano disponibili, tenendo conto della priorità ridotta assegnata alla sperimentazione nella riunione precedente (D56).

        Nel riesame delle assegnazioni, i Progettisti hanno chiarito che lavoreranno insieme alla verifica dei permessi dell'assistente AI. La prototipazione dei filtri rientra tra le attività individuali.
      ],
      decisione: [
        #MMI si occupa delle schede KPI e delle mappe geografiche (issue \#115, \#116 e \#117). #LS si occupa dei filtri, dell'esportazione in PDF di singole card e dashboard e dell'esportazione in Excel delle tabelle (issue \#118, \#119 e \#120). Entrambi verificano che l'assistente AI rispetti i permessi dei tre ruoli utente (issue \#121).
      ],
    ),

    (
      id: 86,
      titolo: "Rappresentazione degli scenari di errore",
      descrizione: [
        Il gruppo ha discusso se inserire gli scenari di errore in coda al rispettivo caso d'uso oppure raccoglierli in una sezione dedicata dell'Analisi dei Requisiti.

        Come esempio è stata esaminata l'autenticazione. Se le credenziali sono corrette, l'utente accede alla propria dashboard. Se sono errate, il sistema segnala l'errore e l'utente rimane non autenticato. La differenza tra le postcondizioni ha portato il gruppo a discutere quando descrivere l'errore come caso d'uso autonomo e come rappresentarlo nel diagramma UML.

        Il gruppo ha valutato se adottare una sigla distinta per i casi d'uso di errore. Una numerazione unica semplifica il tracciamento verso i requisiti, mentre una tabella riepilogativa permette di consultare insieme gli errori individuati.
      ],
      decisione: [
        I casi d'uso relativi agli errori mantengono la sigla UC e la numerazione comune agli altri casi d'uso. Gli Analisti li riepilogheranno in una tabella nella sezione dedicata allo studio degli edge case.
      ],
    ),

    (
      id: 87,
      titolo: "Gestione dei grafici nella dashboard",
      descrizione: [
        Durante la revisione dei diagrammi, il gruppo ha discusso se l'utente debba necessariamente rivolgersi all'assistente AI per creare un grafico e quali operazioni debbano essere disponibili direttamente nella dashboard.

        Il gruppo ha esaminato il caso in cui l'assistente generi un grafico corretto nei dati ma diverso da quanto richiesto nella rappresentazione. L'utente dovrebbe poter intervenire sulla singola card per modificare, ad esempio, il tipo di grafico, le etichette o il colore delle colonne, senza dover formulare una nuova richiesta all'assistente.

        Gli Analisti confronteranno le operazioni individuate con i casi d'uso già descritti per individuare i requisiti mancanti.
      ],
      decisione: [
        Il gruppo prevede che l'utente possa creare, modificare ed eliminare i grafici sia manualmente sia tramite l'assistente AI. Le stesse funzioni di modifica manuale saranno disponibili anche per i grafici generati dall'assistente.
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

    pagebreak(weak: true),

    (
      id: 88,
      titolo: "Organizzazione dell'incontro di SAL con Ergon",
      descrizione: [
        Il gruppo ha ripreso le disponibilità comunicate dalla proponente durante l'incontro del 2026-12-14 e ha raccolto i quesiti emersi durante la riunione per inviarli in un'unica comunicazione.

        Il verbale esterno del 2026-12-14 era già stato inviato alla proponente per la firma. Il gruppo ha concordato di inserire un promemoria nella stessa email.
      ],
      decisione: [
        Il gruppo ha fissato con Ergon l'incontro di SAL per il 2026-12-23 alle ore 14:30. Il Responsabile invierà alla proponente i quesiti sul confronto tra periodi nelle schede KPI e sulla gestione manuale dei grafici, ricordando anche la firma del verbale precedente.
      ],
    ),
  ),

  statoAzioni: (
    ([A55], [Completata], [Concordare con Ergon la data e l'orario del SAL]),
    ([A60], [Completata], [Inviare il verbale esterno del 2026-12-14 per la firma]),
    ([A61], [Redatto, da approvare], [Redigere il verbale interno del 2026-12-14 (issue \#123)]),
    ([A62], [Completata], [Redigere il verbale esterno del 2026-12-14 (issue \#124)]),
    ([A63], [In attesa dei requisiti], [Aggiornare il Piano di Progetto per lo sprint 3 (issue \#126)]),
    ([A64], [Pianificata], [Redigere il diario di bordo del 2026-12-21 (issue \#127)]),
    ([A65], [Completata], [Definire lo standard grafico dei diagrammi (issue \#112)]),
    ([A66], [Completata], [Valutare una libreria Typst per i diagrammi (issue \#125)]),
    ([A67], [In corso], [Uniformare i diagrammi dei casi d'uso (issue \#113)]),
    ([A68], [Da avviare], [Verificare la struttura dell'Analisi dei Requisiti (issue \#114)]),
    ([A69], [In corso], [Integrare i casi d'uso dell'autenticazione (issue \#128)]),
    ([A70], [In corso], [Integrare i casi d'uso della persistenza (issue \#129)]),
    ([A71], [In attesa di Ergon], [Completare la sperimentazione delle schede KPI (issue \#115)]),
    ([A72], [In attesa dei requisiti], [Sperimentare le mappe geografiche (issue \#117)]),
    ([A73], [In corso], [Prototipare il sistema di filtraggio dei dati (issue \#118)]),
    ([A74], [In attesa dei requisiti], [Verificare l'esportazione in PDF di card e dashboard (issue \#119)]),
    ([A75], [In corso], [Verificare l'esportazione in Excel delle tabelle (issue \#120)]),
    ([A76], [Da avviare], [Verificare il rispetto dei permessi da parte dell'assistente AI (issue \#121)]),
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
      [D84],
    ),
    (
      [A85],
      [Verificare quali dati geografici sono disponibili per le mappe (issue \#116)],
      MMI,
      [2026-12-23],
      [D85],
    ),
    (
      [A86],
      [Riepilogare i casi d'uso di errore nella sezione sugli edge case, mantenendo la numerazione UC],
      RP + ", " + MMO,
      [2026-12-23],
      [D86],
    ),
    (
      [A87],
      [Verificare la copertura delle operazioni sui grafici, sia manuali sia tramite AI, e segnalare a #MMO i requisiti mancanti],
      RP,
      [2026-12-23],
      [D87],
    ),
    (
      [A88],
      [Inviare a Ergon i quesiti sui periodi di confronto dei KPI e sulla gestione manuale dei grafici. Ricordare la firma del verbale del 2026-12-14],
      EH,
      [Prima del SAL],
      [D88],
    ),
    (
      [A89],
      [Redigere il verbale interno del 2026-12-18 (issue \#138)],
      LS,
      [Da definire],
      [D84-D88],
    ),
  ),
  doc,
)