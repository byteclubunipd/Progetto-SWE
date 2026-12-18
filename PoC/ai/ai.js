const $ = (s) => document.querySelector(s);
const base = () => $("#url").value.replace(/\/$/, "");
const post = (path, corpo) => fetch(base() + path, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(corpo) });
let stato = null;
let storia = [];
const grafici = [];

const euro = (v) => new Intl.NumberFormat("it-IT", { style: "currency", currency: "EUR", maximumFractionDigits: 0 }).format(v);
const messaggio = (testo) => { $("#stato").textContent = testo; };

async function riparti() {
 
  const r = await fetch(base() + "/dashboard/v2/seed/");
  stato = await r.json();
  storia = [];
  $("#ops").textContent = "";
  await disegna();
}

async function applica() {
  const prompt = $("#prompt").value.trim();
  if (!prompt) return;
  $("#applica").disabled = true;
  messaggio("Richiesta in corso…");
  try {
    const r = await post("/ai/edit", { provider: $("#provider").value, prompt, stato });
    const d = await r.json();
    if (!r.ok) { messaggio(`Errore ${r.status}: ${JSON.stringify(d.detail ?? d)}`); return; }
    $("#ops").textContent = JSON.stringify({ ops: d.ops, errori: d.errori, retries: d.retries, usage: d.usage, latenza_ms: d.latenza_ms }, null, 2);
    if (!d.ok) { messaggio("Risposta non valida dopo il retry: stato invariato."); return; }
    if (d.rifiuto) { messaggio(`Rifiutata: ${d.rifiuto}`); return; }
    if (d.chiarimento) { messaggio(`Serve un chiarimento: ${d.chiarimento}`); return; }
    storia.push(stato);
    stato = d.stato_nuovo;
    messaggio(`Applicata in ${d.latenza_ms} ms (${d.usage.input}/${d.usage.output} token).`);
    await disegna();
  } catch (e) {
    messaggio(`Backend non raggiungibile: ${e.message} base url ${base()}`);
  } finally {
    $("#applica").disabled = false;
  }
}

async function disegna() {
  grafici.splice(0).forEach((g) => g.dispose?.() ?? g.destroy?.());
  const radice = $("#dashboard");
  radice.innerHTML = "";
  for (const s of stato.sezioni) {
    const sec = document.createElement("section");
    sec.innerHTML = `<h2></h2><div class="grid"></div>`;
    sec.querySelector("h2").textContent = `${s.titolo} — ${s.azienda} `;
    if (s.protetta) sec.querySelector("h2").insertAdjacentHTML("beforeend", '<span class="badge">protetta</span>');
    const griglia = sec.querySelector(".grid");
    if (!s.widget.length) griglia.innerHTML = '<p class="vuota">Sezione vuota</p>';
    radice.append(sec);
    for (const w of s.widget) {
      const l = w.layout;
      const card = document.createElement("article");
      card.className = "card";
      card.style.gridColumn = `${l.x + 1} / span ${l.w}`;
      card.style.gridRow = `${l.y + 1} / span ${l.h}`;
      card.innerHTML = '<h3></h3><div class="corpo"></div>';
      card.querySelector("h3").textContent = w.titolo;
      griglia.append(card);
      void riempi(w, card.querySelector(".corpo"));
    }
  }
}

async function riempi(w, el) {
  try {
    const r = await post("/db/widget-data", w);
    const d = await r.json();
    if (!r.ok) throw new Error(JSON.stringify(d.detail ?? d));
    // valore null = nessun dato nel periodo (diverso da 0)
    if ((w.tipo === "kpi" || w.tipo === "gauge") && d.valore === null) { el.innerHTML = '<p class="vuota">Nessun dato nel periodo</p>'; return; }
    if (w.tipo === "kpi") {
      // Stessa formattazione del prototipo della scheda KPI: unità della misura (€, %, kg, conteggio) e variazione.
      const { formattaValore, descriviVariazione } = await import("../frontend/kpi/formato.js");
      const valore = document.createElement("div");
      valore.className = "kpi";
      valore.textContent = formattaValore(d.valore, d.unita, d.decimali);
      el.replaceChildren(valore);
      if (d.confronto) {
        const v = descriviVariazione(d.confronto, d.unita);
        const riga = document.createElement("p");
        riga.className = "vuota";
        riga.textContent = v.disponibile ? `${v.freccia} ${v.testo} ${v.testoStato.toLowerCase()} rispetto all'anno precedente` : v.testo;
        valore.append(riga);
      }
      return;
    }
    if (w.tipo === "pivot") { grafici.push(new Tabulator(el, { data: d.rows, columns: d.columns, layout: "fitDataStretch", height: "100%" })); return; }
    if (w.tipo === "table") {
      const cols = [...d.dimensioni.map((x) => ({ title: x, field: x })), { title: "Fatturato netto", field: "fatturato_netto", hozAlign: "right" }];
      grafici.push(new Tabulator(el, { data: d.righe, columns: cols, layout: "fitColumns", height: "100%" }));
      return;
    }
    const chart = echarts.init(el);
    grafici.push(chart);
    if (w.tipo === "gauge") {
      chart.setOption({ series: [{ type: "gauge", min: 0, max: d.target, detail: { formatter: euro(d.valore), fontSize: 14 }, data: [{ value: d.valore }] }] });
      return;
    }
    const x = d.righe.map((r) => String(r[d.dimensioni[0]]));
    const y = d.righe.map((r) => r.fatturato_netto);
    chart.setOption(w.tipo === "pie"
      ? { tooltip: {}, series: [{ type: "pie", radius: "65%", data: x.map((n, i) => ({ name: n, value: y[i] })) }] }
      : { tooltip: {}, xAxis: { type: "category", data: x }, yAxis: { type: "value" }, series: [{ type: w.tipo, data: y }] });
  } catch (e) {
    el.innerHTML = `<p class="vuota">Dati non disponibili: ${e.message}</p>`;
  }
}

$("#applica").addEventListener("click", applica);
$("#annulla").addEventListener("click", async () => { if (storia.length) { stato = storia.pop(); await disegna(); } });
$("#reset").addEventListener("click", riparti);
riparti().catch((e) => messaggio(`Backend non raggiungibile: ${e.message} base url ${base()}`));
