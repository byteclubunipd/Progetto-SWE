#import "/docs/5_Templates/verbale.typ": verbale
#import "/docs/5_Templates/base.typ": tutti, BG, EH, MMI, MMO, RP, LS

#show: doc => verbale(
  titolo: "Verbale riunione",
  data: "2026-12-04",
  versione: false,
  autori: (MMI,),
  mostraRegistro: false,
  redattore: MMI,
  verificatore: LS,
  uso: "Interno",
  stato: "Da verificare",

  tipoRiunione: "Riunione interna",
  luogo: "Canale vocale Discord",
  oraInizio: "14:30",
  oraFine: "15:45",
  responsabile: BG,
  scriba: MMI,
  partecipanti: (
    BG + " (Responsabile)",
    EH + " (Analista)",
    LS + " (Analista)",
    MMO + " (Programmatrice)",
    RP + " (Progettista)",
    MMI + " (Verificatore)",
  ),
  assenti: (),

  ordineDelGiorno: (
    [Stato delle attività del secondo sprint],
    [Dubbi sulla rappresentazione degli attori nei diagrammi dei casi d'uso],
    [Inizializzazione delle issue a inizio sprint],
    [Bot Discord per la trascrizione dei verbali],
    [Orario dell'incontro in presenza con Ergon a Castelfranco],
  ),

  discussione: (
    (
      id: none,
      titolo: "Stato delle attività del secondo sprint",
      descrizione: [
        Il gruppo ha aperto la riunione esaminando lo stato di avanzamento delle attività pianificate per il secondo sprint, confrontando il lavoro svolto con gli obiettivi definiti nella riunione interna del 2026-11-27.

        Per quanto riguarda l'Analisi dei Requisiti, i requisiti funzionali obbligatori sono stati completati dagli Analisti e sono attualmente in fase di verifica, al termine della quale saranno resi disponibili alla consultazione da parte di tutti i membri.

        È inoltre in corso la definizione dei requisiti di qualità, mentre restano ancora da avviare le attività relative ai requisiti funzionali desiderabili, ai requisiti di vincolo e ai casi d'uso. Il gruppo ha evidenziato che tali attività dovranno essere portate avanti con priorità nei giorni rimanenti, considerata la conclusione del secondo sprint prevista per il 2026-12-11.
      ],
      decisione: none,
    ),
    (
      id: 32,
      titolo: "Dubbi sulla rappresentazione degli attori nei diagrammi dei casi d'uso",
      descrizione: [
        Durante la discussione relativa ai casi d'uso sono emersi alcuni dubbi sulla modellazione degli attori nei diagrammi UML, in particolare riguardo al ruolo che determinati attori assumono nell'accesso alle proprie schede.

        Il confronto si è concentrato soprattutto sull'attore denominato "Amministratore" e sui diversi stati in cui esso può trovarsi durante l'interazione con il sistema, aspetto che incide sul modo in cui vengono rappresentati i casi d'uso e le relazioni tra gli attori. In particolare, il dubbio riguardava se i diversi stati dell'Amministratore debbano essere rappresentati come attori distinti oppure come un unico attore, e a quali schede esso possa accedere in ciascuno di tali stati.

        Il gruppo ha ritenuto che la risposta a tali dubbi possa essere individuata attraverso una rilettura più attenta degli appunti raccolti durante le lezioni e degli incontri con la proponente, prima di apportare modifiche ai diagrammi.
      ],
      decisione: "Gli Analisti rileggono con attenzione gli appunti a disposizione per chiarire la rappresentazione dell'attore Amministratore e dei suoi stati; in caso di dubbi persistenti, il gruppo si rivolge al docente per un chiarimento.",
    ),
    (
      id: 33,
      titolo: "Inizializzazione delle issue a inizio sprint",
      descrizione: [
        Il gruppo ha analizzato le modalità con cui sono state create le issue all'inizio del secondo sprint, rilevando come la loro definizione si sia protratta per un periodo di tempo eccessivo e come la descrizione delle etichette (tag) associate non fosse sempre sufficientemente chiara.

        Una creazione delle issue tardiva o poco precisa rende infatti più difficile la distribuzione delle attività tra i membri e il monitoraggio del loro avanzamento nel corso dello sprint.

        Per questo motivo è stata richiesta una descrizione più accurata dei tag utilizzati nelle issue e la definizione di un intervallo di tempo prestabilito entro il quale completare l'inizializzazione delle issue all'avvio di ogni sprint.
      ],
      decisione: "Il gruppo crea le issue relative alle attività pianificate entro i primi due giorni lavorativi di ogni sprint, accompagnandole con una descrizione più accurata dei tag utilizzati.",
    ),
    (
      id: 34,
      titolo: "Bot Discord per la trascrizione dei verbali",
      descrizione: [
        Il gruppo ha discusso la possibilità di automatizzare parte del lavoro di redazione dei verbali interni, che attualmente richiede allo scriba di prendere appunti in modo continuativo durante l'intera riunione, con il rischio di tralasciare dettagli rilevanti della discussione.

        È stata quindi proposta la realizzazione di un bot Discord in Python in grado di registrare l'audio delle riunioni svolte sul canale vocale del gruppo, così da disporre di una registrazione completa da cui ricavare automaticamente una trascrizione testuale a supporto della stesura dei verbali.

        Il gruppo ha ritenuto la proposta utile a ridurre il tempo dedicato alla redazione dei verbali e a migliorarne la completezza e l'accuratezza.
      ],
      decisione: "Il gruppo realizza un bot Discord in Python che registra l'audio delle riunioni interne svolte sul canale vocale e ne produce automaticamente una trascrizione, a supporto della redazione dei verbali.",
    ),
    (
      id: 35,
      titolo: "Orario dell'incontro in presenza con Ergon a Castelfranco",
      descrizione: [
        Il gruppo ha ricevuto da Ergon Informatica S.r.l. la conferma dell'incontro in presenza del 2026-12-14 presso la sede di Castelfranco, insieme alla possibilità di scegliere liberamente l'orario dell'incontro nel corso del pomeriggio.

        Prima di fissare l'orario, il gruppo ha verificato gli orari dei treni disponibili, in modo da garantire la partecipazione dei membri che raggiungeranno la sede con i mezzi pubblici.

        Dopo aver consultato gli orari dei treni, il gruppo ha deciso di proporre a Ergon le 15:00 per l'incontro del 2026-12-14.
      ],
      decisione: "Il gruppo propone a Ergon le ore 15:00 come orario dell'incontro in presenza del 2026-12-14 presso la sede di Castelfranco, in attesa di conferma da parte della proponente.",
    ),
  ),

  statoAzioni: (
    ([A35], [Completata], [Redigere verbale interno del 2026-11-27]),
    ([A36], [Completata], [Redigere verbale esterno del 2026-11-27]),
    ([A37], [Completata], [Aggiungere il documento DDB_2026-11-30]),
    ([A40], [Non iniziata], [Mantenere aggiornato il Glossario (issue \#90)]),
    ([A41], [In attesa dei requisiti], [Aggiornare il Piano di Progetto (issue \#91)]),
    ([A42], [Non iniziata], [Definire i casi d'uso dell'autenticazione (issue \#93)]),
    ([A43], [Non iniziata], [Definire i casi d'uso per la persistenza (issue \#94)]),
    ([A44], [In verifica], [Definire i requisiti funzionali obbligatori (issue \#95)]),
    ([A45], [In attesa dei requisiti], [Testare e valutare le risposte AI in relazione ai dati disponibili (issue \#96)]),
    ([A46], [Non iniziata], [Valutare i framework frontend (issue \#97)]),
    ([A47], [In attesa dei requisiti], [Sperimentare i framework frontend (issue \#98)]),
    ([A48], [Non iniziata], [Valutare le librerie di layout (issue \#99)]),
    ([A49], [Non iniziata], [Valutare le librerie di charting (issue \#100)]),
    ([A50], [Non iniziata], [Definire i requisiti funzionali desiderabili (issue \#102)]),
    ([A51], [In corso], [Definire i requisiti non funzionali (issue \#104)]),
    ([A52], [Non iniziata], [Definire i requisiti di vincolo (issue \#106)]),
  ),

  azioni: (
    (
      [A53],
      [Sperimentare le librerie di charting (issue \#103)],
      RP,
      [2026-12-11],
      [D29],
    ),
    (
      [A54],
      [Sperimentare la libreria di layout (issue \#105)],
      RP,
      [2026-12-11],
      [D29],
    ),
  ),
  doc,
)
