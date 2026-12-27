const assert=require('node:assert/strict');
const {snapshot,generate,channels}=require('./export-pdf.js');
const lib=require('pdf-lib');
const fs=require('node:fs');
const rows=Array.from({length:240},(_,i)=>({
 id:'V'+String(i+1).padStart(3,'0'),year:2026-i%2,
 channel:channels[i%3],cents:1250+(i*713)%93000
}));
(async()=>{
 for(const [year,channel,n] of [[2026,'',120],[2025,'Online',40],[2024,'',0]]){
  const data=snapshot(rows,year,channel);
  assert.equal(data.rows.length,n);
  assert(data.rows.every(r=>r.year===year&&(!channel||r.channel===channel)));
  assert.equal(data.total,data.groups.reduce((s,g)=>s+g[1],0));
  for(const scope of ['dashboard','kpi','chart','table']){
   const bytes=await generate(lib,data,scope);
   const doc=await lib.PDFDocument.load(bytes);
   const multiple=n>30&&['dashboard','table'].includes(scope);
   assert(multiple?doc.getPageCount()>1:doc.getPageCount()===1);
   if(process.argv[2])fs.writeFileSync(process.argv[2]+'/'+scope+'-'+year+'.pdf',bytes);
  }
 }
 console.log('12 PDF verificati');
})();
