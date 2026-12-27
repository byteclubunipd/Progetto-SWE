// Formattazione della scheda KPI: funzioni pure, senza DOM, verificabili con `node --test`.
// Le regole sono quelle della sezione "Progettazione della scheda KPI" del README della PoC.

const LOCALE = "it-IT";
const SOGLIA_ABBREVIAZIONE = 1_000_000;
const MESI = ["gen", "feb", "mar", "apr", "mag", "giu", "lug", "ago", "set", "ott", "nov", "dic"];

// Unità previste dal catalogo degli indicatori.
const OPZIONI_UNITA = {
  EUR: { style: "currency", currency: "EUR" },
  KG: { style: "unit", unit: "kilogram" },
  CONTEGGIO: {},
};

function formattatore(unita, decimali, compatto) {
  const opzioni = {
    ...OPZIONI_UNITA[unita],
    signDisplay: "negative", // evita "-0"
    useGrouping: "always", // "5.000" e non "5000", come per le cifre più lunghe
    minimumFractionDigits: compatto ? 0 : decimali,
    maximumFractionDigits: compatto ? 2 : decimali,
  };
  if (compatto) opzioni.notation = "compact";
  return new Intl.NumberFormat(LOCALE, opzioni);
}

function formattaPercentuale(valore, decimali) {
  return new Intl.NumberFormat(LOCALE, {
    style: "percent",
    signDisplay: "negative",
    minimumFractionDigits: decimali,
    maximumFractionDigits: decimali,
  }).format(valore / 100);
}

/** Valore come compare nella scheda: abbreviato da un milione in su. `null` → "—". */
export function formattaValore(valore, unita, decimali = 0) {
  if (valore === null || valore === undefined || Number.isNaN(valore)) return "—";
  if (unita === "PERCENTUALE") return formattaPercentuale(valore, decimali);
  const compatto = Math.abs(valore) >= SOGLIA_ABBREVIAZIONE;
  return formattatore(unita, decimali, compatto).format(valore);
}

/** Etichetta breve per l'asse y della sparkline: "1,2 Mln", "1.150", "25%". */
export function formattaAsse(valore, unita) {
  if (unita === "PERCENTUALE") {
    return new Intl.NumberFormat(LOCALE, { style: "percent", maximumFractionDigits: 0 }).format(valore / 100);
  }
  // Come per il valore: forma abbreviata solo da un milione in su ("K" non si usa in italiano).
  const compatto = Math.abs(valore) >= SOGLIA_ABBREVIAZIONE;
  return new Intl.NumberFormat(LOCALE, {
    useGrouping: "always",
    maximumFractionDigits: compatto ? 1 : 0,
    ...(compatto ? { notation: "compact" } : {}),
  }).format(valore);
}

/** Mese abbreviato per l'asse x: "2026-03" → "mar". */
export function formattaMeseBreve(testo) {
  return MESI[Number(testo.split("-")[1]) - 1];
}

/** Valore completo, per tooltip e lettori di schermo. */
export function formattaValoreCompleto(valore, unita, decimali = 0) {
  if (valore === null || valore === undefined || Number.isNaN(valore)) return "nessun dato";
  if (unita === "PERCENTUALE") return formattaPercentuale(valore, decimali);
  return formattatore(unita, decimali, false).format(valore);
}

export function eAbbreviato(valore, unita) {
  return unita !== "PERCENTUALE" && valore !== null && valore !== undefined
    && Math.abs(valore) >= SOGLIA_ABBREVIAZIONE;
}

function meseDaTesto(testo) {
  const [anno, mese] = testo.split("-").map(Number);
  return { anno, mese };
}

/** "2026-01".."2026-11" → "gen–nov 2026"; anni diversi → "dic 2025–feb 2026". */
export function formattaPeriodo(periodo) {
  if (!periodo) return "";
  const da = meseDaTesto(periodo.da);
  const a = meseDaTesto(periodo.a);
  if (da.anno === a.anno && da.mese === a.mese) return `${MESI[da.mese - 1]} ${da.anno}`;
  if (da.anno === a.anno) return `${MESI[da.mese - 1]}–${MESI[a.mese - 1]} ${a.anno}`;
  return `${MESI[da.mese - 1]} ${da.anno}–${MESI[a.mese - 1]} ${a.anno}`;
}

export function formattaMese(testo) {
  const { anno, mese } = meseDaTesto(testo);
  return `${MESI[mese - 1]} ${anno}`;
}

const TESTO_STATO = { favorevole: "Favorevole", sfavorevole: "Sfavorevole", neutro: "Invariato" };

/**
 * Testo della variazione. Restituisce `null` se il confronto non è stato richiesto,
 * `{ disponibile: false }` se è stato richiesto ma non è calcolabile.
 * Per gli indicatori in percentuale la variazione è `delta` in punti percentuali.
 */
export function descriviVariazione(confronto, unita) {
  if (!confronto) return null;
  const inPunti = unita === "PERCENTUALE";
  const numero = inPunti ? confronto.delta : confronto.delta_percentuale;
  if (numero === null || numero === undefined || !confronto.stato) {
    return { disponibile: false, testo: "Confronto non disponibile" };
  }
  const formato = new Intl.NumberFormat(LOCALE, {
    signDisplay: "exceptZero",
    minimumFractionDigits: 1,
    maximumFractionDigits: 1,
  });
  const arrotondato = Number(numero.toFixed(1));
  const direzione = arrotondato > 0 ? "aumento" : arrotondato < 0 ? "diminuzione" : "invariato";
  // Una variazione che a schermo vale 0,0 non è né favorevole né sfavorevole (es. +0,04%).
  const stato = direzione === "invariato" ? "neutro" : confronto.stato;
  return {
    disponibile: true,
    testo: inPunti ? `${formato.format(numero)} p.p.` : `${formato.format(numero)}%`,
    freccia: { aumento: "▲", diminuzione: "▼", invariato: "■" }[direzione],
    direzione,
    stato,
    testoStato: TESTO_STATO[stato],
    periodo: formattaPeriodo(confronto.periodo),
  };
}

/** Mesi da disegnare come punto: con un valore, ma senza valori nei mesi vicini. */
export function mesiIsolati(valori) {
  return valori.map((valore, i) => valore !== null
    && (i === 0 || valori[i - 1] === null)
    && (i === valori.length - 1 || valori[i + 1] === null));
}

/** Riassunto testuale del trend, per chi non vede il grafico. */
export function descriviTrend(trend, unita, decimali) {
  const presenti = trend.filter((punto) => punto.valore !== null);
  if (!presenti.length) return "Andamento mensile: nessun dato.";
  const primo = presenti[0];
  const ultimo = presenti[presenti.length - 1];
  const minimo = presenti.reduce((a, b) => (b.valore < a.valore ? b : a));
  const massimo = presenti.reduce((a, b) => (b.valore > a.valore ? b : a));
  const f = (punto) => `${formattaValoreCompleto(punto.valore, unita, decimali)} (${formattaMese(punto.mese)})`;
  const mancanti = trend.length - presenti.length;
  return `Andamento mensile: da ${f(primo)} a ${f(ultimo)}; minimo ${f(minimo)}, massimo ${f(massimo)}`
    + (mancanti ? `; ${mancanti} ${mancanti === 1 ? "mese" : "mesi"} senza dati.` : ".");
}
