import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

// Il frontend usa moduli ES senza package.json.
const source = await readFile(new URL("./export-excel.js", import.meta.url));
const excel = await import("data:text/javascript;base64," + source.toString("base64"));
let cells, downloads = 0;
globalThis.window = {XLSX: {
    utils: {
        aoa_to_sheet(data) { cells = data; return {}; },
        book_new() { return {}; },
        book_append_sheet() {}
    },
    writeFile() { downloads++; }
}};

const columns = ["nome", "importo", "data", "privata"];
const rows = [
    {nome:"Città & Servizi", importo:-150.5, data:"2024-02-29"},
    {nome:"Zero", importo:0, data:"2025-02-29"},
    {nome:"Vuoto", importo:null}
];
const pivot = {
    getColumns: () => columns.map(field => ({
        getField: () => field, getDefinition: () => ({title:field}),
        isVisible: () => field !== "privata"
    })),
    getRows(scope) {
        assert.equal(scope, "active");
        return rows.map(r => ({getCell: key => ({getValue: () => r[key]})}));
    }
};
const simple = {getAPI: () => ({
    getHeaders: () => columns.map(accessor => ({accessor, hide:accessor === "privata"})),
    getAllRows: () => rows.map(row => ({row}))
})};
for (const run of [() => excel.exportTabulatorExcel(pivot), () => excel.exportSimpleTableExcel(simple)]) {
    run();
    assert.deepEqual(cells[0], columns.slice(0,3));
    assert.deepEqual(cells[1], ["Città & Servizi",-150.5,new Date(2024,1,29)]);
    assert.deepEqual(cells[2], ["Zero",0,"2025-02-29"]);
    assert.deepEqual(cells[3], ["Vuoto",null,null]);
}
rows.length = 0;
assert.throws(() => excel.exportTabulatorExcel(pivot), /Nessun dato/);
assert.throws(() => excel.exportSimpleTableExcel(simple), /Nessun dato/);
assert.equal(downloads, 2);
