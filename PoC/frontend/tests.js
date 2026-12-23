/*
 * Test di valutazione. Si eseguono dal pannello "Test di valutazione" dopo "Connetti e carica".
 * Da terminale (licenza Simple Table, da verificare PRIMA di adottarla):
 *   npm view simple-table-core@4.3.4 license
 *   npm pack simple-table-core@4.3.4 && tar -xzf simple-table-core-4.3.4.tgz && cat package/LICENSE*
 * Le soglie (es. 2000 ms) sono proposte da concordare nel gruppo.
 */
const D = () => window.__dash;
const out = document.querySelector("#test-output");
const results = [];
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const frames = () => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
const pct = (arr, p) => [...arr].sort((a, b) => a - b)[Math.min(arr.length - 1, Math.floor(p * arr.length))];

function rec(name, pass, detail) {
    results.push({ test: name, esito: pass === null ? "INFO" : pass ? "OK" : "FAIL", dettaglio: detail });
    out.textContent = results.map((r) => `[${r.esito}] ${r.test} — ${r.dettaglio}`).join("\n");
}

async function mountTemp(options) {
    const host = document.createElement("div");
    // Con layout reale ma invisibile: fuori schermo (left:-9999px) la virtualizzazione potrebbe non disegnare nulla.
    host.style.cssText = "position:fixed;left:0;top:0;width:900px;height:400px;opacity:0;pointer-events:none;z-index:-1";
    document.body.append(host);
    const table = new window.SimpleTableVanilla(host, { height: "400px", ...options });
    table.mount(); // Quick Start (vanilla): il costruttore non basta, serve mount()
    return { table, host };
}

// Le API di pivot/export stanno sull'istanza o su getAPI(), a seconda della versione.
const apiDi = (table, metodo) => [table, table.getAPI?.()].find((o) => typeof o?.[metodo] === "function");

// Attende che la pivot produca righe (si calcola in modo asincrono). Restituisce righe e millisecondi.
async function attendiPivot(table, timeoutMs = 20000) {
    const inizio = performance.now();
    while (performance.now() - inizio < timeoutMs) {
        const righe = apiDi(table, "getPivotedRows")?.getPivotedRows?.();
        if (Array.isArray(righe) && righe.length) return { righe, ms: performance.now() - inizio };
        await sleep(50);
    }
    return { righe: [], ms: performance.now() - inizio };
}

const COLS = [
    { accessor: "canale", label: "Canale", type: "string" },
    { accessor: "anno", label: "Anno", type: "string" },
    { accessor: "fatturato_netto", label: "Fatturato", type: "number" },
];
const PIVOT = { rows: ["canale"], columns: ["anno"], values: [{ accessor: "fatturato_netto", aggregation: { type: "sum" } }] };

async function t0() {
    rec("T0 versioni", null, `ECharts ${window.echarts?.version} | Plotly ${window.Plotly?.version} | SimpleTableVanilla: ${typeof window.SimpleTableVanilla}`);
}

async function t1() {
    const d = D();
    if (!d.lastPivot || !d.lastResponse) return rec("T1", false, "Carica prima i dati (Connetti e carica).");
    const cols = d.flattenCols(d.lastPivot.columns).filter((c) => c.field !== "canale");
    const flat = [];
    for (const r of d.lastPivot.rows) {
        for (const c of cols) flat.push({ canale: r.canale, anno: String(c.title), fatturato_netto: Number(r[c.field]) || 0 });
    }
    const year = d.yearSelect.value;
    const filtered = ["provincia", "linea", "agente"].some(key =>
        document.getElementById("f-" + key).value !== "");
    if (filtered) {
        rec("T1a", null, "Ripristinare i filtri globali per il confronto con /db/fatturato.");
    } else {
        const response = await fetch(d.backendBaseUrl() + "/db/fatturato?anno=" + year);
        if (!response.ok) throw new Error("Errore verifica fatturato: HTTP " + response.status);
        const reference = (await response.json()).canali;
        const api = new Map(reference.map(r => [r.canale, r.fatturato_netto]));
        const cube = new Map(flat.filter(r => r.anno === year).map(r => [r.canale, r.fatturato_netto]));
        const keys = new Set([...api.keys(), ...cube.keys()]);
        const diffs = [...keys].filter(k => !cube.has(k) || !api.has(k) ||
            Math.round(cube.get(k) * 100) !== Math.round(api.get(k) * 100));
        rec("T1a pivot DuckDB vs /db/fatturato (" + year + ")", diffs.length === 0,
            diffs.length ? "Differenze: " + diffs.join(", ") : api.size + " canali coincidenti");
    }

    // FIX: servono id riga (getRowId) e un'attesa: la pivot si calcola in modo asincrono.
    const withIds = flat.map((r, i) => ({ id: `r${i}`, ...r }));
    const { table, host } = await mountTemp({
        columns: COLS, rows: withIds, pivot: PIVOT, getRowId: ({ row }) => String(row.id),
    });
    const { righe: pivoted } = await attendiPivot(table, 5000);
    const source = pivoted.length ? "getPivotedRows" : "nessuno";
    const grand = flat.reduce((s, f) => s + f.fatturato_netto, 0);
    const nums = pivoted.flatMap((r) => Object.values(r).filter((v) => typeof v === "number"));
    // Fallback: cerco le cifre del totale nel testo disegnato (separatori ignorati).
    const text = host.innerText.replace(/[.,\s']/g, "");
    const inDom = [Math.floor(grand), Math.round(grand)].some((n) => text.includes(String(n)));
    const methods = Object.getOwnPropertyNames(Object.getPrototypeOf(table)).filter((m) => !m.startsWith("_")).join(", ").slice(0, 300);
    rec("T1b pivot Simple Table: totale generale", nums.some((v) => Math.abs(v - grand) < 0.01) || inDom,
        `atteso ${grand.toFixed(2)}; sorgente righe: ${source} (${pivoted.length}); totale nel DOM: ${inDom}; pivot attivo: ${JSON.stringify(apiDi(table, "getPivot")?.getPivot() ?? null)?.slice(0, 80)}; metodi: ${methods}`);
    console.table(pivoted);
    table.destroy?.();
    host.remove();
}

async function t2() {
    let longest = 0;
    let observer;
    try {
        observer = new PerformanceObserver((l) => l.getEntries().forEach((e) => { longest = Math.max(longest, e.duration); }));
        observer.observe({ entryTypes: ["longtask"] });
    } catch { /* longtask non supportato */ }
    // 10.000 e 100.000 righe sono i volumi realistici di un cubo pre-aggregato (pass/fail);
    // 500.000 è un test di stress per trovare il limite (solo informativo).
    for (const [n, accettazione] of [[10000, true], [100000, true], [500000, false]]) {
        const rows = Array.from({ length: n }, (_, i) => ({
            id: `r${i}`, canale: `C${i % 8}`, anno: String(2020 + (i % 6)), prodotto: `P${i % 200}`, fatturato_netto: (i % 1000) + 0.5,
        }));
        longest = 0;
        const t0 = performance.now();
        const { table, host } = await mountTemp({
            columns: [...COLS, { accessor: "prodotto", label: "Prodotto", type: "string" }],
            rows, getRowId: ({ row }) => String(row.id),
            pivot: { ...PIVOT, rows: ["canale", "prodotto"] },
        });
        const { righe, ms: msPivot } = await attendiPivot(table, 30000);
        await frames();
        const ms = performance.now() - t0;
        await sleep(100);
        const attiva = righe.length > 0;
        const dettaglio = `pivot attiva: ${attiva} (${righe.length} righe), montaggio+pivot ${ms.toFixed(0)} ms (attesa pivot ${msPivot.toFixed(0)} ms), long task max ${longest.toFixed(0)} ms`;
        rec(`T2 pivot client-side su ${n} righe${accettazione ? "" : " (stress, informativo)"}`,
            accettazione ? attiva && ms < 2000 : null, `${dettaglio}${accettazione ? " (soglia proposta 2000 ms)" : ""}`);
        table.destroy?.();
        host.remove();
        await sleep(50);
    }
    observer?.disconnect();
}

async function t3() {
    const d = D();
    const start = d.themeMode;
    const t0 = performance.now();
    d.applyTheme(start === "dark" ? "light" : "dark");
    await sleep(300);
    d.applyTheme(start);
    rec("T3 cambio tema a caldo (andata e ritorno)", true,
        `${(performance.now() - t0 - 300).toFixed(0)} ms senza ricaricare. Controlla a occhio i 4 componenti.`);
}

async function t4() {
    const d = D();
    const csv = apiDi(d.simpleTable ?? {}, "exportToCSV");
    if (csv) {
        try {
            csv.exportToCSV({ filename: "test-export-simpletable.csv" });
            rec("T4a Simple Table: exportToCSV", true, "export CSV avviato (apri il file scaricato). XLSX e PDF non sono documentati.");
        } catch (error) {
            rec("T4a Simple Table: exportToCSV", false, error.message);
        }
    } else {
        rec("T4a Simple Table: exportToCSV", false, "exportToCSV non trovato né sull'istanza né su getAPI()");
    }
    for (const [fmt, available] of [["csv", true], ["xlsx", typeof window.XLSX !== "undefined"], ["pdf", typeof window.jspdf !== "undefined"]]) {
        if (!available) { rec(`T4b Tabulator ${fmt}`, false, "libreria mancante"); continue; }
        const t0 = performance.now();
        try {
            d.pivotTable.download(fmt, `test-export.${fmt}`, fmt === "pdf" ? { orientation: "landscape", title: "Pivot" } : undefined);
            rec(`T4b Tabulator download ${fmt}`, true, `avviato in ${(performance.now() - t0).toFixed(0)} ms (apri il file scaricato per verificarlo)`);
        } catch (error) {
            rec(`T4b Tabulator download ${fmt}`, false, error.message);
        }
        await sleep(300);
    }
}

async function t5() {
    const d = D();
    if (!d.grid) return rec("T5", false, "Griglia non inizializzata.");
    const el = document.getElementById("widget-echarts-chart");
    const node = d.grid.save(false).find((n) => n.id === "echarts-chart");
    d.grid.update(el, { x: node.x === 0 ? 1 : 0 });
    await sleep(150);
    const widgets = d.layout.widget;
    const simple = widgets.find((w) => w.id === "simple-table");
    rec("T5 layout salvato completo dopo uno spostamento", widgets.length === 4 && simple?.tipo === "table",
        `widget nel layout: ${widgets.length}/4, tipo simple-table: ${simple?.tipo}`);
    d.grid.update(el, { x: node.x });
}

async function t6() {
    const d = D();
    if (!d.lastResponse) return rec("T6", false, "Carica prima i dati.");
    if (d.chartTypeSelect.value === "gauge") return rec("T6", null, "Salta: seleziona bar, line o pie.");
    const total = d.lastResponse.totale;
    const e = (d.echarts.getOption().series[0].data || []).map((v) => (typeof v === "object" ? v.value : v));
    const trace = d.plotlyElement.data?.[0];
    const p = trace?.y ?? trace?.values ?? [];
    const sum = (arr) => arr.reduce((s, v) => s + Number(v), 0);
    const expected = d.lastResponse.canali.map(row => row.fatturato_netto);
    const matches = values => values.length === expected.length &&
        values.every((v,i) => Math.round(Number(v)*100) === Math.round(expected[i]*100)) &&
        Math.abs(sum(values) - total) < 0.01;
    rec("T6 Coerenza dei grafici con i canali e il KPI", matches(e) && matches(p),
        `punti ECharts ${e.length}, Plotly ${p.length}, somma ${sum(e).toFixed(2)} vs API ${Number(total).toFixed(2)}`);
}

async function t7() {
    const d = D();
    const url = `${d.backendBaseUrl()}/db/fatturato?anno=${d.yearSelect.value}`;
    for (const concurrency of [1, 5, 20]) {
        const times = [];
        const run = async () => {
            const s = performance.now();
            await (await fetch(url)).json();
            times.push(performance.now() - s);
        };
        const t0 = performance.now();
        for (let i = 0; i < 5; i += 1) await Promise.all(Array.from({ length: concurrency }, run));
        rec(`T7 /db/fatturato, ${concurrency} richieste parallele`, null,
            `n=${times.length}, p50 ${pct(times, 0.5).toFixed(0)} ms, p95 ${pct(times, 0.95).toFixed(0)} ms, totale ${(performance.now() - t0).toFixed(0)} ms`);
    }
}

document.querySelector("#run-tests").addEventListener("click", async (event) => {
    const button = event.currentTarget;
    button.disabled = true;
    results.length = 0;
    for (const test of [t0, t1, t2, t3, t4, t5, t6, t7]) {
        try { await test(); } catch (error) { rec(test.name.toUpperCase(), false, `eccezione: ${error.message}`); }
    }
    console.table(results);
    button.disabled = false;
});
