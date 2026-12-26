// Risposte di esempio nel formato del contratto di `POST /db/widget-data` (README, "Contratto dei dati").
// I valori sono inventati: servono a provare la scheda, non rappresentano il dataset di Ergon.

const PERIODO_2026 = { da: "2026-01", a: "2026-11" };
const PERIODO_2025 = { da: "2025-01", a: "2025-11" };

function mesi(anno, numero) {
  return Array.from({ length: numero }, (_, i) => `${anno}-${String(i + 1).padStart(2, "0")}`);
}

/** Trend mensile deterministico, con eventuali mesi senza dati. */
export function creaTrend(base, { mancanti = [], numeroMesi = 11, anno = 2026 } = {}) {
  return mesi(anno, numeroMesi).map((mese, i) => ({
    mese,
    valore: mancanti.includes(i) ? null : Math.round(base * (1 + 0.12 * Math.sin(i / 1.7) + i * 0.01)),
  }));
}

function confronto(valore, valoreAp, { inPunti = false, verso = 1, trend } = {}) {
  const delta = valore - valoreAp;
  const calcolabile = inPunti ? valoreAp !== null : valoreAp !== null && valoreAp !== 0;
  const segno = Math.sign(delta) * verso;
  return {
    periodo: PERIODO_2025,
    valore: valoreAp,
    delta: valoreAp === null ? null : delta,
    delta_percentuale: inPunti || !calcolabile ? null : (delta / Math.abs(valoreAp)) * 100, // D78: |AP|
    stato: calcolabile ? (segno > 0 ? "favorevole" : segno < 0 ? "sfavorevole" : "neutro") : null,
    // Con trend richiesto, andamento dello stesso periodo nell'anno precedente.
    ...(trend && valoreAp !== null
      ? { trend: creaTrend(trend[0].valore * (valoreAp / valore), { anno: 2025, numeroMesi: trend.length }) }
      : {}),
  };
}

// Variazione mese per mese, come la calcola il backend (kpi.py).
function conVariazioneMensile(esito, inPunti) {
  const precedente = esito.confronto?.trend;
  if (!esito.trend || !precedente) return esito;
  esito.trend = esito.trend.map((punto, i) => {
    const passato = precedente[i]?.valore ?? null;
    if (punto.valore === null || passato === null) return { ...punto, confronto: { delta: null, delta_percentuale: null, stato: null } };
    const delta = punto.valore - passato;
    const calcolabile = inPunti || passato !== 0;
    return { ...punto, confronto: {
      delta,
      delta_percentuale: !inPunti && calcolabile ? (delta / Math.abs(passato)) * 100 : null,
      stato: calcolabile ? (delta > 0 ? "favorevole" : delta < 0 ? "sfavorevole" : "neutro") : null,
    } };
  });
  return esito;
}

function risposta(misura, unita, decimali, valore, valoreAp, opzioni = {}) {
  return conVariazioneMensile({
    tipo: "kpi",
    misura,
    unita,
    decimali,
    periodo: PERIODO_2026,
    valore,
    ...(opzioni.senzaConfronto ? {} : { confronto: confronto(valore, valoreAp, opzioni) }),
    ...(opzioni.trend ? { trend: opzioni.trend } : {}),
  }, opzioni.inPunti);
}

// K1: i quattro indicatori iniziali, uno per unità.
export const INDICATORI = [
  { titolo: "Fatturato netto", risposta: risposta("fatturato_netto", "EUR", 0, 1250000, 1000000, { trend: creaTrend(110000) }) },
  { titolo: "% margine medio ponderato", risposta: risposta("margine_medio_perc", "PERCENTUALE", 1, 23.4, 21.9, { inPunti: true, trend: creaTrend(23) }) },
  { titolo: "Quantità (peso)", risposta: risposta("quantita_peso", "KG", 0, 482350, 497120, { trend: creaTrend(44000) }) },
  { titolo: "Numero di intestatari", risposta: risposta("nr_intestatari", "CONTEGGIO", 0, 1843, 1843, { trend: creaTrend(1700) }) },
];

// K5 e K6: casi limite del valore e del confronto.
export const CASI_LIMITE = [
  { titolo: "Valore negativo", risposta: risposta("fatturato_netto", "EUR", 0, -12450, -3000, { }) },
  { titolo: "Valore zero", risposta: risposta("fatturato_netto", "EUR", 0, 0, 15000) },
  { titolo: "Nessun dato nel periodo", risposta: risposta("fatturato_netto", "EUR", 0, null, null) },
  { titolo: "Oltre il miliardo", risposta: risposta("fatturato_netto", "EUR", 0, 10725806281.29, 10203339120.57) },
  { titolo: "AP assente", risposta: risposta("fatturato_netto", "EUR", 0, 84300, null) },
  { titolo: "AP zero", risposta: risposta("fatturato_netto", "EUR", 0, 84300, 0) },
  { titolo: "AP negativo", risposta: risposta("fatturato_netto", "EUR", 0, 5000, -10000) },
  { titolo: "% con AP negativo (punti validi)", risposta: risposta("margine_medio_perc", "PERCENTUALE", 1, 4.2, -1.5, { inPunti: true }) },
  { titolo: "Diminuzione", risposta: risposta("fatturato_netto", "EUR", 0, 912000, 1000000) },
  { titolo: "Senza confronto richiesto", risposta: risposta("fatturato_netto", "EUR", 0, 912000, null, { senzaConfronto: true }) },
  { titolo: "Titolo molto lungo per verificare che non esca dalla scheda né si sovrapponga", risposta: risposta("nr_intestatari", "CONTEGGIO", 0, 1843, 1700) },
];

// K7: trend con mesi senza dati; i mesi 5 e 7 isolano il mese 6.
export const TREND_CON_VUOTI = risposta("fatturato_netto", "EUR", 0, 1250000, 1000000, {
  trend: creaTrend(110000, { mancanti: [2, 5, 7] }),
});
