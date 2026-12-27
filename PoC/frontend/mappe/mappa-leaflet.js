// Mappa con Leaflet 1.9 e Leaflet.markercluster 2.0: sfondo OpenStreetMap, bolle e raggruppamento.
// Riceve la risposta di `POST /db/widget-data` per una card `map`.
import { nomeLuogo, raggio, testoPunto, valoreMassimo } from "./formato-mappa.js";

const CENTRO_ITALIA = [42.3, 12.6];

// Il nome del cliente viene dai dati: con una stringa Leaflet lo inserirebbe come HTML.
function tooltipTesto(testo) {
  const elemento = document.createElement("span");
  elemento.textContent = testo;
  return elemento;
}

function coloreTema(nome) {
  return getComputedStyle(document.documentElement).getPropertyValue(nome).trim();
}

export function creaMappaLeaflet(contenitore) {
  const L = window.L;
  const mappa = L.map(contenitore, { center: CENTRO_ITALIA, zoom: 5, preferCanvas: true });
  // Sfondo: tile di OpenStreetMap, con l'attribuzione obbligatoria. Per un uso reale serve un fornitore di tile.
  L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
    maxZoom: 12, // le coordinate sono spostate di alcuni km: oltre non ha senso avvicinarsi
    attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">contributori di OpenStreetMap</a>',
  }).addTo(mappa);
  let livello = null;
  let ultima = null;
  let raggruppa = true;

  function disegna() {
    livello?.remove();
    const risposta = ultima;
    const massimo = valoreMassimo(risposta.punti);
    const colore = coloreTema("--kpi-trend");
    const bolle = risposta.punti.map((punto) =>
      L.circleMarker([punto.lat, punto.lon], {
        radius: raggio(punto.valore, massimo),
        color: colore,
        weight: 1,
        fillColor: colore,
        fillOpacity: 0.45,
      }).bindTooltip(tooltipTesto(testoPunto(punto, risposta))));
    livello = raggruppa
      ? new L.MarkerClusterGroup({
        chunkedLoading: true,
        showCoverageOnHover: false,
        disableClusteringAtZoom: 10, // da vicino le bolle singole sono leggibili
        spiderfyOnMaxZoom: false,
        clusterLabel: (gruppo) => `${gruppo.getChildCount()} ${nomeLuogo(risposta.luogo, gruppo.getChildCount())}`,
      })
      : L.layerGroup();
    if (raggruppa) livello.addLayers(bolle);
    else bolle.forEach((bolla) => livello.addLayer(bolla));
    livello.addTo(mappa);
  }

  return {
    mappa,
    /** Mostra una risposta; la mappa non viene ricreata, cambia solo il livello dei punti. */
    mostra(risposta, opzioni = {}) {
      ultima = risposta;
      if (opzioni.raggruppa !== undefined) raggruppa = opzioni.raggruppa;
      const inizio = performance.now();
      disegna();
      return performance.now() - inizio;
    },
    aggiornaTema() {
      if (ultima) disegna();
    },
    distruggi() {
      mappa.remove();
    },
  };
}
