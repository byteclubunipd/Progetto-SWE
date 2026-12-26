// Esportazione del PoC con jsPDF già caricato da index.html.
export function readTable(dash, simple) {
    if (simple) {
        const api = dash.simpleTable.getAPI();
        const cols = api.getHeaders().filter(c => c.accessor && !c.hide);
        return {
            head: cols.map(c => c.label ?? c.accessor),
            body: api.getAllRows().map(item => cols.map(c => (item.row ?? item)[c.accessor]))
        };
    }
    const table = dash.pivotTable;
    const cols = table.getColumns().filter(c => c.isVisible() && c.getField());
    return {
        head: cols.map(c => c.getDefinition().title),
        body: table.getRows("active").map(row => cols.map(c => row.getCell(c.getField()).getValue()))
    };
}

const euro = new Intl.NumberFormat("it-IT", {style:"currency",currency:"EUR"});
const money = n => euro.format(n).replace(/[\u00a0\u202f]/g," ");
const ink = "#132e48", muted = "#475e75", teal = "#00786e", blue = "#275bc9";
const snow = "#f1f5fa", white = "#ffffff";

// Coordinate in mm. Il layout di stampa è indipendente dal tema della pagina.
export function printReport(doc, items, year, date) {
    const fill = (x,y,w,h,c) => doc.setFillColor(c).rect(x,y,w,h,"F");
    function label(value,x,y,size,color=ink,bold=false,right=false,width=180) {
        const s=String(value ?? "—");
        doc.setFont("helvetica",bold?"bold":"normal").setFontSize(size);
        const measured=doc.getTextWidth(s);
        if(measured>width) doc.setFontSize(size*width/measured);
        doc.setTextColor(color).text(s,x,y,{align:right?"right":"left"});
    }
    let y=0;
    function page(title) {
        if(y) doc.addPage();
        [3,5,7].forEach((h,i)=>fill(13+i*2.7,18-h,1.9,h,i===2?teal:blue));
        label("SmartDashboard",24,17.5,12,ink,true);
        label("Esportato il "+date,197,17,9,muted,false,true);
        fill(13,23,184,.35,"#cfdae5");
        label(title,13,36,21,ink,true,false,143);
        if (items.some(i => !i.table)) {
            label("KPI e grafici: " + year,197,35.5,10,teal,true,true,42);
        }
        y=44;
    }
    const kpis=items.filter(i=>i.value!==undefined);
    const tables=items.filter(i=>i.table);
    const charts=items.filter(i=>i.image||i.bars);
    if(kpis.length || tables.length) page("Fatturato netto");
    if(kpis.length) {
        const widths=kpis.length===1?[184]:[76,50,50];
        let x=13;
        kpis.forEach(({title,value},i)=>{
            const w=widths[i];
            fill(x,y,w,25,i?snow:ink);
            fill(x,y,1.3,25,i?blue:"#22c5ae");
            label(title,x+5,y+8,9,i?muted:"#cbddeb",false,false,w-9);
            label(value,x+5,y+19,17,i?ink:white,true,false,w-9);
            x+=w+4;
        });
        y+=36;
    }
    for(const {title,table} of tables) {
        const {head,body}=table;
        const numeric=head.map(h => /^(\d{4}|totale|fatturato netto)$/i.test(h));
        const weights=numeric.map(n=>n?1:1.85);
        const total=weights.reduce((a,b)=>a+b,0);
        function row(values,heading,odd) {
            fill(13,y,184,9,heading?ink:odd?snow:white);
            let x=13;
            head.forEach((h,i)=>{
                const w=184*weights[i]/total;
                const v=values[i];
                const s=!heading && numeric[i] && v!=null && v!=="" && Number.isFinite(Number(v))
                    ? money(Number(v)) : v;
                label(s,numeric[i]?x+w-2.4:x+2.4,y+5.7,heading?9:8.6,
                    heading?white:ink,heading||/^totale$/i.test(h),numeric[i],w-4.8);
                x+=w;
            });
            y+=9;
        }
        function heading(){
            label(title,13,y,13,ink,true,false,145);
            label(body.length+(body.length===1?" riga":" righe"),197,y,9,muted,false,true);
            y+=4;
            row(head,true,false);
        }
        if(y+22>279 || (y+13+9*body.length>279 && body.length<=24)) page("Tabelle per canale");
        heading();
        if(!body.length){label("Nessun risultato",15,y+6,10); y+=9;}
        body.forEach((r,i)=>{
            if(y+9>279){page("Tabelle per canale");heading();}
            row(r,false,i%2===0);
        });
        fill(13,y,184,.3,"#cfdae5");
        y+=12;
    }
    if(charts.length) page("Fatturato per canale");
    for(const chart of charts) {
        const accent=chart.title.includes("Plotly")?teal:blue;
        const bars=chart.bars;
        const step=bars ? Math.min(12,Math.max(9,96/bars.length)) : 0;
        function chartHeading() {
            fill(13,y,1.4,6,accent);
            label(chart.title,17,y+4.7,13,ink,true);
            if(bars) label("Fatturato netto (€)",197,y+4.7,9,muted,false,true);
            y+=11;
        }
        if(y+(bars?bars.length*step+11:111)>279 && y>44) page("Fatturato per canale");
        chartHeading();
        if(bars) {
            const max=Math.max(1,...bars.map(b=>Math.abs(b.amount)));
            for(const {name,amount} of bars) {
                if(y+step>279){page("Fatturato per canale");chartHeading();}
                const mid=y+step/2;
                label(name,13,mid+1,8.5,ink,false,false,61);
                fill(77,mid-2,78,4,snow);
                if(amount) fill(77,mid-2,78*Math.abs(amount)/max,4,amount<0?"#ad3746":accent);
                label(money(amount),197,mid+1,9,ink,true,true,40);
                y+=step;
            }
        } else {
            const h=Math.min(100,184*chart.height/chart.width);
            const w=h*chart.width/chart.height;
            fill(13,y,184,h,chart.background);
            doc.addImage(chart.image,"PNG",105-w/2,y,w,h);
            y+=h;
        }
        y+=10;
    }
    const n=doc.getNumberOfPages();
    for(let i=1;i<=n;i++){
        doc.setPage(i);
        fill(13,282,184,.3,"#cfdae5");
        label("ByteClub   /   SmartDashboard",13,289,8.5,muted);
        label("Pagina "+i+" di "+n,197,289,8.5,muted,false,true);
    }
}

export function installPdfExport(dash) {
    const byId = id => document.getElementById(id);
    const cards = [...document.querySelectorAll('section[aria-label="Riepilogo dati"] article, #dashboard-grid .grid-stack-item')];
    const status = document.createElement("p");
    status.setAttribute("role", "status");
    byId("connection-form").after(status);
    const buttons = [];

    function capture(card) {
        const strong = card.querySelector("strong");
        if (strong && card.matches("article")) {
            return { title: card.querySelector("span").textContent, value: strong.textContent };
        }
        const title = card.querySelector("h2").textContent;
        const id = card.getAttribute("gs-id");
        if (id === "pivot-table" || id === "simple-table") {
            const table = readTable(dash, id === "simple-table");
            if (!table.head.length) throw new Error("Nessuna colonna visibile.");
            return { title, table };
        }
        // Barre vettoriali dalle serie effettive, senza modificare i grafici a video.
        const echarts = id === "echarts-chart";
        const option = echarts ? dash.echarts.getOption() : null;
        const series = echarts ? option.series[0] : dash.plotlyElement.data[0];
        if (series.type === "bar" && series.visible !== "legendonly" && series.visible !== false) {
            const names = echarts ? option.xAxis[0].data : series.x;
            const values = echarts ? series.data : series.y;
            const bars = Array.from(names, (name,i) => ({
                name: name?.value ?? name,
                amount: Number(values[i]?.value ?? values[i])
            }));
            if (bars.length && bars.every(b=>Number.isFinite(b.amount))) return {title,bars};
        }
        const node = byId(id);
        const width = node.clientWidth, height = node.clientHeight;
        if (!width || !height) throw new Error("Grafico non visibile.");
        const image = id === "echarts-chart"
            ? dash.echarts.getDataURL({ type: "png", pixelRatio: 2, excludeComponents: ["toolbox"] })
            : window.Plotly.toImage(dash.plotlyElement, { format: "png", width, height, scale: 2 });
        return { title, image, width, height, background: dash.themeMode === "dark" ? "#1e293b" : "#ffffff" };
    }

    async function download(selected) {
        if (!dash.lastResponse || byId("connection-status").dataset.state !== "ok" ||
            byId("connection-form").querySelector("button[type=submit]").disabled ||
            String(dash.lastResponse.anno) !== dash.yearSelect.value ||
            byId("data-status").dataset.state !== "ok") {
            throw new Error("Connetti e carica i dati prima di esportare.");
        }
        if (selected.some(c => c.id.includes("table")) && byId("pivot-status").dataset.state !== "ok") {
            throw new Error("Attendi il caricamento delle tabelle.");
        }
        const year = dash.lastResponse.anno;
        const doc = new window.jspdf.jsPDF({ unit: "mm", format: "a4", compress: true });
        const items = selected.map(capture);
        await Promise.all(items.map(async item => { if (item.image) item.image = await item.image; }));
        printReport(doc,items,year,new Date().toLocaleDateString("it-IT"));
        doc.save((items.length === 1 ? items[0].title : "Dashboard") + "-" + year + ".pdf");
    }

    function button(label, card) {
        const b = document.createElement("button");
        b.type = "button";
        b.textContent = label;
        b.className = "px-2 py-1 rounded-lg bg-blue-600 text-white text-sm";
        b.setAttribute("aria-label", card ? "Esporta PDF " + card.querySelector(card.matches("article") ? "span" : "h2").textContent : label);
        b.onmousedown = event => event.stopPropagation();
        b.onclick = async () => {
            buttons.forEach(btn => btn.disabled = true);
            status.textContent = "Preparazione PDF…";
            try {
                const ordered = [...cards].sort((a,b) => {
                    const x = a.getBoundingClientRect(), z = b.getBoundingClientRect();
                    return x.top - z.top || x.left - z.left;
                });
                await download(card ? [card] : ordered);
                status.textContent = "PDF generato.";
            } catch (error) {
                status.textContent = "Esportazione non riuscita: " + error.message;
                console.error(error);
            } finally {
                buttons.forEach(btn => btn.disabled = false);
            }
        };
        buttons.push(b);
        return b;
    }
    byId("theme-toggle").before(button("Esporta dashboard PDF"));
    for (const card of cards) {
        const label = card.querySelector(card.matches("article") ? "span" : "h2");
        const b = button("PDF", card);
        if (card.matches("article")) {
            b.style.marginLeft = "8px";
            label.after(b);
        } else {
            // Mantieni il pulsante Sposta nella posizione originale per GridStack.
            const info = label.parentElement;
            const handle = card.querySelector(".widget-handle");
            Object.assign(info.style, { flex: "1 1 auto", minWidth: "0" });
            Object.assign(info.parentElement.style, {
                justifyContent: "flex-start", alignItems: "flex-start", gap: "8px"
            });
            Object.assign(b.style, { flex: "none", height: "34px", padding: "0 12px" });
            if (handle) handle.before(b);
            else info.after(b);
        }
    }
}
