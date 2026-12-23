import { exportTabulatorExcel, exportSimpleTableExcel } from "./export-excel.js";

const STORAGE_KEY = "smartdashboard.backend-url";
const backendInput = document.querySelector("#backend-url");
const form = document.querySelector("#connection-form");
const yearSelect = document.querySelector("#year");
const chartTypeSelect = document.querySelector("#chart-type");
const targetInput = document.querySelector("#gauge-target");
const targetControl = document.querySelector("#target-control");
const connectionStatus = document.querySelector("#connection-status");
const dataStatus = document.querySelector("#data-status");
const pivotStatus = document.querySelector("#pivot-status");
const simpleTableElement = document.querySelector("#simple-table");
const echartsElement = document.querySelector("#echarts-chart");
const plotlyElement = document.querySelector("#plotly-chart");
const specPreview = document.querySelector("#spec-preview");

let lastResponse;
let dashboardDefinition;
let dashboardDefinitionPromise;
let dashboardGrid;
let simpleTableInstance;
let lastPivot;

const THEMES = {
    dark: { text: "#f1f5f9", sub: "#cbd5e1", steps: ["#7f3b3d", "#7a6330", "#2f6b4b"], st: "modern-dark", tab: "tabulator_midnight.min.css" },
    light: { text: "#172033", sub: "#475569", steps: ["#f7d8d9", "#f7e9c9", "#d8efe2"], st: "modern-light", tab: "tabulator.min.css" },
};
let themeMode = localStorage.getItem("smartdashboard.theme") === "light" ? "light" : "dark";
const pal = () => THEMES[themeMode];

// Le colonne raggruppate di Tabulator (pivot per anno) non hanno `field`: le appiattisco.
const flattenCols = (cols) => cols.flatMap((c) => (c.columns ? flattenCols(c.columns) : [c]));

for (let year = 2010; year <= 2026; year += 1) {
    if (year === 2025) continue;
    yearSelect.add(new Option(String(year), String(year)));
}

backendInput.value = localStorage.getItem(STORAGE_KEY) || "http://127.0.0.1:8000";

let echartsChart = window.echarts.init(echartsElement);
const pivotTable = new window.Tabulator("#pivot-table", {
    height: "100%",
    layout: "fitColumns",
    placeholder: "Nessun dato per i filtri selezionati.",
});
const resizeObserver = new ResizeObserver(() => {
    echartsChart.resize();
    if (window.Plotly) {
        window.Plotly.Plots.resize(plotlyElement);
    }
});
resizeObserver.observe(echartsElement);
resizeObserver.observe(plotlyElement);

function applyTheme(mode) {
    themeMode = mode === "light" ? "light" : "dark";
    localStorage.setItem("smartdashboard.theme", themeMode);
    document.documentElement.dataset.theme = themeMode;
    document.querySelector("#tabulator-css").href =
        `https://cdn.jsdelivr.net/npm/tabulator-tables@6.7.1/dist/css/${pal().tab}`;
    echartsChart.dispose(); // ECharts non cambia tema a caldo: ricreo l'istanza
    echartsChart = window.echarts.init(echartsElement, themeMode === "dark" ? "dark" : null);
    simpleTableInstance?.updateConfig?.({ theme: pal().st });
    if (lastResponse) void renderCharts();
}

function setStatus(element, message, state) {
    element.textContent = message;
    if (state) {
        element.dataset.state = state;
    } else {
        delete element.dataset.state;
    }
}

function backendBaseUrl() {
    const url = new URL(backendInput.value.trim());
    if (!["http:", "https:"].includes(url.protocol)) {
        throw new Error("L'URL backend deve usare HTTP o HTTPS.");
    }
    return url.toString().replace(/\/+$/, "");
}

function formatCurrency(value) {
    return new Intl.NumberFormat("it-IT", {
        style: "currency",
        currency: "EUR",
        maximumFractionDigits: 0,
    }).format(value);
}

function color(name, fallback) {
    return getComputedStyle(document.documentElement).getPropertyValue(name).trim() || fallback;
}

function gaugeValue(total) {
    const target = Number(targetInput.value);
    if (!Number.isFinite(target) || target <= 0) {
        throw new Error("Inserisci un target gauge maggiore di zero.");
    }
    return Math.max(0, Math.min(100, (total / target) * 100));
}

function chartValues(chartSpec) {
    const rows = lastResponse.canali.map((item) => ({
        label: item[chartSpec.x],
        value: item[chartSpec.y],
    }));
    return {
        labels: rows.map((item) => item.label),
        values: rows.map((item) => item.value),
    };
}

// Solo le etichette degli assi sono abbreviate. Tooltip e PDF usano i nomi originali.
function channelTick(name) {
    const full = String(name);
    const short = {
        "GRANDE DISTRIBUZIONE ORGANIZZATA": "GDO",
        "INDUSTRIA ALIMENTARE": "Ind. alim.",
        "INDUSTRIA CASEARIA - COPACKING": "Casearia",
        "RISTORAZIONE COLLETTIVA": "Ristoraz.",
        "CASH & CARRY": "Cash & C."
    };
    return short[full.trim().toUpperCase()] ?? (full.length > 10 ? full.slice(0, 9) + "…" : full);
}

function echartsOption(response, chartType, chartSpec) {
    const { labels, values } = chartValues(chartSpec);
    const commonText = color("--muted", "#64748b");

    if (chartType === "gauge") {
        return {
            backgroundColor: 'transparent',
            title: { text: chartSpec.titolo, left: "center", textStyle: { color: pal().text } },
            tooltip: { formatter: `${formatCurrency(response.totale)}<br/>Target: ${formatCurrency(Number(targetInput.value))}` },
            series: [{
                type: "gauge",
                min: 0,
                max: 100,
                axisLine: { lineStyle: { width: 18, color: [[0.6, "#e56b6f"], [0.85, "#f0b44d"], [1, "#49a779"]] } },
                pointer: { itemStyle: { color: "#3157d5" } },
                detail: { formatter: "{value}%", valueAnimation: true, color: "#f1f5f9" },
                data: [{ value: gaugeValue(response.totale), name: "Raggiungimento target" }],
            }],
        };
    }

    if (chartType === "pie") {
        return {
            backgroundColor: 'transparent',
            title: { text: chartSpec.titolo, left: "center", textStyle: { color: pal().text } },
            tooltip: { trigger: "item", valueFormatter: formatCurrency },
            legend: { bottom: 0, textStyle: { color: pal().sub } },
            series: [{
                type: "pie",
                radius: ["35%", "68%"],
                data: labels.map((name, index) => ({ name, value: values[index] })),
                emphasis: { itemStyle: { shadowBlur: 12, shadowColor: "rgba(0,0,0,.2)" } },
            }],
        };
    }

    const line = chartType === "line";
    return {
        backgroundColor: 'transparent',
        title: { text: chartSpec.titolo, left: "center", textStyle: { color: pal().text } },
        tooltip: { trigger: "axis", valueFormatter: formatCurrency },
        grid: { left: 8, right: 20, top: 18, bottom: 6, containLabel: true },
        xAxis: {
            type: "category",
            data: labels,
            axisLabel: { color: pal().sub, rotate: 38, fontSize: 11, formatter: channelTick, hideOverlap: true },
        },
        yAxis: { type: "value", splitNumber: 4, axisLabel: { color: pal().sub, fontSize: 11, formatter: value => formatCurrency(value) } },
        series: [{
            name: "Fatturato netto",
            type: line ? "line" : "bar",
            data: values,
            smooth: line,
            showSymbol: line,
            itemStyle: { color: "#3b82f6", borderRadius: line ? 0 : [5, 5, 0, 0] },
            areaStyle: line ? { opacity: 0.12 } : undefined,
        }],
    };
}

function plotlyFigure(response, chartType, chartSpec) {
    const { labels, values } = chartValues(chartSpec);
    const layout = {
        autosize: true,
        title: { text: chartSpec.titolo, x: 0.02, xanchor: "left", font: { color: pal().text } },
        margin: { l: 65, r: 18, t: 18, b: 65 },
        paper_bgcolor: "rgba(0,0,0,0)",
        plot_bgcolor: "rgba(0,0,0,0)",
        font: { color: pal().sub, family: "Inter, system-ui, sans-serif" },
        showlegend: chartType === "pie",
    };
    let traces;

    if (chartType === "gauge") {
        traces = [{
            type: "indicator",
            mode: "gauge+number",
            value: gaugeValue(response.totale),
            number: { suffix: "%" },
            title: { text: `Raggiungimento target<br>${formatCurrency(response.totale)} / ${formatCurrency(Number(targetInput.value))}` },
            gauge: {
                axis: { range: [0, 100], ticksuffix: "%" },
                bar: { color: "#3157d5" },
                steps: [
                    { range: [0, 60], color: pal().steps[0] },
                    { range: [60, 85], color: pal().steps[1] },
                    { range: [85, 100], color: pal().steps[2] },
                ],
            },
        }];
        layout.margin = { l: 30, r: 30, t: 35, b: 25 };
    } else if (chartType === "pie") {
        traces = [{
            type: "pie",
            labels,
            values,
            hole: 0.35,
            textinfo: "label+percent",
            hovertemplate: "%{label}<br>%{value:,.2f} €<extra></extra>",
        }];
        layout.margin = { l: 20, r: 20, t: 20, b: 20 };
    } else {
        traces = [{
            type: chartType === "line" ? "scatter" : "bar",
            mode: chartType === "line" ? "lines+markers" : undefined,
            x: labels,
            y: values,
            marker: { color: "#4263d8" },
            line: { color: "#4263d8", width: 3 },
            hovertemplate: "%{x}<br>%{y:,.2f} €<extra></extra>",
        }];
        layout.xaxis = {
            automargin: true, tickangle: -38, tickmode: "array",
            tickvals: labels, ticktext: labels.map(channelTick), tickfont: { size: 11 }
        };
        layout.yaxis = { automargin: true, nticks: 5, tickfont: { size: 11 }, tickformat: ",.0f", separatethousands: true };
    }

    return { traces, layout };
}

async function renderCharts() {
    if (!lastResponse) return;
    const type = chartTypeSelect.value;
    const echartsSpec = dashboardDefinition?.grafici.find((chart) => chart.renderer === "echarts");
    const plotlySpec = dashboardDefinition?.grafici.find((chart) => chart.renderer === "plotly");
    if (!echartsSpec || !plotlySpec) {
        throw new Error("La specifica deve definire sia ECharts sia Plotly.");
    }
    const echartsData = echartsOption(lastResponse, type, echartsSpec);
    const plotlyData = plotlyFigure(lastResponse, type, plotlySpec);
    // Il titolo occupa spazio nel DOM, senza sovrapporsi agli assi.
    for (const [node, spec] of [[echartsElement, echartsSpec], [plotlyElement, plotlySpec]]) {
        const subtitle = node.closest(".grid-stack-item").querySelector("h2 + p");
        subtitle.textContent = spec.titolo.replace(/\s*[—–-]\s*(ECharts|Plotly(?:\.js)?)$/i, "");
        Object.assign(node.style, { minHeight: "0", flex: "1 1 0", minWidth: "0" });
    }
    delete echartsData.title;
    delete plotlyData.layout.title;
    echartsChart.setOption(echartsData, { notMerge: true });
    await window.Plotly.react(
        plotlyElement,
        plotlyData.traces,
        plotlyData.layout,
        { responsive: true, displaylogo: false },
    );
}

function showLayout(layout) {
    specPreview.textContent = JSON.stringify({
        ...dashboardDefinition,
        layout,
    }, null, 2);
}

function applyDashboardLayout(layout) {
    const gridElement = document.querySelector("#dashboard-grid");
    dashboardGrid = window.GridStack.init({
        column: layout.colonne,
        columnOpts: {
            breakpoints: [
                { w: 700, c: 1 },
                { w: 1000, c: 6 },
            ],
        },
        cellHeight: 72,
        margin: 12,
        float: true,
        animate: true,
        handle: ".widget-handle",
        cancel: ":not(.widget-handle)",
        disableDrag: false,
    }, gridElement);
    for (const widget of layout.widget) {
        const element = document.getElementById(`widget-${widget.id}`);
        if (!element) {
            throw new Error(`Widget non presente nel DOM: ${widget.id}`);
        }
        dashboardGrid.update(element, {
            x: widget.x,
            y: widget.y,
            w: widget.w,
            h: widget.h,
        });
    }
    // FIX: l'evento "change" riporta solo i nodi modificati; uso save() per avere tutti i widget
    // e prendo `tipo` dalla specifica (prima simple-table veniva salvato come "chart").
    const tipoById = Object.fromEntries(layout.widget.map((w) => [w.id, w.tipo]));
    dashboardGrid.on("change", () => {
        layout.widget = dashboardGrid.save(false).map((n) => ({
            id: n.id, tipo: tipoById[n.id] ?? "chart", x: n.x, y: n.y, w: n.w, h: n.h,
        }));
        showLayout(layout);
    });
}

async function loadDashboardDefinition() {
    if (!dashboardDefinitionPromise) {
        dashboardDefinitionPromise = (async () => {
            const response = await fetch("../dashboard/v2/dashboard-spec.json");
            if (!response.ok) {
                throw new Error(`Specifica dashboard non disponibile (HTTP ${response.status}).`);
            }
            dashboardDefinition = await response.json();
            if (!Array.isArray(dashboardDefinition.grafici) || !dashboardDefinition.layout) {
                throw new Error("La specifica dashboard non ha la forma prevista.");
            }
            chartTypeSelect.value = dashboardDefinition.grafici[0].tipo;
            applyDashboardLayout(dashboardDefinition.layout);
            showLayout(dashboardDefinition.layout);
            return dashboardDefinition;
        })();
    }
    return dashboardDefinitionPromise;
}

const globalKeys = ["provincia", "linea", "agente"];
const control = key => document.getElementById("f-" + key);
const localChannel = control("locale");
const resetFilters = document.getElementById("reset-filtri");
let connectedUrl;
let revision = 0;
let pendingRequest;
let tableError = "";

function options(select, values) {
    const previous = select.value;
    select.replaceChildren(new Option("Tutti", ""));
    for (const {nome, id} of values) select.add(new Option(nome, String(id)));
    if ([...select.options].some(o => o.value === previous)) select.value = previous;
}

async function loadFilters(baseUrl) {
    const response = await fetch(baseUrl + "/db/filtri");
    if (!response.ok) throw new Error("Filtri non disponibili. Riavvia il backend.");
    const data = await response.json();
    for (const key of globalKeys) {
        options(control(key), data[key]);
        control(key).disabled = false;
    }
    connectedUrl = baseUrl;
    resetFilters.disabled = false;
}

function updatePivotStatus() {
    if (!lastPivot) return;
    const total = lastPivot.rows.length;
    const visible = localChannel.value
        ? lastPivot.rows.filter(row => row.canale === localChannel.value).length
        : total;
    const text = visible === 1 ? "1 riga visibile" : visible + " righe visibili";
    setStatus(pivotStatus, text + " su " + total + tableError, tableError ? "error" : "ok");
}
pivotTable.on("dataFiltered", updatePivotStatus);

function applyLocal() {
    if (localChannel.value) {
        pivotTable.setFilter("canale", "=", localChannel.value);
    } else {
        pivotTable.clearFilter();
    }

    updatePivotStatus();
}

localChannel.addEventListener("change", applyLocal);

async function renderFilteredTables(result, token) {
    options(localChannel, result.rows.map(r => ({nome:r.canale, id:r.canale})));
    localChannel.disabled = !result.rows.length;
    await pivotTable.setColumns(result.columns);
    if (token !== revision) return;
    await pivotTable.setData(result.rows);
    if (token !== revision) return;
    lastPivot = result;
    tableError = "";
    applyLocal();
    updatePivotStatus();
    const simpleHeaders = flattenCols(result.columns).map((col) => ({
        accessor: col.field,
        label: col.title,
        width: col.field === "canale" ? 235 : 145,
        type: typeof result.rows[0]?.[col.field] === "number" ? "number" : "string",
        sortable: true,
        filterable: true,
        editable: col.field !== "canale",
    }));

    if (simpleTableInstance?.destroy) simpleTableInstance.destroy();
    simpleTableInstance = undefined;

    await new Promise(resolve => requestAnimationFrame(resolve));
    if (token === revision) {
        try {
            simpleTableElement.innerHTML = "";
            const height = Math.max(1, simpleTableElement.clientHeight - 2);
            // FIX: simple-table-core 4.x usa `columns` (non `defaultHeaders`) e ha i temi integrati.
            simpleTableInstance = new window.SimpleTableVanilla(simpleTableElement, {
                columns: simpleHeaders,
                rows: result.rows.map(row => ({...row})),
                height: `${height}px`,
                theme: pal().st,
                enablePagination: true,
                onFilterChange: () => requestAnimationFrame(updateSimpleExportButton),
                rowsPerPage: 10,
                columnResizing: true,
                columnReordering: true,
                enableColumnEditor: true,
                quickFilter: { text: "", mode: "smart" },
                initialSortColumn: "canale",
                initialSortDirection: "asc",
                onCellEdit: ({ accessor, newValue, row }) => {
                    console.info("SimpleTable edit (solo locale):", { accessor, newValue, row });
                },
            });
            requestAnimationFrame(updateSimpleExportButton);
            simpleTableInstance.mount(); // Quick Start (vanilla): dopo il costruttore serve sempre mount()
        } catch (error) {
            console.error("SimpleTable initialization failed:", error);
            simpleTableInstance = undefined;
            tableError = " · Simple Table non disponibile: " + error.message;
            updatePivotStatus();
        }
    }
}

// Un solo livello di scorrimento anche dopo il ridimensionamento della card.
const tableResize = new ResizeObserver(() => {
    const height = simpleTableElement.clientHeight;
    if (height > 2 && simpleTableInstance) {
        simpleTableInstance.updateConfig?.({height: (height - 2) + "px"});
    }
});
tableResize.observe(simpleTableElement);

async function clearDashboard(message) {
    lastResponse = lastPivot = undefined;
    for (const id of ["total-value", "category-count", "api-time"]) {
        document.getElementById(id).textContent = "—";
    }
    echartsChart.clear();
    window.Plotly.purge(plotlyElement);
    simpleTableInstance?.destroy?.();
    simpleTableInstance = undefined;
    simpleTableElement.textContent = message;
    options(localChannel, []);
    localChannel.disabled = true;
    pivotTable.clearFilter();
    setStatus(pivotStatus, message);
    await pivotTable.setData([]);
}

async function refreshFiltered() {
    if (!connectedUrl) return;
    const token = ++revision;
    pendingRequest?.abort();
    pendingRequest = new AbortController();
    localChannel.disabled = true;
    const started = performance.now();
    const year = Number(yearSelect.value);
    const spec = structuredClone(dashboardDefinition);
    spec.pivot.filtri[0].valore = [year, year];
    const url = new URL(connectedUrl + "/db/pivot");
    for (const key of globalKeys) {
        if (control(key).value) url.searchParams.set(key, control(key).value);
    }
    setStatus(dataStatus, "Aggiornamento dati…");
    try {
        const response = await fetch(url, {
            method: "POST", headers: {"Content-Type":"application/json"},
            signal: pendingRequest.signal,
            body: JSON.stringify(spec)
        });
        if (token !== revision) return;
        if (!response.ok) throw new Error("Errore pivot HTTP " + response.status);
        const result = await response.json();
        if (token !== revision) return;
        if (!result.rows.length) {
            const message = "Nessun risultato per i filtri selezionati.";
            setStatus(dataStatus, message);
            await clearDashboard(message);
            return;
        }
        const elapsed = Math.round(performance.now() - started);
        const canali = result.rows.map(r => ({
            canale: r.canale, fatturato_netto: Number(r[year])
        })).sort((a,b) => b.fatturato_netto - a.fatturato_netto);
        const totale = canali.reduce((n,r) => n + Math.round(r.fatturato_netto * 100), 0) / 100;
        lastResponse = {anno: year, canali, totale};
        document.querySelector("#total-value").textContent = formatCurrency(totale);
        document.querySelector("#category-count").textContent = String(canali.length);
        document.querySelector("#api-time").textContent = elapsed + " ms";
        if (!targetInput.value) targetInput.value = Math.max(1, Math.ceil(totale * 1.1));
        targetControl.hidden = chartTypeSelect.value !== "gauge";
        // Il totale coincide con il valore annuale solo nella vista monoanno.
        const years = result.columns.filter(c => /^\d{4}$/.test(c.field));
        if (years.length === 1) {
            result.columns = result.columns.filter(c => c.field !== "totale");
            result.rows = result.rows.map(({totale, ...row}) => row);
        }
        await renderFilteredTables(result, token);
        if (token !== revision) return;
        await renderCharts();
        if (token === revision) setStatus(dataStatus, year + " · " + canali.length + " canali", "ok");
    } catch (error) {
        if (token !== revision) return;
        setStatus(dataStatus, error.message, "error");
        await clearDashboard("Dati non disponibili.");
    }
}

for (const input of [yearSelect, ...globalKeys.map(control)]) {
    input.addEventListener("change", refreshFiltered);
}
resetFilters.addEventListener("click", () => {
    yearSelect.value = "2025";
    for (const key of globalKeys) control(key).value = "";
    localChannel.value = "";
    void refreshFiltered();
});

async function connectBackend() {
    const button = form.querySelector("button[type='submit']");
    button.disabled = true;
    ++revision;
    pendingRequest?.abort();
    connectedUrl = undefined;
    for (const key of globalKeys) control(key).disabled = true;
    resetFilters.disabled = localChannel.disabled = true;
    try {
        await loadDashboardDefinition();
        const baseUrl = backendBaseUrl();
        localStorage.setItem(STORAGE_KEY, baseUrl);
        setStatus(connectionStatus, "Verifica backend…");
        const response = await fetch(`${baseUrl}/salute`);
        if (!response.ok) {
            throw new Error(`Backend non raggiungibile (HTTP ${response.status}).`);
        }
        const health = await response.json();
        if (!health.database) {
            throw new Error("Backend raggiunto, ma il database DuckDB non è disponibile.");
        }
        setStatus(connectionStatus, "Backend connesso", "ok");
        await loadFilters(baseUrl);
        await refreshFiltered();
    } catch (error) {
        setStatus(connectionStatus, `Errore: ${error.message}`, "error");
        setStatus(dataStatus, "Impossibile caricare i dati. Controlla URL, database e CORS.", "error");
        await clearDashboard("Connessione non disponibile.");
        console.error("Connessione backend non riuscita:", error);
    } finally {
        button.disabled = false;
    }
}

// Esportazione Excel della tabella pivot

const exportPivotButton =
    document.querySelector("#export-pivot-excel");

function updatePivotExportButton() {
    exportPivotButton.disabled =
        pivotTable.getRows("active").length === 0;
}

pivotTable.on("dataProcessed", updatePivotExportButton);

pivotTable.on("dataFiltered", (filters, rows) => {
    exportPivotButton.disabled = rows.length === 0;
});

exportPivotButton.addEventListener("click", () => {
    try {
        exportTabulatorExcel(pivotTable);
    } catch (error) {
        console.error("Errore esportazione Excel:", error);

        setStatus(
            simpleExportStatus,
            "Impossibile esportare la tabella in Excel.",
            "error"
        );
    }
});

// Esportazione Excel di Simple Table - Issue #120

const exportSimpleButton =
    document.querySelector("#export-simple-excel");

const simpleExportStatus =
    document.querySelector("#simple-export-status");

function updateSimpleExportButton() {
    const api = simpleTableInstance?.getAPI?.();
    const hasData = (api?.getAllRows().length ?? 0) > 0;

    exportSimpleButton.disabled = !hasData;

    simpleExportStatus.textContent = hasData
        ? ""
        : "Nessun dato disponibile per l'esportazione.";
}

exportSimpleButton.addEventListener("click", () => {
    try {
        updateSimpleExportButton();

        if (exportSimpleButton.disabled) {
            return;
        }

        exportSimpleTableExcel(simpleTableInstance);

    } catch (error) {
        console.error("Errore esportazione Excel:", error);

        setStatus(
            simpleExportStatus,
            error.message,
            "error"
        );
    }
});
// Blocca i download durante il caricamento e in caso di risposta vuota.
function refreshExcelButtons() {
    const loading = dataStatus.dataset.state !== "ok" || pivotStatus.dataset.state !== "ok";
    if (loading) {
        exportPivotButton.disabled = exportSimpleButton.disabled = true;
        return;
    }
    updatePivotExportButton();
    updateSimpleExportButton();
}

const excelObserver = new MutationObserver(refreshExcelButtons);
for (const element of [dataStatus, pivotStatus]) {
    excelObserver.observe(element, { attributes: true, attributeFilter: ["data-state"] });
}

if (new URLSearchParams(location.search).get("testExcel") === "true") {
    import("./excel-test-data.js").then(async ({excelTestData}) => {
        const {columns, rows} = excelTestData;
        await pivotTable.setColumns(columns);
        await pivotTable.setData(rows);
        simpleTableInstance = new window.SimpleTableVanilla(simpleTableElement, {
            columns: columns.map(({title,field}) => ({
                label: title, accessor: field, width: 140, sortable: true, filterable: true,
                type: typeof rows[0][field] === "number" ? "number" : "string"
            })),
            rows, height: "100%", theme: pal().st, enablePagination: true, rowsPerPage: 10,
            columnReordering: true, enableColumnEditor: true,
            onFilterChange: () => requestAnimationFrame(updateSimpleExportButton)
        });
        simpleTableInstance.mount();
        setStatus(pivotStatus, "Test Excel · 25 righe simulate", "ok");
        setStatus(dataStatus, "Dati simulati per il test Excel", "ok");
        requestAnimationFrame(refreshExcelButtons);
    }).catch(error => setStatus(pivotStatus, error.message, "error"));
}

form.addEventListener("submit", (event) => {
    event.preventDefault();
    void connectBackend();
});

chartTypeSelect.addEventListener("change", () => {
    targetControl.hidden = chartTypeSelect.value !== "gauge";
    if (lastResponse) {
        void renderCharts().catch((error) => {
            setStatus(dataStatus, `Errore rendering chart: ${error.message}`, "error");
        });
    }
});

targetInput.addEventListener("change", () => {
    if (lastResponse && chartTypeSelect.value === "gauge") {
        void renderCharts().catch((error) => {
            setStatus(dataStatus, `Errore rendering gauge: ${error.message}`, "error");
        });
    }
});

void loadDashboardDefinition().catch((error) => {
    setStatus(pivotStatus, `Specifica dashboard non disponibile: ${error.message}`, "error");
    console.error("Caricamento specifica dashboard non riuscito:", error);
});

document.querySelector("#theme-toggle").addEventListener("click", () => {
    applyTheme(themeMode === "dark" ? "light" : "dark");
});
applyTheme(themeMode);

// Accesso per tests.js
window.__dash = {
    get echarts() { return echartsChart; },
    get grid() { return dashboardGrid; },
    get simpleTable() { return simpleTableInstance; },
    get lastResponse() { return lastResponse; },
    get lastPivot() { return lastPivot; },
    get layout() { return dashboardDefinition?.layout; },
    get themeMode() { return themeMode; },
    pivotTable, plotlyElement, yearSelect, chartTypeSelect, flattenCols, applyTheme, backendBaseUrl,
};

import { installPdfExport } from "./pdf/dashboard.mjs";
installPdfExport(window.__dash);
