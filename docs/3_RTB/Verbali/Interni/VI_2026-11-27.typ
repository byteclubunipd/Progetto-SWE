#import "/docs/5_Templates/verbale.typ": verbale
#import "/docs/5_Templates/base.typ": tutti, BG, EH, MMI, MMO, RP, LS

#show: doc => verbale(
  titolo: "Verbale riunione",
  data: "2026-11-27",
  versione: false,
  autori: (LS,),
  mostraRegistro: false,
  redattore: LS,
  verificatore: MMI,
  uso: "Interno",
  stato: "Da verificare",

  tipoRiunione: "Riunione interna",
  luogo: "Canale vocale Discord",
  oraInizio: "14:30",
  oraFine: "17:00",
  responsabile: RP,
  scriba: LS,
  partecipanti: (RP + " (Responsabile)", EH + " (Amministratore)", BG + " (Analista)", MMI + " (Programmatore)", MMO + " (Progettista)", LS + " (Verificatrice)", ),
  assenti: ("Nessuno", ),

  ordineDelGiorno: (
    [Stato delle attività e attività da concludere],
    [Conclusione del primo sprint],
    [Numero di issue del secondo sprint],
    [Proof of Concept, database e API aziendali],
    [Cambio dei ruoli],
    [Data dell'incontro in presenza con Ergon]
  ),

  discussione: (
    (
      id: 26,
      titolo: "Stato delle attività e attività da concludere",
      descrizione: [
        Il gruppo ha verificato lo stato delle azioni assegnate nei verbali precedenti e ha constatato che sono tutte concluse, comprese l'evidenziazione dei termini del Glossario nei documenti, l'aggiornamento dei template e le bozze di Analisi dei Requisiti, Norme di Progetto, Piano di Progetto e Piano di Qualifica.
        Restano da svolgere soltanto la redazione dei verbali del 2026-11-27 (interno ed esterno) e il documento DDB_2026-11-30.
        È stato inoltre ricordato che i giorni di ritardo delle issue si compilano in automatico, in base alla data di chiusura dell'ultima issue o pull request.
      ],
      decisione: "Le attività rimaste (verbali e DDB_2026-11-30) vengono completate dagli incaricati entro le scadenze indicate nella sezione Azioni da svolgere.",
    ),
    (
      id: 27,
      titolo: "Conclusione del primo sprint",
      descrizione: [
        Il primo sprint, iniziato l'11 novembre 2026, si è concluso con la chiusura di tutte le issue pianificate. Il gruppo ha considerato l'esito dello sprint in vista del SAL con Ergon.
      ],
      decisione: "Il primo sprint è dichiarato concluso.",
    ),
    (
      id: 28,
      titolo: "Numero di issue del secondo sprint",
      descrizione: [
        Il gruppo ha discusso se aumentare il numero di issue del secondo sprint rispetto al primo, in base al carico di lavoro osservato.
        Il secondo sprint inizia il 2026-11-30. Il primo sprint aveva lasciato la domenica come giorno di buffer. Si è osservato che sarebbe utile avere tutte le issue del secondo sprint già definite entro il 2026-12-01.
      ],
      decisione: "Il numero di issue del secondo sprint viene aumentato.",
    ),
    (
      id: 29,
      titolo: "Proof of Concept, database e API aziendali",
      descrizione: [
        Con la conclusione del primo sprint il gruppo ha guardato alle attività del Proof of Concept. È stato osservato che serve un documento che chiarisca cosa deve contenere il Proof of Concept e fino a che punto spingersi, collegando l'obiettivo principale alle attività da svolgere.
        Il gruppo ha inoltre ripreso il database e le API messi a disposizione da Ergon, già configurati e testati nel primo sprint, e le modalità di uso delle chiavi API stabilite nella riunione del 2026-11-20.
      ],
      decisione: "Le attività del Proof of Concept vengono pianificate nelle issue del secondo sprint, a partire dal database e dalle API messi a disposizione da Ergon.",
    ),
    (
      id: 30,
      titolo: "Cambio dei ruoli",
      descrizione: [
        In vista del secondo sprint il gruppo ha ruotato i ruoli, nel rispetto delle regole di rotazione.
      ],
      decisione: "Bruno Grimaldi è il nuovo Responsabile.",
    ),
    (
      id: 31,
      titolo: "Incontro in presenza con Ergon",
      descrizione: [
        Il gruppo ha discusso la data dell'incontro in presenza con Ergon e ha individuato come data preferibile il 2026-12-18. La data dovrà essere concordata con Ergon in base alla loro disponibilità.
      ],
      decisione: "Il gruppo concorda con Ergon la data dell'incontro in presenza, proponendo il 2026-12-18.",
    ),
  ),

  statoAzioni: (
    ([A13], [Completata], [Allineare vista web]),
    ([A14], [Completata], [Bozza Analisi dei requisiti]),
    ([A15], [Completata], [Bozza Norme di Progetto]),
    ([A16], [Completata], [Bozza Piano di Progetto]),
    ([A17], [Completata], [Bozza Piano di Qualifica]),
    ([A18], [Completata], [Redazione Glossario]),
    ([A20], [Completata], [Creare e testare il database relazionale con i dati CSV tramite Python e testare le chiavi API tramite FastAPI fornite dall'azienda]),
    ([A24], [Completata], [Studiare la tecnologia Tailwind CSS e individuare eventuali alternative comuni al gruppo]),
    ([A25], [Completata], [Testare la tecnologia Tailwind CSS]),
    ([A26], [Completata], [Ricercare le fonti ufficiali per le tecnologie da utilizzare]),
    ([A28], [Completata], [Preparare diario di bordo del 2026-11-23]),
    ([A29], [Completata], [Redigere verbale interno del 2026-11-20]),
    ([A30], [Completata], [Evidenziare termini da glossario nel Piano di Progetto]),
    ([A31], [Completata], [Evidenziare termini da glossario nelle Norme di Progetto]),
    ([A32], [Completata], [Evidenziare termini da glossario nell'Analisi dei requisiti]),
    ([A33], [Completata], [Aggiornare i template in modo da supportare i termini da glossario]),
    ([A34], [Completata], [Inserire il file .env.example come placeholder per il file delle chiavi API]),
  ),

  azioni: (
    (
      [A35],
      [Redigere verbale interno del 2026-11-27],
      LS,
      [2026-12-02],
      [---],
    ),
    (
      [A36],
      [Redigere verbale esterno del 2026-11-27],
      MMO,
      [2026-12-02],
      [---],
    ),
    (
      [A37],
      [Aggiungere il documento DDB_2026-11-30],
      BG,
      [2026-11-29],
      [D26],
    ),
  ),

  doc,
)