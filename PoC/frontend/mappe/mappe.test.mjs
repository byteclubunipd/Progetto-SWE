// Test delle funzioni pure della card mappa: node --test frontend/mappe/mappe.test.mjs
import assert from "node:assert/strict";
import test from "node:test";
import { nomeLuogo, puntiDiProva, raggio, riassunto, testoEsclusi, testoProvincia, testoPunto, valoreMassimo } from "./formato-mappa.js";

const n = (testo) => testo.replace(/\u00a0|\u202f/g, " ");

const RISPOSTA = {
  tipo: "map", unita: "EUR", decimali: 0, luogo: "punto_consegna",
  punti: [
    { nome: "Cliente Verona", provincia: "VR", lat: 45.4, lon: 11, valore: 53066953 },
    { nome: "Cliente Roma", provincia: "RM", lat: 41.9, lon: 12.5, valore: 1250000 },
    { nome: "Cliente estero", provincia: "ZZ", lat: 48.1, lon: 11.6, valore: 900 },
  ],
  esclusi: { punti: 658, valore: 1204605274, quota_percentuale: 42.5 },
};

test("Area della bolla proporzionale al valore", () => {
  assert.equal(raggio(100, 100), 20);
  assert.equal(raggio(25, 100), 10, "un quarto del valore, metà del raggio");
  assert.equal(raggio(0, 100), 3, "valore nullo o negativo: raggio minimo, il punto resta visibile");
  assert.equal(raggio(null, 100), 3);
  assert.equal(raggio(-5, 100), 3);
  assert.equal(raggio(10, 0), 3, "nessun valore positivo");
  assert.equal(valoreMassimo(RISPOSTA.punti), 53066953);
});

test("Avviso sui punti senza posizione", () => {
  assert.equal(n(testoEsclusi(RISPOSTA)), "658 punti di consegna senza posizione non sono sulla mappa (42,5% del valore).");
  assert.equal(
    testoEsclusi({ ...RISPOSTA, luogo: "intestatario", esclusi: { punti: 1, valore: null, quota_percentuale: null } }),
    "1 intestatario senza posizione non è sulla mappa.",
  );
  assert.equal(testoEsclusi({ ...RISPOSTA, esclusi: { punti: 0, valore: 0, quota_percentuale: 0 } }), null);
  assert.equal(nomeLuogo("intestatario", 2), "intestatari");
});

test("Tooltip con provincia e valore completo", () => {
  assert.equal(n(testoPunto(RISPOSTA.punti[0], RISPOSTA)), "Cliente Verona (VR): 53.066.953 €");
  assert.equal(n(testoPunto(RISPOSTA.punti[2], RISPOSTA)), "Cliente estero: 900 €", "provincia N/D (ZZ) non mostrata");
});

test("Riassunto per i lettori di schermo", () => {
  const testo = n(riassunto(RISPOSTA, 2));
  assert.ok(testo.startsWith("3 punti di consegna sulla mappa. Valori più alti: Cliente Verona (VR), 53,07 Mln €; Cliente Roma (RM), 1,25 Mln €."), testo);
  assert.ok(testo.endsWith("(42,5% del valore)."));
  assert.equal(riassunto({ ...RISPOSTA, punti: [] }), "Nessun punto da mostrare nel periodo.");
});

test("Punti di prova riproducibili e in Italia", () => {
  const punti = puntiDiProva(1000);
  assert.deepEqual(punti, puntiDiProva(1000));
  assert.ok(punti.every((p) => p.lat >= 37 && p.lat <= 46 && p.lon >= 7 && p.lon <= 18 && p.valore >= 0));
});

test("Provincia non disponibile (ZZ) nascosta sia nel tooltip sia nel riassunto", () => {
  const estero = RISPOSTA.punti[2];
  assert.equal(testoProvincia(estero), "");
  assert.equal(testoProvincia({ ...estero, provincia: null }), "");
  assert.equal(testoProvincia(RISPOSTA.punti[0]), " (VR)");
  assert.ok(!testoPunto(estero, RISPOSTA).includes("ZZ"));
  const conEstero = { ...RISPOSTA, punti: [estero, ...RISPOSTA.punti.slice(0, 2)] };
  assert.ok(!riassunto(conEstero).includes("ZZ"), riassunto(conEstero));
});
