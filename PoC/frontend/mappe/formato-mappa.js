// Funzioni pure della card mappa, condivise dalle due librerie e verificate da mappe.test.mjs.
import { formattaValore, formattaValoreCompleto } from "../kpi/formato.js";

const LUOGO = { punto_consegna: ["punto di consegna", "punti di consegna"], intestatario: ["intestatario", "intestatari"] };

/** Raggio della bolla in pixel: l'area è proporzionale al valore (scala con radice quadrata). */
export function raggio(valore, massimo, { minimo = 3, massimoRaggio = 20 } = {}) {
  if (valore === null || valore <= 0 || !(massimo > 0)) return minimo;
  return Math.max(minimo, Math.sqrt(valore / massimo) * massimoRaggio);
}

/** Valore più grande tra i punti, per la scala delle bolle. */
export function valoreMassimo(punti) {
  return punti.reduce((massimo, punto) => Math.max(massimo, punto.valore ?? 0), 0);
}

export function nomeLuogo(luogo, quanti) {
  const [singolare, plurale] = LUOGO[luogo] ?? LUOGO.punto_consegna;
  return quanti === 1 ? singolare : plurale;
}

/** Avviso sui clienti senza coordinate, che non compaiono sulla mappa. Null se non ce ne sono. */
export function testoEsclusi(risposta) {
  const { punti, quota_percentuale: quota } = risposta.esclusi;
  if (!punti) return null;
  const numero = new Intl.NumberFormat("it-IT").format(punti);
  const parte = quota === null
    ? ""
    : ` (${new Intl.NumberFormat("it-IT", { maximumFractionDigits: 1 }).format(quota)}% del valore)`;
  return `${numero} ${nomeLuogo(risposta.luogo, punti)} senza posizione non ${punti === 1 ? "è" : "sono"} sulla mappa${parte}.`;
}

/** Provincia tra parentesi, oppure "" se manca o è "ZZ" (non disponibile, ad esempio per i clienti esteri). */
export function testoProvincia(punto) {
  return punto.provincia && punto.provincia !== "ZZ" ? ` (${punto.provincia})` : "";
}

/** Testo del tooltip di un punto. È testo semplice: chi lo mostra non deve interpretarlo come HTML. */
export function testoPunto(punto, risposta) {
  return `${punto.nome}${testoProvincia(punto)}: ${formattaValoreCompleto(punto.valore, risposta.unita, risposta.decimali)}`;
}

/** Riassunto per i lettori di schermo: la mappa non è leggibile senza vista. */
export function riassunto(risposta, quanti = 3) {
  const totale = risposta.punti.length;
  if (!totale) return "Nessun punto da mostrare nel periodo.";
  const primi = risposta.punti
    .slice(0, quanti)
    .map((punto) => `${punto.nome}${testoProvincia(punto)}, ${formattaValore(punto.valore, risposta.unita, risposta.decimali)}`)
    .join("; ");
  const esclusi = testoEsclusi(risposta);
  return `${totale} ${nomeLuogo(risposta.luogo, totale)} sulla mappa. Valori più alti: ${primi}.${esclusi ? ` ${esclusi}` : ""}`;
}

/** Punti di prova attorno all'Italia, per misurare le prestazioni con molti marker. */
export function puntiDiProva(quanti) {
  let seme = 7;
  const casuale = () => ((seme = (seme * 16807) % 2147483647) / 2147483647);
  return Array.from({ length: quanti }, (_, i) => ({
    id: i,
    nome: `Prova ${i + 1}`,
    provincia: null,
    lat: 37 + casuale() * 9,
    lon: 7 + casuale() * 11,
    valore: Math.round(casuale() ** 3 * 1e7),
  }));
}
