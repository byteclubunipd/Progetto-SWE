// ============================================================================
// Template per i diagrammi UML dei casi d'uso, basato su fletcher.
//
// Uso (esempio):
//
//   #import "/docs/5_Templates/uml.typ": *
//
//   #figure(
//     diagramma-uc(
//       "SmartDashboard",
//       racchiudi: (<uc1>, <uc2>),
//       attore((0, 0), "Utente", <utente>),
//       caso-uso((1, 0), "UC_01", "Autenticazione", <uc1>),
//       caso-uso((2, 0), "UC_02", "Errore", <uc2>),
//       associazione(<utente>, <uc1>),
//       estende(<uc2>, <uc1>, condizione: "credenziali non valide"),
//     ),
//     caption: [Casi d'uso relativi all'autenticazione],
//   )
//
// Le coordinate (x, y) sono celle di una griglia: x cresce verso destra,
// y verso il basso. La distanza tra le celle si regola con `spazio`.
//
// Elementi disponibili:
//   attore(pos, nome, id)                  attore umano (omino)
//   attore-sistema(pos, nome, id)          attore non umano (servizio esterno)
//   caso-uso(pos, codice, titolo, id)      caso d'uso
//   riquadro(nome, id, racchiudi: (..), titolo-pos: (x, y))
//                                          sottosistema, annidabile
//   associazione(a, b), includi(a, b), estende(a, b), generalizza(figlio, padre)
// ============================================================================// ============================================================================

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

// ---------------------------------------------------------------------------
// Stile condiviso: modificare qui per cambiare tutti i diagrammi.
// ---------------------------------------------------------------------------
// I valori vivono in base.typ (palette dei documenti); qui sono solo alias.
#import "/docs/5_Templates/base.typ": diagrammaRiempimento, diagrammaRiempimentoSecondario, diagrammaTrattoPrincipale, diagrammaTrattoLinea, diagrammaTrattoSistema, diagrammaTrattoTratteggiato, diagrammaTesto, diagrammaTestoEtichetta, diagrammaTestoTitolo
#let uml-riempimento = diagrammaRiempimento
#let uml-riempimento-sistema = diagrammaRiempimentoSecondario
#let uml-tratto-uc = diagrammaTrattoPrincipale
#let uml-tratto-linea = diagrammaTrattoLinea
#let uml-tratto-sistema = diagrammaTrattoSistema
#let uml-tratto-tratteggiato = diagrammaTrattoTratteggiato
#let uml-dimensione-testo = diagrammaTesto
#let uml-dimensione-etichetta = diagrammaTestoEtichetta
#let uml-dimensione-titolo = diagrammaTestoTitolo
// Scala minima: sotto questa soglia il testo (9pt) scenderebbe sotto ~6pt e sarebbe illeggibile.
#let uml-scala-minima = 70%

// ---------------------------------------------------------------------------
// Elementi
// ---------------------------------------------------------------------------

// Attore: omino stilizzato con il nome sotto.
#let attore(pos, nome, id) = node(pos, name: id, stroke: none, inset: 2pt)[
  #set text(size: uml-dimensione-testo)
  #stack(
    dir: ttb,
    spacing: 4pt,
    box(width: 24pt, height: 38pt, {
      // Coordinate esplicite (start/end) relative all'angolo in alto a sinistra:
      // con `place` + `angle` le gambe verrebbero centrate sul loro riquadro e risulterebbero storte.
      place(top + left, dx: 7pt, circle(radius: 5pt, stroke: uml-tratto-linea))
      place(top + left, line(start: (12pt, 10pt), end: (12pt, 25pt), stroke: uml-tratto-linea))
      place(top + left, line(start: (2pt, 15pt), end: (22pt, 15pt), stroke: uml-tratto-linea))
      place(top + left, line(start: (12pt, 25pt), end: (4pt, 38pt), stroke: uml-tratto-linea))
      place(top + left, line(start: (12pt, 25pt), end: (20pt, 38pt), stroke: uml-tratto-linea))
    }),
    align(center, nome),
  )
]

// Attore di sistema: attore non umano (servizio o sistema esterno), reso come
// rettangolo con lo stereotipo «system».
#let attore-sistema(pos, nome, id) = node(
  pos,
  name: id,
  shape: fletcher.shapes.rect,
  fill: white,
  stroke: uml-tratto-linea,
  inset: 8pt,
)[
  #set text(size: uml-dimensione-testo)
  #align(center)[#text(size: uml-dimensione-etichetta)[«system»] \ #nome]
]

// Caso d'uso: ellisse con codice in grassetto e titolo.
#let caso-uso(pos, codice, titolo, id) = node(
  pos,
  name: id,
  shape: fletcher.shapes.ellipse,
  fill: uml-riempimento,
  stroke: uml-tratto-uc,
  inset: 13pt,
)[
  #set text(size: uml-dimensione-testo)
  #align(center)[*#codice* \ #titolo]
]

// ---------------------------------------------------------------------------
// Relazioni
// ---------------------------------------------------------------------------

// Associazione attore - caso d'uso.
#let associazione(a, b) = edge(a, b, "-", stroke: uml-tratto-linea)

// Etichetta di una relazione tratteggiata: «tipo» e, se presente, [condizione].
#let uml-larghezza-etichetta = 38mm
#let _etichetta-relazione(tipo, condizione) = box(width: uml-larghezza-etichetta, align(center, text(size: uml-dimensione-etichetta)[
  «#tipo»
  #if condizione != none [ \ [#condizione]]
]))

// `a` estende `b`: la freccia parte da `a` e punta a `b`.
// `lato`: da che parte della freccia sta l'etichetta, rispetto al verso della freccia
// (`right` = sopra se la freccia va verso sinistra, `left` = sopra se va verso destra).
#let estende(a, b, condizione: none, lato: right) = edge(
  a, b, "-->",
  stroke: uml-tratto-tratteggiato,
  label: _etichetta-relazione("extend", condizione),
  label-side: lato,
  label-sep: 5pt,
)

// `a` include `b`: la freccia parte da `a` e punta a `b`.
#let includi(a, b, lato: right) = edge(
  a, b, "-->",
  stroke: uml-tratto-tratteggiato,
  label: _etichetta-relazione("include", none),
  label-side: lato,
  label-sep: 5pt,
)

// Generalizzazione: `figlio` specializza `padre` (freccia a triangolo vuoto).
#let generalizza(figlio, padre) = edge(
  figlio, padre,
  marks: (none, (inherit: "stealth", stealth: 0, fill: white, stroke: auto, size: 11, angle: 28deg)),
  stroke: uml-tratto-linea,
)

// ---------------------------------------------------------------------------
// Riquadri
// ---------------------------------------------------------------------------

// Sottosistema da disegnare dentro un diagramma, attorno agli elementi in `racchiudi`.
// `titolo-pos`: coordinate del titolo, di solito sopra il primo elemento racchiuso.
// Per annidare due riquadri, l'id di quello interno va in `racchiudi` di quello
// esterno e l'esterno deve avere un `livello` più alto (viene disegnato più sotto).
// Il riquadro più esterno del diagramma deve racchiudere gli id dei riquadri interni.
#let riquadro(nome, id, racchiudi: (), titolo-pos: (1, -0.6), livello: 1) = {
  let id-titolo = label(str(id) + "-titolo")
  (
    node(titolo-pos, name: id-titolo, stroke: none,
      text(size: uml-dimensione-testo, weight: "bold")[#nome]),
    node(
      enclose: racchiudi + (id-titolo,),
      name: id,
      snap: false,
      layer: -livello,
      fill: white,
      stroke: uml-tratto-sistema,
      inset: 10pt,
    ),
  )
}

// ---------------------------------------------------------------------------
// Diagramma completo
// ---------------------------------------------------------------------------

// Riduce il diagramma alla larghezza disponibile se è più largo della pagina.
#let _adatta-larghezza(scala-minima, contenuto) = layout(size => {
  let m = measure(contenuto)
  let f = calc.min(1, size.width / m.width)
  // Se serve ridurre sotto la scala minima il diagramma è troppo largo: va semplificato o spezzato.
  assert(f * 100% >= scala-minima,
    message: "diagramma troppo largo (scala " + str(calc.round(f * 100)) + "%): ridurre `spazio` o spezzarlo in due")
  scale(f * 100%, reflow: true, contenuto)
})

// `nome-sistema`: titolo del riquadro di sistema.
// `racchiudi`: id dei casi d'uso interni al riquadro (gli attori restano fuori).
// `titolo-pos`: coordinate del titolo, di solito sopra il primo caso d'uso.
// `scala-minima`: riduzione massima consentita per far stare il diagramma nella pagina.
// `elementi`: attori, casi d'uso, riquadri e relazioni.
#let diagramma-uc(
  nome-sistema,
  racchiudi: (),
  titolo-pos: (1, -0.6),
  spazio: (36mm, 20mm),
  scala-minima: uml-scala-minima,
  ..elementi,
) = _adatta-larghezza(scala-minima, diagram(
  spacing: spazio,
  node-inset: 0pt,
  // `riquadro` restituisce una coppia di nodi: va appiattita tra gli altri elementi.
  ..elementi.pos().flatten(),
  node(titolo-pos, name: <uml-titolo-sistema>, stroke: none,
    text(size: uml-dimensione-titolo, weight: "bold")[#nome-sistema]),
  node(
    enclose: racchiudi + (<uml-titolo-sistema>,),
    snap: false,
    // Sempre dietro a tutti i riquadri interni.
    layer: -10,
    fill: uml-riempimento-sistema,
    stroke: uml-tratto-sistema,
    inset: 14pt,
  ),
))

// Diagramma di soli attori (con eventuali generalizzazioni), senza riquadro di sistema.
#let diagramma-attori(
  spazio: (40mm, 18mm),
  scala-minima: uml-scala-minima,
  ..elementi,
) = _adatta-larghezza(scala-minima, diagram(
  spacing: spazio,
  node-inset: 0pt,
  ..elementi.pos(),
))
