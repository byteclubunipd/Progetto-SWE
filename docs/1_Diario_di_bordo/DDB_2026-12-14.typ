#import "../5_Templates/diario_di_bordo.typ": *

// Nomenclatura: DDB_YYYY-MM-DD.typ, senza versione nel nome.
// Il modello riproduce il mockup Canva in formato 16:9.
#show: diarioDiBordo.with(
  data: "2026-12-14",
  responsabile: EH,
  progressi: (
  "Completata la stesura iniziale dell'Analisi dei Requisiti",
  "Testate diverse librerie di Charting",
  "Testate API con dati ufficiali forniti dall'azienda",
  "Testate API per la creazione automatica di grafici",
  "Definite tecnologie per la creazione dell'interfaccia Frontend"
  ),
  attivita: (
    (contenuto: "Incontro definitivo per l'analisi dei requisiti", scadenza: "2026-12-14"),
    (contenuto: "Chiarire i dubbi emersi dalla prima stesura dell'analisi dei requisiti", scadenza: "2026-12-14"),
    (contenuto: "Decidere definitivamente tech stack da usare per la creazione del prodotto finale", scadenza: "2026-12-23"),
    (contenuto: "Mantenere aggiornata la documentazione tecnica", scadenza: "2026-12-23"),
  ),
  difficolta: (
    "Problemi di salute di 2 componenti su 6",
    "Problemi di salute del referente d'azienda",
    "Erroneamente raggiunto limite di Token della chiave API di Anthropic fornita dalla proponente"
  ),
  dubbi: (
    "Modalità di ripartizione del carico di lavoro per la mancanza di personale, cioè ha senso ripartire il lavoro di una persona sulle altre o semplicemente ritardare la scadenza?",
  ),
)


