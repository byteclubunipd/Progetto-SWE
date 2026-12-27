// Mappa con ECharts 6: confini delle regioni (ISTAT, via openpolis) e bolle, senza sfondo stradale.
// Riceve la stessa risposta di `POST /db/widget-data` usata dalla versione Leaflet.
import { raggio, testoPunto, valoreMassimo } from "./formato-mappa.js";

// Confini delle regioni al 1° gennaio 2026, ISTAT, rielaborati da openpolis (CC-BY 4.0), in TopoJSON (~100 kB).
// Versione fissata a un commit (16 agosto 2026), così il file non cambia senza che ce ne accorgiamo.
const CONFINI = "https://cdn.jsdelivr.net/gh/guglielmo/geojson-italy@ba3347df3a53352891109f8198c597a0273684c0/topojson/limits_IT_regions.topo.json";
let confiniCaricati = null;

function coloreTema(nome) {
  return getComputedStyle(document.documentElement).getPropertyValue(nome).trim();
}

async function caricaConfini() {
  confiniCaricati ??= fetch(CONFINI)
    .then((risposta) => risposta.json())
    .then((topologia) => {
      const regioni = window.topojson.feature(topologia, topologia.objects.regions);
      window.echarts.registerMap("italia", regioni);
    });
  return confiniCaricati;
}

export async function creaMappaEcharts(contenitore) {
  await caricaConfini();
  const grafico = window.echarts.init(contenitore, null, { renderer: "canvas" });
  const osservatore = new ResizeObserver(() => grafico.resize());
  osservatore.observe(contenitore);
  let ultima = null;

  function opzioni(risposta) {
    const massimo = valoreMassimo(risposta.punti);
    const colore = coloreTema("--kpi-trend");
    return {
      animation: false,
      tooltip: {
        trigger: "item",
        backgroundColor: coloreTema("--kpi-sfondo"),
        borderColor: coloreTema("--kpi-bordo"),
        textStyle: { color: coloreTema("--kpi-testo"), fontSize: 12 },
        // Il formatter restituisce HTML: i testi che vengono dai dati vanno codificati.
        formatter: (elemento) => window.echarts.format.encodeHTML(
          elemento.seriesType === "scatter" ? testoPunto(risposta.punti[elemento.dataIndex], risposta) : elemento.name,
        ),
      },
      geo: {
        map: "italia",
        roam: true, // zoom con la rotella e trascinamento
        nameProperty: "reg_name",
        // Proiezione semplice: a questa latitudine basta correggere l'allungamento verticale.
        aspectScale: 0.75,
        itemStyle: { areaColor: coloreTema("--kpi-pagina"), borderColor: coloreTema("--kpi-testo-secondario"), borderWidth: 0.6 },
        emphasis: { itemStyle: { areaColor: coloreTema("--kpi-bordo") }, label: { show: false } },
        select: { disabled: true },
      },
      series: [{
        type: "scatter",
        coordinateSystem: "geo",
        large: risposta.punti.length > 2000,
        data: risposta.punti.map((punto) => [punto.lon, punto.lat, punto.valore]),
        symbolSize: (valore) => raggio(valore[2], massimo) * 2,
        itemStyle: { color: colore, opacity: 0.55, borderColor: colore },
      }],
    };
  }

  return {
    grafico,
    mostra(risposta) {
      ultima = risposta;
      const inizio = performance.now();
      grafico.setOption(opzioni(risposta), { replaceMerge: ["series"] });
      return performance.now() - inizio;
    },
    aggiornaTema() {
      if (ultima) grafico.setOption(opzioni(ultima));
    },
    distruggi() {
      osservatore.disconnect();
      grafico.dispose();
    },
  };
}
