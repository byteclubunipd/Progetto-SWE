// Pagina di prova della mappa: chiede i dati al backend e li disegna con Leaflet e con ECharts.
import { formattaPeriodo } from "../kpi/formato.js";
import { puntiDiProva, riassunto, testoEsclusi } from "./formato-mappa.js";
import { creaMappaEcharts } from "./mappa-echarts.js";
import { creaMappaLeaflet } from "./mappa-leaflet.js";

const $ = (id) => document.getElementById(id);
const BACKEND = new URLSearchParams(location.search).get("backend") ?? "http://127.0.0.1:8000";
const leaflet = creaMappaLeaflet($("mappa-leaflet"));
const echarts = await creaMappaEcharts($("mappa-echarts"));
let ultima = null;

function formattaMs(ms) {
  return `${Math.round(ms)} ms`;
}

function mostra(risposta, origine) {
  ultima = risposta;
  const tempoLeaflet = leaflet.mostra(risposta, { raggruppa: $("raggruppa").checked });
  const tempoEcharts = echarts.mostra(risposta);
  const esclusi = testoEsclusi(risposta) ?? "Tutti i punti hanno una posizione.";
  $("esclusi-leaflet").textContent = esclusi;
  $("esclusi-echarts").textContent = esclusi;
  $("tempo-leaflet").textContent = `${risposta.punti.length} punti disegnati in ${formattaMs(tempoLeaflet)}.`;
  $("tempo-echarts").textContent = `${risposta.punti.length} punti disegnati in ${formattaMs(tempoEcharts)}.`;
  $("riassunto").textContent = riassunto(risposta);
  $("stato").textContent = origine;
  return { leaflet: tempoLeaflet, echarts: tempoEcharts, punti: risposta.punti.length };
}

async function carica() {
  const corpo = {
    id: "mappa",
    tipo: "map",
    titolo: "Mappa",
    misura: $("misura").value,
    luogo: $("luogo").value,
    periodo: { da: $("da").value, a: $("a").value },
  };
  $("stato").textContent = "Caricamento…";
  try {
    const inizio = performance.now();
    const risposta = await fetch(`${BACKEND}/db/widget-data`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(corpo),
    });
    const dati = await risposta.json();
    if (!risposta.ok) throw new Error(JSON.stringify(dati.detail ?? dati));
    const attesa = performance.now() - inizio;
    return mostra(dati, `Periodo ${formattaPeriodo(dati.periodo)}, risposta del backend in ${formattaMs(attesa)}.`);
  } catch (errore) {
    $("stato").textContent = `Backend non raggiungibile o richiesta non valida: ${errore.message}`;
    return null;
  }
}

$("filtri").addEventListener("submit", (evento) => {
  evento.preventDefault();
  carica();
});
$("raggruppa").addEventListener("change", () => ultima && mostra(ultima, $("stato").textContent));

/** Misura con punti generati: verifica come si comportano le due librerie con molti marker. */
function prova(quanti = 10000) {
  const risposta = {
    tipo: "map", misura: "fatturato_netto", unita: "EUR", decimali: 0, luogo: "punto_consegna",
    periodo: { da: "2026-01", a: "2026-10" }, punti: puntiDiProva(quanti),
    esclusi: { punti: 0, valore: 0, quota_percentuale: 0 },
  };
  return mostra(risposta, `${quanti} punti generati (dati di esempio), non dal backend.`);
}
$("prova").addEventListener("click", () => prova());

// Tema: quello del sistema, finché non si sceglie con il pulsante.
const temaSistema = matchMedia("(prefers-color-scheme: dark)");
let sceltaUtente = false;
function applicaTema(tema) {
  document.documentElement.dataset.tema = tema;
  $("tema").textContent = tema === "scuro" ? "Tema chiaro" : "Tema scuro";
  leaflet.aggiornaTema();
  echarts.aggiornaTema();
}
applicaTema(document.documentElement.dataset.tema);
temaSistema.addEventListener("change", (evento) => !sceltaUtente && applicaTema(evento.matches ? "scuro" : "chiaro"));
$("tema").addEventListener("click", () => {
  sceltaUtente = true;
  applicaTema(document.documentElement.dataset.tema === "scuro" ? "chiaro" : "scuro");
});
if (location.hash.includes("chiaro")) applicaTema("chiaro");
else if (location.hash.includes("scuro")) applicaTema("scuro");

// Per le verifiche automatiche.
window.provaMappe = { caricato: carica(), prova, leaflet, echarts };
