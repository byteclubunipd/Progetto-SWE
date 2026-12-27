import assert from "node:assert/strict";
import { printReport, readTable } from "./dashboard.mjs";

const rows = Array.from({length:8}, (_, i) => ({canale: "C" + i, totale: i * 12.5}));
const simpleTable = {getAPI: () => ({
    getHeaders: () => [{accessor:"canale"}, {accessor:"totale"}, {accessor:"hidden",hide:true}],
    getAllRows: () => rows.map(row => ({row}))
})};
const pivotTable = {
    getColumns: () => ["canale","totale"].map(field => ({
        isVisible: () => true, getField: () => field, getDefinition: () => ({title:field})
    })),
    getRows: range => {
        assert.equal(range,"active");
        return rows.map(row => ({getCell: key => ({getValue: () => row[key]})}));
    }
};
for (const size of [8,1,0]) {
    rows.length = size;
    const expected = {head:["canale","totale"], body:rows.map(r => [r.canale,r.totale])};
    assert.deepEqual(readTable({simpleTable},true),expected);
    assert.deepEqual(readTable({pivotTable},false),expected);
}

// Controlla i salti pagina del modulo integrato senza dipendere dal browser.
const pages = [[]];
let current = 0;
const doc = {
    addPage() { current = pages.push([]) - 1; },
    getNumberOfPages() { return pages.length; },
    setPage(n) { current = n - 1; },
    setFillColor() { return this; }, rect() {},
    setFont() { return this; }, setFontSize() { return this; },
    setTextColor() { return this; }, getTextWidth(s) { return s.length * 2; },
    text(s, x, y) { assert(y > 0 && y < 297); pages[current].push(s); }
};
const body = Array.from({length:120}, (_,i) => ["Riga " + i, i * 2]);
printReport(doc, [{title:"Pivot", table:{head:["Canale","2025"], body}}], 2025, "23/12/2026");
assert(pages.length > 1);
assert(pages.every(page => page.includes("Canale")));
assert.deepEqual(pages.flat().filter(s => s.startsWith("Riga ")), body.map(r => r[0]));
