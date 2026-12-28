// Verifiche automatiche del prototipo statico, senza browser: `node --test frontend/kpi/` dalla cartella PoC.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { test } from "node:test";

import {
  descriviTrend,
  descriviVariazione,
  formattaAsse,
  formattaMeseBreve,
  formattaPeriodo,
  formattaValore,
  formattaValoreCompleto,
  mesiIsolati,
} from "./formato.js";
import { CASI_LIMITE, INDICATORI } from "./esempi.js";

// Intl usa spazi non separabili: li normalizzo per confrontare i testi.
const n = (testo) => testo.replace(/[\u00a0\u202f]/g, " ");

test("K1: i quattro indicatori iniziali sono formattati con la loro unità", () => {
  const testi = INDICATORI.map(({ risposta }) => n(formattaValore(risposta.valore, risposta.unita, risposta.decimali)));
  assert.deepEqual(testi, ["1,25 Mln €", "23,4%", "482.350 kg", "1.843"]);
});

test("K5: negativo, zero, assente e oltre il miliardo", () => {
  assert.equal(n(formattaValore(-12450, "EUR", 0)), "-12.450 €");
  assert.equal(n(formattaValore(0, "EUR", 0)), "0 €");
  assert.equal(n(formattaValore(5000, "EUR", 0)), "5.000 €", "separatore delle migliaia anche con 4 cifre");
  assert.equal(n(formattaValore(-0.2, "EUR", 0)), "0 €", "niente -0");
  assert.equal(formattaValore(null, "EUR", 0), "—");
  assert.notEqual(formattaValore(null, "EUR", 0), formattaValore(0, "EUR", 0), "nessun dato diverso da zero");
  assert.equal(n(formattaValore(10725806281.29, "EUR", 0)), "10,73 Mld €");
  assert.equal(n(formattaValoreCompleto(10725806281.29, "EUR", 0)), "10.725.806.281 €");
  assert.equal(n(formattaValore(999999, "EUR", 0)), "999.999 €", "sotto il milione non si abbrevia");
});

test("K6: confronto non disponibile con AP assente o zero", () => {
  for (const titolo of ["AP assente", "AP zero"]) {
    const { risposta } = CASI_LIMITE.find((caso) => caso.titolo === titolo);
    assert.equal(descriviVariazione(risposta.confronto, risposta.unita).disponibile, false, titolo);
  }
});

test("K6: con AP negativo la percentuale usa il valore assoluto al denominatore (D78)", () => {
  // AC 5.000, AP -10.000: (5.000 - (-10.000)) / |-10.000| = +150%, un miglioramento.
  const { risposta } = CASI_LIMITE.find((caso) => caso.titolo === "AP negativo");
  const variazione = descriviVariazione(risposta.confronto, risposta.unita);
  assert.equal(n(variazione.testo), "+150,0%");
  assert.equal(variazione.stato, "favorevole");
});

test("K6: per gli indicatori in percentuale la differenza in punti resta valida", () => {
  const { risposta } = CASI_LIMITE.find((caso) => caso.titolo.startsWith("% con AP negativo"));
  const variazione = descriviVariazione(risposta.confronto, risposta.unita);
  assert.equal(variazione.disponibile, true);
  assert.equal(n(variazione.testo), "+5,7 p.p.");
});

test("K3: % Delta, direzione e stato", () => {
  const aumento = descriviVariazione(INDICATORI[0].risposta.confronto, "EUR");
  assert.equal(n(aumento.testo), "+25,0%");
  assert.equal(aumento.direzione, "aumento");
  assert.equal(aumento.stato, "favorevole");
  assert.equal(aumento.periodo, "gen–nov 2025");
  const invariato = descriviVariazione(INDICATORI[3].risposta.confronto, "CONTEGGIO");
  assert.equal(n(invariato.testo), "0,0%");
  assert.equal(invariato.stato, "neutro");
  assert.equal(descriviVariazione(undefined, "EUR"), null, "confronto non richiesto");
});

test("Etichette degli assi della sparkline", () => {
  assert.equal(n(formattaAsse(1250000, "EUR")), "1,3 Mln");
  assert.equal(n(formattaAsse(950, "CONTEGGIO")), "950");
  assert.equal(n(formattaAsse(1150, "CONTEGGIO")), "1.150", "niente \"K\" sotto il milione");
  assert.equal(n(formattaAsse(24.7, "PERCENTUALE")), "25%");
  assert.equal(formattaMeseBreve("2026-03"), "mar");
});

test("Periodo in formato anno-mese", () => {
  assert.equal(formattaPeriodo({ da: "2026-01", a: "2026-11" }), "gen–nov 2026");
  assert.equal(formattaPeriodo({ da: "2026-03", a: "2026-03" }), "mar 2026");
  assert.equal(formattaPeriodo({ da: "2025-12", a: "2026-02" }), "dic 2025–feb 2026");
});

test("K7: mesi isolati e riassunto testuale del trend", () => {
  assert.deepEqual(mesiIsolati([1, 2, null, 4, null]), [false, false, false, true, false]);
  assert.deepEqual(mesiIsolati([5]), [true]);
  const riassunto = n(descriviTrend([
    { mese: "2026-01", valore: 10 }, { mese: "2026-02", valore: null }, { mese: "2026-03", valore: 30 },
  ], "EUR", 0));
  assert.equal(riassunto, "Andamento mensile: da 10 € (gen 2026) a 30 € (mar 2026); minimo 10 € (gen 2026), massimo 30 € (mar 2026); 1 mese senza dati.");
});

// K9: contrasti WCAG dei colori definiti in kpi.css, per entrambi i temi.
function variabili(css, selettore) {
  const blocco = css.slice(css.indexOf(selettore)).match(/\{([^}]*)\}/)[1];
  return Object.fromEntries([...blocco.matchAll(/--([\w-]+):\s*(#[0-9a-f]{6})/gi)].map((m) => [m[1], m[2]]));
}
function luminanza(esadecimale) {
  const [r, g, b] = [1, 3, 5].map((i) => parseInt(esadecimale.slice(i, i + 2), 16) / 255)
    .map((c) => (c <= 0.03928 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4));
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}
function contrasto(a, b) {
  const [chiaro, scuro] = [luminanza(a), luminanza(b)].sort((x, y) => y - x);
  return (chiaro + 0.05) / (scuro + 0.05);
}

test("K9: contrasti dei colori in entrambi i temi", () => {
  const css = readFileSync(new URL("./kpi.css", import.meta.url), "utf8");
  const chiaro = variabili(css, ":root");
  const temi = { chiaro, scuro: { ...chiaro, ...variabili(css, '[data-tema="scuro"]') } };
  for (const [nome, colori] of Object.entries(temi)) {
    for (const testo of ["kpi-testo", "kpi-testo-secondario", "kpi-favorevole", "kpi-sfavorevole", "kpi-neutro"]) {
      const valore = contrasto(colori[testo], colori["kpi-sfondo"]);
      assert.ok(valore >= 4.5, `${nome}: ${testo} ha contrasto ${valore.toFixed(2)}`);
    }
    for (const grafico of ["kpi-trend", "kpi-trend-confronto", "kpi-focus", "kpi-bordo"]) {
      const valore = contrasto(colori[grafico], colori["kpi-sfondo"]);
      const soglia = grafico === "kpi-bordo" ? 1.5 : 3;
      assert.ok(valore >= soglia, `${nome}: ${grafico} ha contrasto ${valore.toFixed(2)}`);
    }
  }
});

test("Una variazione che arrotondata vale 0,0 è indicata come invariata", () => {
  const quasiZero = { periodo: null, valore: 100, delta: 0.04, delta_percentuale: 0.04, stato: "favorevole" };
  const variazione = descriviVariazione(quasiZero, "EUR");
  assert.equal(n(variazione.testo), "0,0%");
  assert.equal(variazione.direzione, "invariato");
  assert.equal(variazione.stato, "neutro");
  assert.equal(variazione.testoStato, "Invariato");
  const piccolaMaVisibile = descriviVariazione({ ...quasiZero, delta_percentuale: 0.06 }, "EUR");
  assert.equal(piccolaMaVisibile.stato, "favorevole", "+0,1% resta favorevole");
});
