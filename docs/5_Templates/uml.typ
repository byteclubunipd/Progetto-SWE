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
//       cornice: [UC_01 - Autenticazione],
//       racchiudi: (<uc1>, <uc2>),
//       attore((0, 0), "Utente", <utente>),
//       caso-uso((1, 0), "UC_01", "Autenticazione", <uc1>),
//       caso-uso((2, 0), "UC_02", "Errore", <uc2>),
//       associazione(<utente>, <uc1>),
//       estende(<uc2>, <uc1>, condizione: [Credenziali non valide], nota: (2, 1)),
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
//   associazione(a, b), includi(a, b), generalizza(figlio, padre)
//   estende(a, b)                          estensione
//   estende(a, b, condizione: [..], nota: (x, y))
//                                          estensione con la condizione in una nota
// ============================================================================

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

// ---------------------------------------------------------------------------
// Stile condiviso: modificare qui per cambiare tutti i diagrammi.
// ---------------------------------------------------------------------------
// I valori vivono in base.typ (palette dei documenti); qui sono solo alias.
#import "/docs/5_Templates/base.typ": diagrammaRiempimento, diagrammaRiempimentoSecondario, diagrammaTrattoPrincipale, diagrammaTrattoLinea, diagrammaTrattoSistema, diagrammaTrattoTratteggiato, diagrammaTrattoPallini, diagrammaTesto, diagrammaTestoEtichetta, diagrammaTestoTitolo
#let uml-riempimento = diagrammaRiempimento
#let uml-riempimento-sistema = diagrammaRiempimentoSecondario
#let uml-tratto-uc = diagrammaTrattoPrincipale
#let uml-tratto-linea = diagrammaTrattoLinea
#let uml-tratto-sistema = diagrammaTrattoSistema
#let uml-tratto-tratteggiato = diagrammaTrattoTratteggiato
#let uml-tratto-pallini = diagrammaTrattoPallini
// Punta delle frecce tratteggiate: due segmenti dritti.
#let uml-punta = (inherit: "straight", size: 9, sharpness: 25deg)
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

// Nota UML (foglietto con l'angolo piegato) che contiene una condizione.
#let uml-larghezza-nota = 38mm
#let _foglietto(condizione) = context {
  let piega = 8pt
  let corpo = box(width: uml-larghezza-nota, inset: 8pt, align(center, {
    set text(size: uml-dimensione-etichetta)
    set par(justify: false, leading: 0.5em)
    [Condizione: \ #condizione]
  }))
  let (width: w, height: h) = measure(corpo)
  box(width: w, height: h, {
    place(top + left, polygon(
      fill: white, stroke: uml-tratto-linea,
      (0pt, 0pt), (w - piega, 0pt), (w, piega), (w, h), (0pt, h),
    ))
    place(top + left, polygon(
      fill: uml-riempimento-sistema, stroke: uml-tratto-linea,
      (w - piega, 0pt), (w - piega, piega), (w, piega),
    ))
    place(top + left, corpo)
  })
}

// `a` estende `b`: la freccia parte da `a` e punta a `b`.
// `condizione` e `nota` insieme: la condizione viene scritta in una nota posta alle
// coordinate `nota` e collegata a pallini alla metà della freccia. La nota entra da sola nel
// riquadro di sistema, non va messa in `racchiudi`.
// Senza `nota`, l'eventuale condizione resta scritta sotto «extend», tra quadre;
// in quel caso `lato` sceglie da che parte della freccia sta l'etichetta.
#let estende(a, b, condizione: none, nota: none, lato: right) = {
  if nota == none {
    return edge(
      a, b, marks: (none, uml-punta),
      stroke: uml-tratto-tratteggiato,
      label: _etichetta-relazione("extend", condizione),
      label-side: lato,
      label-sep: 5pt,
    )
  }
  assert(condizione != none, message: "estende: `nota` richiede anche `condizione`")
  let id-nota = label(str(a) + "-condizione")
  (
    edge(id-nota, (a, 50%, b), "-", stroke: uml-tratto-pallini),
    node(nota, name: id-nota, stroke: none, inset: 0pt, _foglietto(condizione)),
    edge(
      a, b, marks: (none, uml-punta),
      stroke: uml-tratto-tratteggiato,
      label: text(size: uml-dimensione-etichetta)[«extend»],
      label-side: center,
      label-fill: white,
    ),
  )
}

// `a` include `b`: la freccia parte da `a` e punta a `b`.
#let includi(a, b, lato: right) = edge(
  a, b, marks: (none, uml-punta),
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

// Bordo del riquadro di sistema con la linguetta in alto a sinistra (frame UML).
#let _forma-cornice(titolo, larghezza, altezza) = (node, extrude) => {
  let draw = fletcher.cetz.draw
  let (w, h) = node.size.map(d => d / 2 + extrude)
  let taglio = 7pt
  draw.rect((-w, -h), (+w, +h))
  draw.line(
    (-w, h), (-w + larghezza, h), (-w + larghezza, h - altezza + taglio),
    (-w + larghezza - taglio, h - altezza), (-w, h - altezza),
    close: true, fill: white,
  )
  draw.content((-w + larghezza / 2, h - altezza / 2), titolo)
}

// `nome-sistema`: nome del sistema, scritto fuori dal riquadro in alto a destra.
// `cornice`: testo della linguetta in alto a sinistra, cioè il caso d'uso (o il gruppo
//   di casi d'uso) che il diagramma descrive. Senza, il riquadro non ha linguetta.
// `racchiudi`: id dei casi d'uso interni al riquadro (gli attori restano fuori).
// `titolo-pos`: coordinate dello spazio riservato alla linguetta, di solito sopra il primo caso d'uso.
//   Ignorato se non c'è `cornice`.
// `scala-minima`: riduzione massima consentita per far stare il diagramma nella pagina.
// `elementi`: attori, casi d'uso, riquadri e relazioni.
#let diagramma-uc(
  nome-sistema,
  cornice: none,
  racchiudi: (),
  titolo-pos: (1, -0.6),
  spazio: (36mm, 20mm),
  scala-minima: uml-scala-minima,
  ..elementi,
) = context {
  // `riquadro` e `estende` possono restituire più elementi: vanno appiattiti.
  let lista = elementi.pos().flatten()
  let note = lista.filter(e => (
    e.func() == metadata
      and e.value.at("class", default: none) == "node"
      and type(e.value.at("name", default: none)) == label
      and str(e.value.name).ends-with("-condizione")
  )).map(e => e.value.name)

  let titolo = if cornice != none {
    text(size: uml-dimensione-testo, weight: "bold", cornice)
  }
  let misura = measure(titolo)
  let larghezza = misura.width + 26pt
  let altezza = misura.height + 14pt
  let forma = if cornice == none { fletcher.shapes.rect } else {
    _forma-cornice(titolo, larghezza, altezza)
  }

  let disegno = diagram(
    spacing: spazio,
    node-inset: 0pt,
    ..lista,
    // Lo spazio per la linguetta si riserva solo se la linguetta c'è.
    ..if cornice != none {(
      node(titolo-pos, name: <uml-titolo-sistema>, stroke: none,
        box(width: calc.max(1pt, larghezza - 28pt), height: altezza)),
    )},
    node(
      enclose: racchiudi + note + if cornice != none { (<uml-titolo-sistema>,) } else { () },
      shape: forma,
      snap: false,
      // Sempre dietro a tutti i riquadri interni.
      layer: -10,
      fill: uml-riempimento-sistema,
      stroke: uml-tratto-sistema,
      inset: 14pt,
    ),
  )
  let nome = text(size: uml-dimensione-titolo, weight: "bold", nome-sistema)
  let larghezza-totale = calc.max(measure(disegno).width, measure(nome).width)
  _adatta-larghezza(scala-minima, box(width: larghezza-totale, stack(
    spacing: 5pt,
    align(right, nome),
    disegno,
  )))
}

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
