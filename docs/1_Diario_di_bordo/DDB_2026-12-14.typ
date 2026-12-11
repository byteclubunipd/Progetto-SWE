#import "../5_Templates/diario_di_bordo.typ": *

// Nomenclatura: DDB_YYYY-MM-DD.typ, senza versione nel nome.
// Il modello riproduce il mockup Canva in formato 16:9.
#show: diarioDiBordo.with(
  data: "2026-12-14",
  responsabile: EH,
  progressi: (
  "Completata la stesura dell'Analisi dei Requisiti",
  "Testate diverse librerie di Charting",
  "Testate API con dati ufficiali forniti dall'azienda",
  "Testate API per la creazione automatica di grafici",
  "Definite tecnologie per la creazione dell'interfaccia Frontend"
  ),
  attivita: (
    (contenuto: "", scadenza: ""),
    (contenuto: "", scadenza: "2026-12-14"),
    (contenuto: "Individuare, studiare, sperimentare e valutare tecnologie, framework e le librerie", scadenza: "2026-12-14"),
    (contenuto: "Mantenere aggiornata la documentazione tecnica", scadenza: "2026-12-14"),
  ),
  difficolta: (
    "Problemi di salute di 2 componenti su 6",
    "Problemi di salute del referente d'azienda",
    "Erroneamente raggiunto limite di Token della chiave API di Anthropic fornita dalla proponente"
  ),
  dubbi: (
    "",
  ),
)


