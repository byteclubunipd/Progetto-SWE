import assert from "node:assert/strict";
import { readTable } from "./dashboard.mjs";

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
