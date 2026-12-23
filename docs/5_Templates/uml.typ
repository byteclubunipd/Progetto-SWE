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
//   caso-uso-da(casi, pos, id)             caso d'uso con codice e titolo letti dai dati
//   riquadro(nome, id, racchiudi: (..), titolo-pos: (x, y))
//                                          sottosistema, annidabile
//   associazione(a, b), includi(a, b), generalizza(figlio, padre)
//   associazione(a, b, mira: (x, y))      linea agganciata a `b` dal lato di (x, y)
//   estende(a, b)                          estensione
//   estende(a, b, condizione: [..], nota: (x, y))
//                                          estensione con la condizione in una nota
//
// Diagrammi composti automaticamente a partire dai dati dei casi d'uso:
//   diagramma-generale-uc(..)              tutti i casi d'uso, divisi per area
//   diagramma-dettaglio-uc(..)             un caso d'uso e i suoi sottocasi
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

// Contorno dell'attore usato per agganciare le linee (non è disegnato): stretto
// quanto l'omino nella parte alta, largo quanto il nome nella parte bassa. Con il
// rettangolo dell'intero nodo, largo quanto il nome, le linee orizzontali
// partirebbero lontano dall'omino.
#let _forma-attore = (node, extrude) => {
  let (w, h) = node.size.map(d => d / 2 + extrude)
  // Omino: 24pt × 38pt sotto il margine interno di 2pt; poi 4pt di spazio e il nome.
  let omino = 12pt + extrude
  let sotto-omino = h - extrude - 2pt - 38pt - 2pt
  fletcher.cetz.draw.line(
    (-omino, h), (omino, h), (omino, sotto-omino), (w, sotto-omino),
    (w, -h), (-w, -h), (-w, sotto-omino), (-omino, sotto-omino),
    close: true,
  )
}

// Attore: omino stilizzato con il nome sotto.
#let attore(pos, nome, id) = node(pos, name: id, shape: _forma-attore, stroke: none, inset: 2pt)[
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

// Titolo di un caso d'uso letto dai suoi dati (servono `id` e `titolo`).
#let _titolo-uc(casi, id) = {
  let trovati = casi.filter(c => c.id == id)
  assert(trovati.len() == 1, message: "diagramma: UC_" + id + " non esiste tra i casi d'uso")
  trovati.first().titolo
}

// Ellisse che contiene davvero il testo. fletcher inscrive l'ellisse nel riquadro
// del nodo (testo più margine): gli angoli del testo possono uscirne quando la riga
// più lunga è la prima o l'ultima. Qui i raggi sono ingranditi quanto basta perché
// gli angoli del testo, a `margine` dal bordo del riquadro, cadano dentro l'ellisse
// con almeno `scarto` di distanza dal bordo.
#let _forma-ellisse-uc(margine, scarto: 4pt) = (node, extrude) => {
  let (a, b) = node.size.map(d => d / 2)
  let (x, y) = (a - margine + scarto, b - margine + scarto)
  let s = calc.max(1, calc.sqrt(calc.pow(x / a, 2) + calc.pow(y / b, 2)))
  fletcher.cetz.draw.circle((0, 0), radius: (a * s + extrude, b * s + extrude))
}

// Ellisse di larghezza fissa: il titolo va a capo da solo.
// `larghezza` è la larghezza del testo. Il nodo ha le dimensioni dell'ellisse intera
// (testo, margine e ingrandimento per gli angoli): così il riquadro di sistema che la
// racchiude e le linee che la raggiungono partono dal suo bordo vero.
#let _forma-ellisse-esatta = (node, extrude) => {
  let (a, b) = node.size.map(d => d / 2)
  fletcher.cetz.draw.circle((0, 0), radius: (a + extrude, b + extrude))
}
#let _ellisse-uc(pos, nome, codice, titolo, larghezza) = node(
  pos,
  name: nome,
  shape: _forma-ellisse-esatta,
  fill: uml-riempimento,
  stroke: uml-tratto-uc,
  inset: 0pt,
  context {
    let margine = 10pt
    let scarto = 4pt
    let corpo = box(width: larghezza, {
      set text(size: uml-dimensione-testo)
      set par(justify: false, leading: 0.5em)
      align(center)[*#codice* \ #titolo]
    })
    let m = measure(corpo)
    let (a, b) = ((m.width + 2 * margine) / 2, (m.height + 2 * margine) / 2)
    let (x, y) = (a - margine + scarto, b - margine + scarto)
    let s = calc.max(1, calc.sqrt(calc.pow(x / a, 2) + calc.pow(y / b, 2)))
    box(width: 2 * a * s, height: 2 * b * s, align(center + horizon, corpo))
  },
)

// Caso d'uso con codice e titolo letti dai dati, così il diagramma resta allineato
// alla scheda. Il nodo si chiama <ucID>, con il punto sostituito da un trattino
// (ad esempio <uc04> o <uc06-1>).
#let caso-uso-da(casi, pos, id, larghezza: 42mm) = _ellisse-uc(
  pos, label("uc" + id.replace(".", "-")), "UC_" + id, _titolo-uc(casi, id), larghezza,
)

// ---------------------------------------------------------------------------
// Relazioni
// ---------------------------------------------------------------------------

// Associazione attore - caso d'uso.
// `mira`: coordinate di un punto dentro `b` verso cui tracciare la linea, che resta
// tagliata sul bordo di `b`. Serve a spostare il punto di aggancio, ad esempio in
// basso a sinistra, quando la linea verso il centro sfiorerebbe un'ellisse vicina.
#let associazione(a, b, mira: none) = if mira == none {
  edge(a, b, "-", stroke: uml-tratto-linea)
} else {
  edge(a, mira, "-", snap-to: (auto, b), stroke: uml-tratto-linea)
}

// Etichetta di una relazione tratteggiata: «tipo» e, se presente, [condizione].
#let uml-larghezza-etichetta = 38mm
#let _etichetta-relazione(tipo, condizione) = box(width: uml-larghezza-etichetta, align(center, text(size: uml-dimensione-etichetta)[
  «#tipo»
  #if condizione != none [ \ [#condizione]]
]))

// Nota UML (foglietto con l'angolo piegato) che contiene una condizione.
#let uml-larghezza-nota = 38mm
#let _foglietto(condizione, larghezza: uml-larghezza-nota) = context {
  let piega = 8pt
  let corpo = box(width: larghezza, inset: 8pt, align(center, {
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
  // Il nome contiene entrambi i casi d'uso: un caso che ne estende due ha due note distinte.
  let id-nota = label(str(a) + "-" + str(b) + "-condizione")
  (
    edge(id-nota, (a, 50%, b), "-", stroke: uml-tratto-pallini),
    node(nota, name: id-nota, shape: fletcher.shapes.rect, stroke: none, inset: 0pt, _foglietto(condizione)),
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
#let generalizza(figlio, padre, livello: 0) = edge(
  figlio, padre,
  layer: livello,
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

// Riduce il diagramma se è più largo o più alto della pagina.
#let _adatta-larghezza(scala-minima, contenuto) = layout(size => {
  let m = measure(contenuto)
  // In altezza si lascia il posto per la didascalia.
  let altezza = if size.height.pt().is-infinite() { m.height } else { size.height - 30pt }
  let f = calc.min(1, size.width / m.width, altezza / m.height)
  // Se serve ridurre sotto la scala minima il diagramma è troppo largo: va semplificato o spezzato.
  assert(f * 100% >= scala-minima,
    message: "diagramma troppo grande per la pagina (scala " + str(calc.round(f * 100)) + "%): ridurre `spazio` o spezzarlo in due")
  scale(f * 100%, reflow: true, contenuto)
})

// Bordo del riquadro di sistema, con il nome del sistema sopra l'angolo in alto a
// destra e, se c'è `titolo`, la linguetta in alto a sinistra (frame UML).
// Il nome è disegnato rispetto al riquadro e non al diagramma: gli attori esterni,
// come quelli «system» a destra, non lo spostano.
#let _forma-sistema(nome, titolo, larghezza, altezza) = (node, extrude) => {
  let draw = fletcher.cetz.draw
  let (w, h) = node.size.map(d => d / 2 + extrude)
  let taglio = 7pt
  draw.rect((-w, -h), (+w, +h))
  if titolo != none {
    draw.line(
      (-w, h), (-w + larghezza, h), (-w + larghezza, h - altezza + taglio),
      (-w + larghezza - taglio, h - altezza), (-w, h - altezza),
      close: true, fill: white,
    )
    draw.content((-w + larghezza / 2, h - altezza / 2), titolo)
  }
  if extrude == 0pt { draw.content((w, h + 5pt), nome, anchor: "south-east") }
}

// `nome-sistema`: nome del sistema, scritto sopra il riquadro, in alto a destra.
// `cornice`: testo della linguetta in alto a sinistra, cioè il caso d'uso (o il gruppo
//   di casi d'uso) che il diagramma descrive. Senza, il riquadro non ha linguetta.
// `racchiudi`: id dei casi d'uso interni al riquadro (gli attori restano fuori).
// `titolo-pos`: coordinate dello spazio riservato alla linguetta, di solito sopra il primo caso d'uso.
//   Ignorato se non c'è `cornice`.
//   `riserva-larghezza: false` riserva solo l'altezza della linguetta, quando il riquadro
//   è comunque più largo: così un titolo lungo non allarga la colonna in cui sta.
// `scala-minima`: riduzione massima consentita per far stare il diagramma nella pagina.
// `elementi`: attori, casi d'uso, riquadri e relazioni.
#let diagramma-uc(
  nome-sistema,
  cornice: none,
  racchiudi: (),
  titolo-pos: (1, -0.6),
  riserva-larghezza: true,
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
  let nome = text(size: uml-dimensione-titolo, weight: "bold", nome-sistema)
  let forma = _forma-sistema(nome, titolo, larghezza, altezza)

  let disegno = diagram(
    spacing: spazio,
    node-inset: 0pt,
    ..lista,
    // Lo spazio per la linguetta si riserva solo se la linguetta c'è.
    ..if cornice != none {(
      node(titolo-pos, name: <uml-titolo-sistema>, stroke: none,
        box(width: if riserva-larghezza { calc.max(1pt, larghezza - 28pt) } else { 1pt }, height: altezza)),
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
  _adatta-larghezza(scala-minima, disegno)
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

// ---------------------------------------------------------------------------
// Diagramma generale dei casi d'uso
// ---------------------------------------------------------------------------
//
// Le posizioni sono calcolate dall'ordine degli elenchi: per aggiungere un caso d'uso
// si inserisce una riga nella sua area, senza toccare le coordinate. Il titolo di ogni
// caso d'uso è letto da `casi`, quindi non va riscritto qui.
//
//   casi             i dati dei casi d'uso (servono `id` e `titolo`)
//   attori           dizionario chiave -> (nome: [..], lato: "sinistra" | "destra");
//                    con `sistema: true` l'attore è disegnato come «system»
//   sinistra/destra  le aree delle due colonne: (nome: [..], casi: (..)). Ogni caso è
//                      (id: "04", attori: ("aut",))   caso associato a uno o più attori
//                      (id: "01.1", estende: "01")    estensione, da elencare subito prima
//                                                     o subito dopo il caso che estende
//                      (id: "21", include: ("12",))   inclusione di altri casi
//                      (id: "21.1", specializza: "21") specializzazione di un altro caso
//   generalizzazioni coppie (figlio, padre) tra chiavi di `attori`
#let diagramma-generale-uc(
  nome-sistema,
  casi: (),
  attori: (:),
  sinistra: (),
  destra: (),
  generalizzazioni: (),
  spazio: (15mm, 9.5mm),
  larghezza-titolo: 37mm,
  scala-minima: uml-scala-minima,
) = {
  // Il punto nei nomi dei nodi è riservato agli ancoraggi: "01.1" diventa "01-1".
  let id-uc(id) = label("uml-gen-uc-" + id.replace(".", "-"))
  let id-attore(chiave) = label("uml-gen-attore-" + chiave)
  let titolo-di(id) = {
    let trovati = casi.filter(c => c.id == id)
    assert(trovati.len() == 1, message: "diagramma generale: UC_" + id + " non esiste tra i casi d'uso")
    trovati.first().titolo
  }

  let elementi = ()
  let riquadri = ()
  let righe-attore = (:)
  let y-massima = 0
  for (x, aree) in ((1, sinistra), (2, destra)) {
    let y = 0
    for (n, area) in aree.enumerate() {
      let y-titolo = y
      y += 0.75
      let interni = ()
      for caso in area.casi {
        let id = caso.id
        interni.push(id-uc(id))
        elementi.push(node(
          (x, y),
          name: id-uc(id),
          shape: fletcher.shapes.ellipse,
          fill: uml-riempimento,
          stroke: uml-tratto-uc,
          inset: 7pt,
          box(width: larghezza-titolo, {
            set text(size: uml-dimensione-testo)
            set par(justify: false, leading: 0.5em)
            align(center)[*UC\_#id* \ #titolo-di(id)]
          }),
        ))
        for chiave in caso.at("attori", default: ()) {
          assert(chiave in attori, message: "diagramma generale: attore sconosciuto: " + chiave)
          elementi.push(associazione(id-attore(chiave), id-uc(id)))
          righe-attore.insert(chiave, righe-attore.at(chiave, default: ()) + (y,))
        }
        if "estende" in caso {
          elementi.push(edge(
            id-uc(id), id-uc(caso.estende), marks: (none, uml-punta),
            stroke: uml-tratto-tratteggiato,
            label: text(size: uml-dimensione-etichetta)[«extend»],
            label-side: center,
            label-fill: white,
            // Sopra il riquadro dell'area, che altrimenti coprirebbe la freccia.
            layer: 1,
          ))
        }
        for altro in caso.at("include", default: ()) {
          elementi.push(edge(
            id-uc(id), id-uc(altro), marks: (none, uml-punta),
            stroke: uml-tratto-tratteggiato,
            label: text(size: uml-dimensione-etichetta)[«include»],
            label-side: center,
            label-fill: white,
            // Sopra il riquadro dell'area, che altrimenti coprirebbe la freccia.
            layer: 1,
          ))
        }
        if "specializza" in caso {
          elementi.push(generalizza(id-uc(id), id-uc(caso.specializza), livello: 1))
        }
        y-massima = calc.max(y-massima, y)
        y += 1
      }
      let id-riquadro = label("uml-gen-area-" + str(x) + "-" + str(n))
      riquadri.push(id-riquadro)
      elementi += riquadro(area.nome, id-riquadro, racchiudi: interni, titolo-pos: (x, y-titolo))
      y += 0.45
    }
  }

  // Ogni attore è centrato sui casi d'uso a cui è associato, senza sovrapporsi
  // all'attore precedente sullo stesso lato.
  let lati = (:)
  for (lato, x) in (sinistra: 0, destra: 3) {
    let gruppo = attori.pairs().filter(((k, a)) => a.lato == lato)
    let y-precedente = -10
    for (chiave, a) in gruppo {
      let righe = righe-attore.at(chiave, default: ())
      let y = if righe.len() > 0 { righe.sum() / righe.len() } else { y-precedente + 1.6 }
      y = calc.max(y, y-precedente + 1.6, 0.75)
      y-precedente = y
      y-massima = calc.max(y-massima, y)
      lati.insert(chiave, (x: x, y: y))
      elementi.push(if a.at("sistema", default: false) {
        attore-sistema((x, y), a.nome, id-attore(chiave))
      } else {
        attore((x, y), a.nome, id-attore(chiave))
      })
    }
  }

  for (figlio, padre) in generalizzazioni {
    let (f, p) = (lati.at(figlio), lati.at(padre))
    if f.x == p.x {
      elementi.push(generalizza(id-attore(figlio), id-attore(padre)))
    } else {
      // Tra lati opposti la freccia passa sotto il riquadro di sistema.
      let esterno = if f.x > p.x { f.x + 0.55 } else { f.x - 0.55 }
      let sotto = y-massima + 1.25
      elementi.push(edge(
        id-attore(figlio), (esterno, f.y), (esterno, sotto), (p.x, sotto), id-attore(padre),
        marks: (none, (inherit: "stealth", stealth: 0, fill: white, stroke: auto, size: 11, angle: 28deg)),
        stroke: uml-tratto-linea,
      ))
    }
  }

  diagramma-uc(
    nome-sistema,
    racchiudi: riquadri,
    spazio: spazio,
    scala-minima: scala-minima,
    ..elementi,
  )
}

// ---------------------------------------------------------------------------
// Diagramma di dettaglio di un caso d'uso
// ---------------------------------------------------------------------------
//
// Mostra i sottocasi di un caso d'uso (varianti, funzioni opzionali, errori), con
// posizioni, titoli e condizioni ricavati automaticamente: il padre a sinistra, i
// sottocasi in colonna a destra, gli attori del padre più a sinistra.
//
// I casi d'uso di errore (quelli con `errore-di` nei dati) non usano «extend»: un
// errore non raggiunge le postcondizioni del caso d'uso da cui parte, mentre
// un'estensione le lascia valide. Sono casi d'uso a sé, associati direttamente agli
// attori e disposti in colonna sotto i padri. Vanno in una figura senza estensioni
// né specializzazioni.
//
//   casi    i dati dei casi d'uso (servono `id`, `titolo`, `trigger` ed `errore-di`)
//   padri   id del caso d'uso padre, oppure una lista di id se le stesse estensioni
//           valgono per più casi d'uso (ad esempio un errore comune a due casi)
//   attori  attori associati ai padri: (nome: [..]) oppure (nome: [..], sistema: true)
//   figli   un elemento per sottocaso:
//             (id: "02.1")                       «extend» verso i padri, con la
//                                                condizione in una nota
//             (id: "02.1", condizione: [..])     condizione diversa dal trigger
//             (id: "17.1", specializza: true)    generalizzazione verso i padri
//             (id: "17.1", ..., attori: (..))    attori associati al solo sottocaso,
//                                                disegnati a destra
//             (id: "01.1")                       se UC_01.1 è un errore: associato
//                                                agli attori, senza «extend»
//   cornice testo della linguetta; `auto` usa il padre o, con più padri, il sottocaso
//   larghezza-titolo  larghezza del testo nelle ellissi dei diagrammi con «extend»
//   larghezza-errore  larghezza del testo nelle ellissi dei casi d'uso di errore; il
//           riquadro azzurro resta largo almeno quanto la linguetta con il titolo
//
// La condizione di un'estensione è il trigger del sottocaso, lo stesso testo del
// riepilogo dei casi d'uso di errore. Ogni freccia «extend» parte dal sottocaso in
// orizzontale e piega verso il padre vicino a lui: la nota sta nella riga sopra il
// tratto orizzontale, così le note di sottocasi diversi non si sovrappongono.
//
// Griglia: colonna 0 attori, 1 padri, 2 piega delle frecce, 3 note, 4 sottocasi,
// 5 attori dei sottocasi. Il sottocaso i sta nella riga 2i + 1, la sua nota nella 2i.
#let diagramma-dettaglio-uc(
  nome-sistema,
  casi: (),
  padri: (),
  attori: (),
  figli: (),
  cornice: auto,
  spazio: (7mm, 2.5mm),
  larghezza-titolo: 36mm,
  larghezza-errore: 40mm,
  larghezza-nota: 38mm,
  scala-minima: uml-scala-minima,
) = {
  let padri = if type(padri) == str { (padri,) } else { padri }
  assert(padri.len() > 0 and figli.len() > 0,
    message: "diagramma di dettaglio: servono almeno un padre e un sottocaso")
  // Il punto nei nomi dei nodi è riservato agli ancoraggi: "01.1" diventa "01-1".
  let id-uc(id) = label("uml-det-uc-" + id.replace(".", "-"))
  let dati-di(id) = {
    let trovati = casi.filter(c => c.id == id)
    assert(trovati.len() == 1, message: "diagramma: UC_" + id + " non esiste tra i casi d'uso")
    trovati.first()
  }
  let nodo-uc(pos, id) = _ellisse-uc(pos, id-uc(id), "UC_" + id, dati-di(id).titolo, larghezza-titolo)
  let disegna-attore(pos, a, id) = if a.at("sistema", default: false) {
    attore-sistema(pos, a.nome, id)
  } else {
    attore(pos, a.nome, id)
  }

  let n = figli.len()
  let m = padri.len()

  // Casi d'uso di errore: padri ed errori in un'unica colonna, ognuno associato
  // agli attori. Nessuna freccia li collega ai padri.
  let errori = figli.filter(f => dati-di(f.id).at("errore-di", default: ()).len() > 0)
  if errori.len() > 0 {
    assert(errori.len() == n, message: "diagramma di dettaglio: i casi d'uso di errore vanno in una figura senza estensioni né specializzazioni")
    let ids = padri + figli.map(f => f.id)
    let centro = (ids.len() - 1) / 2
    let elementi = ()
    for (i, id) in ids.enumerate() {
      elementi.push(_ellisse-uc((1, i), id-uc(id), "UC_" + id, dati-di(id).titolo, larghezza-errore))
    }
    for (k, a) in attori.enumerate() {
      let id = label("uml-det-attore-" + str(k))
      elementi.push(disegna-attore((0, centro + (2 * k - (attori.len() - 1)) * 1.5), a, id))
      // Ogni linea si aggancia al lato sinistro della sua ellisse: verso il centro
      // attraverserebbe le ellissi vicine.
      for (i, u) in ids.enumerate() { elementi.push(associazione(id, id-uc(u), mira: (0.75, i))) }
    }
    for (i, f) in figli.enumerate() {
      for (k, a) in f.at("attori", default: ()).enumerate() {
        let id = label("uml-det-attore-" + str(i) + "-" + str(k))
        elementi.push(disegna-attore((2, m + i + k), a, id))
        elementi.push(associazione(id-uc(f.id), id))
      }
    }
    let testo-cornice = if cornice != auto { cornice } else if m == 1 [UC\_#padri.first() - #dati-di(padri.first()).titolo]
    return diagramma-uc(
      nome-sistema,
      cornice: testo-cornice,
      titolo-pos: (1, -1),
      // Il riquadro è largo almeno quanto la linguetta con il titolo.
      riserva-larghezza: true,
      racchiudi: ids.map(id-uc),
      spazio: (40mm, 7mm),
      scala-minima: scala-minima,
      ..elementi,
    )
  }

  let y-figli = range(n).map(i => 2 * i + 1)
  let centro = n
  // Un solo padre sta a metà dei sottocasi; più padri sono distanziati di due righe
  // attorno allo stesso centro.
  let y-padri = range(m).map(j => centro + 2 * j - (m - 1))
  let tratteggio = (stroke: uml-tratto-tratteggiato)

  let elementi = ()
  let note = ()
  for (j, p) in padri.enumerate() {
    elementi.push(nodo-uc((1, y-padri.at(j)), p))
  }
  // Tra due padri c'è una riga con una nota o vuota: con un segnaposto invisibile
  // alto quanto una nota tutti i padri restano alla stessa distanza.
  let prima-nota = figli.find(f => not f.at("specializza", default: false))
  if m > 1 and prima-nota != none {
    let condizione = prima-nota.at("condizione", default: dati-di(prima-nota.id).at("trigger", default: []))
    for j in range(m - 1) {
      elementi.push(node((1, y-padri.at(j) + 1), stroke: none, inset: 0pt,
        hide(_foglietto(condizione, larghezza: larghezza-nota))))
    }
  }
  for (k, a) in attori.enumerate() {
    let id = label("uml-det-attore-" + str(k))
    elementi.push(disegna-attore((0, centro + (2 * k - (attori.len() - 1)) * 1.5), a, id))
    for p in padri { elementi.push(associazione(id, id-uc(p))) }
  }
  for (i, f) in figli.enumerate() {
    let y = y-figli.at(i)
    let figlio = id-uc(f.id)
    elementi.push(nodo-uc((4, y), f.id))
    if f.at("specializza", default: false) {
      for p in padri { elementi.push(generalizza(figlio, id-uc(p))) }
    } else {
      // Il tratto orizzontale è comune alle frecce verso tutti i padri: si disegna una volta.
      elementi.push(edge(figlio, (3, y), (2, y), ..tratteggio))
      for (j, p) in padri.enumerate() {
        // Ogni freccia punta a un punto diverso del padre: più il sottocaso è lontano,
        // più il punto è a sinistra. Le frecce arrivano sul bordo una accanto all'altra
        // senza incrociarsi, invece di accavallarsi in un punto.
        let t = (y - centro) / calc.max(n - 1, 1)
        let mira = (1.3 - 0.5 * calc.abs(t), y-padri.at(j) + t * 0.25)
        elementi.push(edge((2, y), mira, snap-to: (none, id-uc(p)),
          marks: (none, uml-punta), ..tratteggio))
      }
      // Etichetta su un tratto invisibile sovrapposto al primo tratto orizzontale:
      // resta a metà strada tra il sottocaso e l'aggancio della nota.
      elementi.push(edge(
        figlio, (3, y), stroke: none,
        label: text(size: uml-dimensione-etichetta)[«extend»],
        label-side: center, label-fill: white,
      ))
      let condizione = f.at("condizione", default: dati-di(f.id).at("trigger", default: none))
      assert(condizione != none, message: "diagramma: UC_" + f.id + " non ha trigger, serve `condizione`")
      let id-nota = label("uml-det-nota-" + str(i))
      note.push(id-nota)
      elementi.push(node((3, y - 1), name: id-nota, shape: fletcher.shapes.rect, stroke: none, inset: 0pt,
        _foglietto(condizione, larghezza: larghezza-nota)))
      elementi.push(edge(id-nota, (3, y), "-", stroke: uml-tratto-pallini))
    }
    for (k, a) in f.at("attori", default: ()).enumerate() {
      let id = label("uml-det-attore-" + str(i) + "-" + str(k))
      elementi.push(disegna-attore((5, y + 2 * k), a, id))
      elementi.push(associazione(figlio, id))
    }
  }

  let testo-cornice = if cornice != auto { cornice } else {
    let id = if m == 1 { padri.first() } else if n == 1 { figli.first().id }
    if id != none [UC\_#id - #dati-di(id).titolo]
  }
  diagramma-uc(
    nome-sistema,
    cornice: testo-cornice,
    titolo-pos: (1, calc.min(y-padri.first(), 0) - 1),
    riserva-larghezza: false,
    racchiudi: padri.map(id-uc) + figli.map(f => id-uc(f.id)) + note,
    spazio: spazio,
    scala-minima: scala-minima,
    ..elementi,
  )
}

// ---------------------------------------------------------------------------
// Diagrammi di attività
// ---------------------------------------------------------------------------
//
//   nodo-iniziale(pos, id), nodo-finale(pos, id)
//   azione(pos, testo, id)                  attività, rettangolo arrotondato
//   decisione(pos, id)                      rombo, sia per le scelte sia per le fusioni
//   flusso(a, b, via: (..), guardia: [..], lato: left)
//                                           freccia da a a b; `via` sono le coordinate
//                                           dei punti in cui piega, `guardia` la condizione.
//                                           Le coordinate di `via` fuori dalla griglia sono
//                                           bloccate al bordo delle azioni: un ritorno va fatto
//                                           passare per una riga o una colonna libera.
//   diagramma-attivita(corsie: (([Utente], 0, 0), ([Sistema], 1, 2)), ..elementi)
//                                           ogni corsia è (nome, prima colonna, ultima colonna)

#let uml-larghezza-azione = 38mm

#let nodo-iniziale(pos, id) = node(
  pos, name: id, shape: fletcher.shapes.circle,
  radius: 3.2mm, inset: 0pt, fill: luma(20%), stroke: none,
)

#let nodo-finale(pos, id) = node(
  pos, name: id, shape: fletcher.shapes.circle,
  radius: 3.6mm, inset: 0pt, fill: white, stroke: uml-tratto-linea,
  circle(radius: 2.3mm, fill: luma(20%)),
)

#let azione(pos, testo, id) = node(
  pos, name: id, shape: fletcher.shapes.rect,
  corner-radius: 8pt, fill: uml-riempimento, stroke: uml-tratto-uc, inset: 6pt,
  box(width: uml-larghezza-azione, {
    set text(size: uml-dimensione-testo)
    set par(justify: false, leading: 0.5em)
    align(center, testo)
  }),
)

#let decisione(pos, id) = node(
  pos, name: id, shape: fletcher.shapes.diamond,
  width: 10mm, height: 7mm, inset: 0pt, fill: white, stroke: uml-tratto-linea,
)

#let flusso(a, b, via: (), guardia: none, lato: left, posizione: 50%) = {
  let etichetta = if guardia != none {(
    label: context {
      let testo = text(size: uml-dimensione-etichetta)[\[#guardia\]]
      box(width: calc.min(measure(testo).width, 19mm), {
        set par(justify: false, leading: 0.45em)
        align(center, testo)
      })
    },
    label-side: lato,
    label-sep: 3pt,
    label-pos: posizione,
  )} else { (:) }
  edge(a, ..via, b, marks: (none, uml-punta), stroke: uml-tratto-linea, ..etichetta)
}

#let diagramma-attivita(
  corsie: (),
  spazio: (11mm, 5.5mm),
  // Quota massima della larghezza di pagina: evita che il diagramma occupi un'intera pagina.
  larghezza: 80%,
  scala-minima: uml-scala-minima,
  ..elementi,
) = {
  let lista = elementi.pos().flatten()
  let posizioni = lista.filter(e => (
    e.func() == metadata and e.value.at("class", default: none) == "node"
  )).map(e => e.value.pos.raw)
  let y-ultima = posizioni.fold(0, (m, p) => calc.max(m, p.last()))

  let sfondi = ()
  for (i, (nome, da, a)) in corsie.enumerate() {
    let angoli = ()
    // Nodi invisibili agli estremi: danno la stessa altezza a tutte le corsie.
    for (j, p) in ((da, -0.95), (a, -0.95), (da, y-ultima + 0.35), (a, y-ultima + 0.35)).enumerate() {
      let id = label("uml-corsia-" + str(i) + "-" + str(j))
      angoli.push(id)
      sfondi.push(node(p, name: id, stroke: none, inset: 0pt, box(width: uml-larghezza-azione, height: 1pt)))
    }
    sfondi.push(node(
      ((da + a) / 2, -0.95), stroke: none,
      text(size: uml-dimensione-titolo, weight: "bold", nome),
    ))
    sfondi.push(node(
      enclose: angoli, snap: false, layer: -10,
      fill: uml-riempimento-sistema, stroke: uml-tratto-sistema, inset: 6.2mm,
    ))
  }

  block(width: larghezza, _adatta-larghezza(scala-minima, diagram(
    spacing: spazio,
    node-inset: 0pt,
    ..lista,
    ..sfondi,
  )))
}
