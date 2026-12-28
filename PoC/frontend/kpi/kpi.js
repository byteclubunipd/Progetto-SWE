// Componente della scheda KPI (soluzione mista): testi in HTML e CSS, sparkline facoltativa con ECharts.
// Riceve una risposta nel formato del contratto di `POST /db/widget-data` e non calcola nulla:
// valore, variazione e stato arrivano dal backend.
import {
  descriviTrend,
  descriviVariazione,
  eAbbreviato,
  formattaAsse,
  formattaMese,
  formattaMeseBreve,
  formattaPeriodo,
  formattaValore,
  formattaValoreCompleto,
  mesiIsolati,
} from "./formato.js";

const TAGLIE_CON_TREND = new Set(["L", "XL"]);
const TAGLIE_CON_VARIAZIONE = new Set(["M", "L", "XL"]);

function elemento(tag, classe, testo) {
  const nodo = document.createElement(tag);
  if (classe) nodo.className = classe;
  if (testo !== undefined) nodo.textContent = testo;
  return nodo;
}

function coloreTema(nome) {
  return getComputedStyle(document.documentElement).getPropertyValue(nome).trim();
}

/**
 * Crea una scheda KPI dentro `contenitore`.
 * @param {HTMLElement} contenitore
 * @param {{ titolo: string, taglia: "S"|"M"|"L"|"XL" }} configurazione
 */
export function creaSchedaKpi(contenitore, { titolo, taglia = "M" }) {
  const scheda = elemento("article", "kpi");
  scheda.dataset.taglia = taglia;
  const intestazione = elemento("h3", "kpi-titolo", titolo);
  intestazione.title = titolo;
  const corpo = elemento("div", "kpi-corpo");
  scheda.append(intestazione, corpo);
  contenitore.append(scheda);

  let grafico = null;
  let osservatore = null;
  let ultimaRisposta = null;

  function svuota() {
    osservatore?.disconnect();
    osservatore = null;
    grafico?.dispose();
    grafico = null;
    corpo.replaceChildren();
    scheda.removeAttribute("aria-busy");
    delete scheda.dataset.stato;
  }

  function caricamento() {
    svuota();
    scheda.dataset.stato = "caricamento";
    scheda.setAttribute("aria-busy", "true");
    corpo.append(elemento("p", "kpi-messaggio", "Caricamento…"));
  }

  function errore(messaggio, riprova) {
    svuota();
    scheda.dataset.stato = "errore";
    const testo = elemento("p", "kpi-messaggio", messaggio || "Dati non disponibili.");
    testo.setAttribute("role", "alert");
    corpo.append(testo);
    if (riprova) {
      const pulsante = elemento("button", "kpi-riprova", "Riprova");
      pulsante.type = "button";
      pulsante.addEventListener("click", riprova);
      corpo.append(pulsante);
    }
  }

  function valore(risposta) {
    const { unita, decimali } = risposta;
    const contenitoreValore = elemento("div", "kpi-valore-riga");
    const completo = formattaValoreCompleto(risposta.valore, unita, decimali);
    if (risposta.valore === null || risposta.valore === undefined) {
      scheda.dataset.stato = "vuoto";
      const trattino = elemento("p", "kpi-valore", "—");
      trattino.setAttribute("aria-hidden", "true");
      contenitoreValore.append(trattino, elemento("p", "kpi-nota", "Nessun dato nel periodo"));
      return contenitoreValore;
    }
    const testo = elemento("p", "kpi-valore");
    if (eAbbreviato(risposta.valore, unita)) {
      // Forma abbreviata a schermo; il valore completo è nel tooltip, raggiungibile
      // da tastiera, e nel testo letto dagli screen reader.
      testo.tabIndex = 0;
      const abbreviato = elemento("span", "", formattaValore(risposta.valore, unita, decimali));
      abbreviato.setAttribute("aria-hidden", "true");
      const suggerimento = elemento("span", "kpi-completo", completo);
      suggerimento.setAttribute("aria-hidden", "true");
      testo.append(abbreviato, elemento("span", "solo-lettori", completo), suggerimento);
    } else {
      testo.textContent = completo;
    }
    contenitoreValore.append(testo);
    return contenitoreValore;
  }

  function variazione(risposta) {
    const descrizione = descriviVariazione(risposta.confronto, risposta.unita);
    if (!descrizione) return null;
    const riga = elemento("p", "kpi-variazione");
    if (!descrizione.disponibile) {
      riga.dataset.stato = "non-disponibile";
      riga.textContent = descrizione.testo;
      return riga;
    }
    riga.dataset.stato = descrizione.stato;
    const freccia = elemento("span", "kpi-freccia", descrizione.freccia);
    freccia.setAttribute("aria-hidden", "true");
    const etichetta = elemento("span", "kpi-stato", descrizione.testoStato);
    riga.append(
      freccia,
      elemento("span", "kpi-delta", descrizione.testo),
      elemento("span", "kpi-confronto", ` rispetto a ${descrizione.periodo}`),
      etichetta,
    );
    return riga;
  }

  // Serie della sparkline: il periodo corrente e, se presente, lo stesso periodo dell'anno precedente.
  function serieTrend(risposta) {
    const serie = [{
      nome: formattaPeriodo(risposta.periodo), punti: risposta.trend, colore: coloreTema("--kpi-trend"), tratteggio: "solid", spessore: 2,
    }];
    const precedente = risposta.confronto?.trend;
    if (precedente?.length) {
      serie.push({
        nome: formattaPeriodo(risposta.confronto.periodo), punti: precedente, colore: coloreTema("--kpi-trend-confronto"), tratteggio: "dashed", spessore: 1.5,
      });
    }
    return serie;
  }

  function opzioniGrafico(risposta) {
    const serie = serieTrend(risposta);
    const testoSecondario = coloreTema("--kpi-testo-secondario");
    const valoreCompleto = (v) => formattaValoreCompleto(v ?? null, risposta.unita, risposta.decimali);
    return {
      animation: false,
      grid: { left: 4, right: 8, top: serie.length > 1 ? 22 : 8, bottom: 2, containLabel: true },
      legend: serie.length > 1 ? {
        top: 0, right: 0, itemWidth: 14, itemHeight: 2, icon: "rect", selectedMode: false,
        textStyle: { color: testoSecondario, fontSize: 11 },
        data: serie.map((s) => s.nome),
      } : undefined,
      xAxis: {
        type: "category",
        boundaryGap: false,
        data: risposta.trend.map((punto) => punto.mese),
        axisLabel: { color: testoSecondario, fontSize: 11, formatter: formattaMeseBreve },
        axisLine: { lineStyle: { color: coloreTema("--kpi-bordo") } },
        axisTick: { show: false },
      },
      yAxis: {
        type: "value",
        scale: true,
        splitNumber: 2,
        axisLabel: { color: testoSecondario, fontSize: 11, formatter: (v) => formattaAsse(v, risposta.unita) },
        splitLine: { lineStyle: { color: coloreTema("--kpi-bordo"), type: "dashed" } },
      },
      tooltip: {
        trigger: "axis",
        confine: true,
        backgroundColor: coloreTema("--kpi-sfondo"),
        borderColor: coloreTema("--kpi-bordo"),
        textStyle: { color: coloreTema("--kpi-testo"), fontSize: 12 },
        axisPointer: { type: "line", lineStyle: { color: testoSecondario } },
        // Un rigo per serie, ciascuno con il proprio mese (es. "mar 2026" e "mar 2025").
        formatter: (punti) => {
          const righe = punti.map((punto) => {
            const mese = serie[punto.seriesIndex].punti[punto.dataIndex]?.mese;
            return mese ? `${punto.marker}${formattaMese(mese)}: ${valoreCompleto(punto.value)}` : "";
          }).filter(Boolean);
          // Variazione del mese rispetto allo stesso mese dell'anno precedente, calcolata dal backend.
          const confrontoMese = risposta.trend[punti[0]?.dataIndex]?.confronto;
          if (confrontoMese) {
            const variazione = descriviVariazione({ ...confrontoMese, periodo: null }, risposta.unita);
            righe.push(variazione.disponibile
              ? `<span style="color:${coloreTema(`--kpi-${variazione.stato === "neutro" ? "neutro" : variazione.stato}`)};font-weight:600">`
                + `${variazione.freccia} ${variazione.testo} · ${variazione.testoStato}</span>`
              : `<span style="color:${testoSecondario}">${variazione.testo}</span>`);
          }
          return righe.join("<br>");
        },
      },
      // L'anno precedente è disegnato per primo, così resta sotto la linea del periodo corrente.
      series: [...serie].reverse().map((s) => {
        const valori = s.punti.map((punto) => punto.valore);
        const isolati = mesiIsolati(valori);
        return {
          name: s.nome,
          type: "line",
          data: valori,
          z: s.tratteggio === "solid" ? 3 : 2,
          connectNulls: false,
          showAllSymbol: true,
          symbol: "circle",
          // Solo i mesi isolati hanno un simbolo: altrimenti non sarebbero visibili.
          symbolSize: (_, parametri) => (isolati[parametri.dataIndex] ? 5 : 0),
          lineStyle: { width: s.spessore, color: s.colore, type: s.tratteggio },
          itemStyle: { color: s.colore },
          emphasis: { disabled: true },
        };
      }),
    };
  }

  function trend(risposta) {
    if (!risposta.trend?.length || !TAGLIE_CON_TREND.has(taglia)) return null;
    const blocco = elemento("div", "kpi-trend");
    const areaGrafico = elemento("div", "kpi-sparkline");
    areaGrafico.setAttribute("aria-hidden", "true");
    const precedente = risposta.confronto?.trend?.length
      ? ` Stesso periodo dell'anno precedente. ${descriviTrend(risposta.confronto.trend, risposta.unita, risposta.decimali)}`
      : "";
    const riassunto = elemento("p", "solo-lettori", descriviTrend(risposta.trend, risposta.unita, risposta.decimali) + precedente);
    blocco.append(areaGrafico, riassunto);
    // ECharts va inizializzato quando l'elemento è nel DOM e ha dimensioni.
    queueMicrotask(() => {
      if (!window.echarts || !areaGrafico.isConnected) return;
      grafico = window.echarts.init(areaGrafico, null, { renderer: "svg" });
      grafico.setOption(opzioniGrafico(risposta));
      osservatore = new ResizeObserver(() => grafico?.resize());
      osservatore.observe(areaGrafico);
    });
    return blocco;
  }

  function mostra(risposta) {
    svuota();
    ultimaRisposta = risposta;
    scheda.dataset.unita = risposta.unita;
    const parti = [
      valore(risposta),
      elemento("p", "kpi-periodo", formattaPeriodo(risposta.periodo)),
    ];
    if (risposta.valore !== null && risposta.valore !== undefined) {
      if (TAGLIE_CON_VARIAZIONE.has(taglia)) parti.push(variazione(risposta));
      parti.push(trend(risposta));
    }
    corpo.append(...parti.filter(Boolean));
  }

  // Al cambio di tema i testi seguono il CSS; la sparkline aggiorna solo i colori, senza ricrearla.
  function aggiornaTema() {
    if (grafico && ultimaRisposta) grafico.setOption(opzioniGrafico(ultimaRisposta));
  }

  function distruggi() {
    svuota();
    scheda.remove();
  }

  return { elemento: scheda, mostra, caricamento, errore, aggiornaTema, distruggi };
}
