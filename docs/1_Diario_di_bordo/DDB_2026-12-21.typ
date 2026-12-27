#import "../5_Templates/diario_di_bordo.typ": *

// Nomenclatura: DDB_YYYY-MM-DD.typ, senza versione nel nome.
// Diario speciale: oltre alle sezioni consuete contiene il piano delle
// attività fino al 2027-01-31, con intensità di impegno e milestone,
// come richiesto dal docente per il diario di bordo del 2026-12-21.
#let data = "2026-12-21"
#let responsabile = EH
#set document(title: "Diario di bordo " + data)

#let progressi = (
  "Redatti e verificati i verbali interno ed esterno del 2026-12-14",
  "Rivisti i casi d'uso di autenticazione e persistenza e aggiunti quelli dal 12 al 16",
  "Aggiunti al template dell'Analisi dei Requisiti tabelle di tracciamento automatiche e diagrammi delle attività",
  "Aggiornati i diagrammi dei casi d'uso in base ai nuovi requisiti",
  "Corretti i grafici di burndown e Gantt del Piano di Progetto",
  "PoC: sperimentate le schede KPI e le prime mappe geografiche",
)

#let attivita = (
  (contenuto: "Completare e approvare l'Analisi dei Requisiti", scadenza: "2026-12-23"),
  (contenuto: "Concludere le sperimentazioni del PoC dello sprint 3", scadenza: "2026-12-23"),
  (contenuto: "Incontro SAL con Ergon per chiarire i dubbi sui requisiti", scadenza: "2026-12-23"),
  (contenuto: "Aggiornare il Piano di Progetto con la pianificazione fino a fine RTB", scadenza: "2026-12-31"),
)

#let difficolta = (
  "Sovrapposizione tra la fine della RTB, le festività e gli esami di gennaio",
  "Alcuni requisiti (es. confronto KPI tra periodi) restano in attesa di risposta da parte della proponente",
)

#let dubbi = (
  "Come modellare il layer AI nei casi d'uso: duplicare ogni caso d'uso per l'azione svolta tramite AI o usare l'AI come attore secondario?",
  "Granularità dei casi d'uso dei grafici: uno per ogni tipo di grafico o uno generico?",
)

// Righe del piano fino al 2027-01-31.
#let piano = (
  ("12-21 – 12-23", "Alto", [Chiusura dell'Analisi dei Requisiti, scelta definitiva delle tecnologie, SAL con Ergon → *M2*]),
  ("12-24 – 01-03", "Ridotto", [Festività: nessuna riunione, avanzamento del PoC secondo disponibilità]),
  ("01-04 – 01-17", "Alto", [Sprint 4: completamento del PoC, Piano di Qualifica e Norme di Progetto]),
  ("01-18 – 01-22", "Ridotto", [Esami (2027-01-20 e 2027-01-22): verifica e rifinitura dei documenti → *M3*]),
  ("01-25 – 01-31", "Medio", [Preparazione della presentazione e candidatura alla revisione RTB]),
)

#let pianoGrid(righe) = {
  let cella(body, size: 17pt) = text(font: bodyFont, size: size, fill: whiteText)[#body]
  let titolo(body) = text(font: bodyFont, size: 19pt, weight: "bold", fill: whiteText)[#body]
  grid(
    columns: (1.6in, 1.35in, 1fr),
    column-gutter: 0.22in,
    row-gutter: 0.13in,
    titolo[PERIODO], titolo[IMPEGNO], titolo[OBIETTIVI],
    ..righe.map(r => (cella(r.at(0)), cella(r.at(1)), cella(r.at(2)))).flatten(),
  )
}

#let milestone = (
  [*M2 – 2026-12-23:* Analisi dei Requisiti completa e approvata, tecnologie definitive],
  [*M3 – 2027-01-22:* PoC completo e documenti RTB pronti per la revisione],
  [*Revisione RTB:* obiettivo nella settimana dal 2027-01-25, compatibilmente con le date disponibili; chiusura della RTB entro il 2027-02-03],
)

#cover(data, responsabile)

#context {
  for chunk in paginateList(progressi) {
    contentPage(data, "Progressi raggiunti nel periodo trascorso",
      [#panel(itemList(chunk, top: 0in, indent: -0.32in))])
  }
}

#context {
  for chunk in paginateActivities(attivita, data) {
    contentPage(data, "Attività programmate nel prossimo periodo",
      [#panel(activityGrid(chunk, data))], variante: "centro3")
  }
}

#contentPage(data, "Piano fino al 31 gennaio 2027",
  [#panel(pianoGrid(piano))], variante: "centro3")

#contentPage(data, "Milestone",
  [#panel(itemList(milestone, size: 21pt, top: 0in, indent: -0.32in, spacing: 0.24in))])

#context {
  for pair in paginateDifficulties(difficolta, dubbi) {
    contentPage(data, "Difficoltà e dubbi",
      [#panel(difficultyBody(pair.at(0), pair.at(1)))], variante: "sinistra")
  }
}

#cover(data, responsabile, title: [GRAZIE PER #linebreak() L’ASCOLTO], showGroup: false)
