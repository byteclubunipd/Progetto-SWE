// Pagina di prova del prototipo: dati reali per K2-K4, dati di esempio per K5-K8, K11 e K12.
import { creaSchedaKpi } from "./kpi.js";
import { CASI_LIMITE, creaTrend, INDICATORI, TREND_CON_VUOTI } from "./esempi.js";

const schede = [];

function cella(griglia, taglia) {
  const contenitore = document.createElement("div");
  contenitore.className = "cella";
  contenitore.dataset.taglia = taglia;
  griglia.append(contenitore);
  return contenitore;
}

function aggiungi(idGriglia, titolo, taglia, risposta) {
  const scheda = creaSchedaKpi(cella(document.getElementById(idGriglia), taglia), { titolo, taglia });
  if (risposta) scheda.mostra(risposta);
  schede.push(scheda);
  return scheda;
}

const prossimoDisegno = () => new Promise((fatto) => requestAnimationFrame(() => requestAnimationFrame(fatto)));

CASI_LIMITE.forEach(({ titolo, risposta }) => aggiungi("casi-limite", titolo, "M", risposta));
aggiungi("trend", "Fatturato netto con mesi senza dati", "L", TREND_CON_VUOTI);
["S", "M", "L", "XL"].forEach((taglia) => aggiungi("taglie", `Fatturato netto, taglia ${taglia}`, taglia, INDICATORI[0].risposta));

aggiungi("stati", "In caricamento", "M").caricamento();
const conErrore = aggiungi("stati", "Errore del backend", "M");
function simulaErrore() {
  conErrore.errore("Dati non disponibili: il servizio non ha risposto.", () => {
    conErrore.caricamento();
    setTimeout(() => conErrore.mostra(INDICATORI[0].risposta), 1000);
  });
}
simulaErrore();

// K2-K4: i cinque indicatori di RFOB4.16, con lo stesso componente con i dati di POST /db/widget-data, senza modifiche.
const BACKEND = new URLSearchParams(location.search).get("backend") || "http://127.0.0.1:8000";
const RICHIESTE_BACKEND = [
  ["Fatturato netto", "fatturato_netto"],
  ["% margine medio ponderato", "margine_medio_perc"],
  ["Quantità (peso)", "quantita_peso"],
  ["Numero di intestatari", "nr_intestatari"],
  ["Numero di articoli", "nr_articoli"],
];

async function caricaDalBackend(scheda, widget) {
  scheda.caricamento();
  try {
    const risposta = await fetch(`${BACKEND}/db/widget-data`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(widget),
    });
    if (!risposta.ok) throw new Error(`errore ${risposta.status}`);
    scheda.mostra(await risposta.json());
  } catch (errore) {
    scheda.errore(`Dati non disponibili: ${errore.message}.`, () => caricaDalBackend(scheda, widget));
    throw errore;
  }
}

async function caricaBackend() {
  const stato = document.getElementById("stato-backend");
  // Fino a ottobre: novembre 2026 è incompleto perché il dataset è stato inviato a metà mese.
  // Il troncamento all'ultimo mese con dati (K4) è verificato dai test del backend.
  const periodo = { da: "2026-01", a: "2026-10" };
  const esiti = await Promise.allSettled(RICHIESTE_BACKEND.map(([titolo, misura]) => caricaDalBackend(
    aggiungi("backend", titolo, "L"),
    { id: misura, tipo: "kpi", titolo, misura, periodo, confronto: "anno_precedente", trend: true },
  )));
  const riuscite = esiti.filter((esito) => esito.status === "fulfilled").length;
  stato.textContent = riuscite
    ? `Dati caricati da ${BACKEND}.`
    : `Backend non raggiungibile su ${BACKEND}: avviare FastAPI per questa sezione.`;
  return riuscite;
}
const backendCaricato = caricaBackend();

const pulsanteTema = document.getElementById("tema");
const temaSistema = matchMedia("(prefers-color-scheme: dark)");
// Vale il tema del sistema finché l'utente non sceglie con il pulsante.
let sceltaUtente = false;

function applicaTema(tema) {
  document.documentElement.dataset.tema = tema;
  // Il pulsante indica il tema a cui si passa.
  pulsanteTema.textContent = tema === "scuro" ? "Tema chiaro" : "Tema scuro";
  schede.forEach((scheda) => scheda.aggiornaTema());
}

applicaTema(temaSistema.matches ? "scuro" : "chiaro");
temaSistema.addEventListener("change", (evento) => {
  if (!sceltaUtente) applicaTema(evento.matches ? "scuro" : "chiaro");
});
pulsanteTema.addEventListener("click", () => {
  sceltaUtente = true;
  applicaTema(document.documentElement.dataset.tema === "scuro" ? "chiaro" : "scuro");
});

// K12: tempo di creazione e primo disegno di 30 schede L con trend.
async function misura(numero = 30) {
  const griglia = document.getElementById("prestazioni");
  schede.filter((s) => griglia.contains(s.elemento)).forEach((s) => s.distruggi());
  griglia.replaceChildren();
  await prossimoDisegno();
  const inizio = performance.now();
  for (let i = 0; i < numero; i++) {
    aggiungi("prestazioni", `Scheda ${i + 1}`, "L", {
      ...INDICATORI[0].risposta,
      trend: creaTrend(100000 + i * 1000, { mancanti: i % 3 ? [] : [4] }),
    });
  }
  await prossimoDisegno();
  const millisecondi = Math.round(performance.now() - inizio);
  const sparkline = griglia.querySelectorAll(".kpi-sparkline svg").length;
  document.getElementById("esito-prestazioni").textContent =
    `${numero} schede, ${sparkline} sparkline disegnate in ${millisecondi} ms.`;
  return { numero, sparkline, millisecondi };
}
document.getElementById("misura").addEventListener("click", () => misura());

// Per le verifiche automatiche: #chiaro e #scuro forzano un tema, #misura avvia K12 al caricamento.
window.provaKpi = { misura, backendCaricato };
if (location.hash.includes("chiaro")) applicaTema("chiaro");
else if (location.hash.includes("scuro")) applicaTema("scuro");
if (location.hash.includes("misura")) await misura();
