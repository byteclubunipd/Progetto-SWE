#import "../5_Templates/diario_di_bordo.typ": *

// Nomenclatura: DDB_YYYY-MM-DD.typ, senza versione nel nome.
// Il modello riproduce il mockup Canva in formato 16:9.
#show: diarioDiBordo.with(
  data: "2026-11-30",
  responsabile: BG,
  progressi: (
  "Avanzamento e pre-disposizione al futuro di analisi dei requisiti, norme di progetto e piano di progetto",
  "Aggiornato glossario: link + ancora al termine nel documento, aggiunti i plurali dei termini",
  "Implementato il glossario nel template per documenti",
  "Segnati i termini che rimandano al glossario nei vari documenti",
  "Ricevuto CSV e chiavi API dalla proponente",
  "Studiato e sperimentato Tailwind CSS",
  "Studiato e testato il CSV tramite file Python",
  "Testate chiavi API tramite FastAPI",
  "Pubblicato verbale interno del 2026-11-20",
  "Svolto incontro con Ergon (in attesa di firma per pubblicare VE)",
  "Completata milestone M1 - Analisi e organizzazione",
  ),
  attivita: (
    (contenuto: "Pubblicare verbale esterno del 2026-11-27", scadenza: "2026-12-01"),
    (contenuto: "Consolidare requisiti, vincoli e criteri di accettazione", scadenza: "2026-12-14"),
    (contenuto: "Individuare, studiare, sperimentare e valutare tecnologie, framework e le librerie", scadenza: "2026-12-14"),
    (contenuto: "Mantenere aggiornata la documentazione tecnica", scadenza: "2026-12-14"),
  ),
  difficolta: (
    "Organizzare date di incontro interne ed esterne nel mese di dicembre tra impegni lavorativi, sessione, vacanze e impegni personali",
  ),
  dubbi: (
    "Mantenere il glossario in un branch separato e aggiornarlo periodicamente negli altri o trovare un modo di averlo aggiornato contemporaneamente in tutti i branch",
    "Chiariti con referente Ergon: limite utilizzo token, che modelli LLM testare",
  ),
)


