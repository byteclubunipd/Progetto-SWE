// Stesso modello per anteprima e download. Importi in centesimi.
const reportPDF = (() => {
  const channels = ['Online', 'Negozio', 'Diretto'];
  const euro = cents => (cents/100).toLocaleString('it-IT', {
    minimumFractionDigits: 2, maximumFractionDigits: 2
  }) + ' €';
  const sum = rows => rows.reduce((n,r) => n+r.cents,0);

  function snapshot(rows, year, channel) {
    const selected = rows.filter(r => r.year === year && (!channel || r.channel === channel));
    return {
      label: year + '  /  ' + (channel || 'Tutti i canali'),
      rows: selected.map(r => ({...r})),
      total: sum(selected),
      groups: [...new Set(selected.map(r=>r.channel))].map(name =>
        [name, sum(selected.filter(r=>r.channel===name))])
    };
  }

  async function generate(lib, data, scope='dashboard') {
    const doc = await lib.PDFDocument.create();
    const normal = await doc.embedFont(lib.StandardFonts.Helvetica);
    const bold = await doc.embedFont(lib.StandardFonts.HelveticaBold);
    const ink='#15304A', teal='#006B61', pale='#E8F5F1';
    const color = hex => lib.rgb(...hex.slice(1).match(/../g).map(v=>parseInt(v,16)/255));
    let page;
    function rect(x,y,width,height,fill) {
      page.drawRectangle({x,y,width,height,color:color(fill)});
    }
    function text(value,x,y,size=11,font=normal,fill=ink,right=false) {
      const s=String(value);
      page.drawText(s,{x:right?x-font.widthOfTextAtSize(s,size):x,y,size,font,color:color(fill)});
    }
    function start(title) {
      page=doc.addPage([595,842]);
      text('BYTECLUB   /   SMARTDASHBOARD',36,795,10,bold,teal);
      text(data.label,559,795,11,normal,ink,true);
      text(title,36,750,24,bold);
      rect(36,730,523,2,teal);
    }
    const titles={dashboard:'Analisi delle vendite',kpi:'Riepilogo',chart:'Analisi per canale',table:'Dettaglio'};
    start(titles[scope]);
    let y=704;
    if(scope==='dashboard'||scope==='kpi'){
      rect(36,y-83,523,83,pale);
      text('Fatturato totale',52,y-24,12,bold,teal);
      text(euro(data.total),52,y-60,25,bold);
      text(data.rows.length+' vendite',541,y-57,13,bold,teal,true);
      y-=119;
    }
    if(scope==='dashboard'||scope==='chart'){
      text('Fatturato per canale',36,y,16,bold);
      y-=32;
      const max=Math.max(1,...data.groups.map(g=>g[1]));
      for (const [name,total] of data.groups) {
        text(name,36,y);
        rect(132,y-3,290,14,pale);
        rect(132,y-3,290*total/max,14,teal);
        text(euro(total),559,y,11,bold,ink,true);
        y-=26;
      }
      y-=16;
    }
    if(!data.rows.length) text('Nessun risultato',36,y);
    if(scope==='dashboard'||scope==='table'){
      function header(){
        text('Vendite per canale',36,y,16,bold);
        rect(36,y-38,523,25,ink);
        ['ID','Anno','Canale','Importo'].forEach((v,i)=>
          text(v,[46,146,236,549][i],y-30,10,bold,'#FFFFFF',i===3));
        y-=54;
      }
      if(data.rows.length) header();
      data.rows.forEach((r,i)=>{
        if(y<64){start('Dettaglio vendite');y=704;header();}
        if(i%2===0)rect(36,y-5,523,20,'#F2F6F9');
        text(r.id,46,y,10);
        text(r.year,146,y,10);
        text(r.channel,236,y,10);
        text(euro(r.cents),549,y,10,normal,ink,true);
        y-=20;
      });
    }
    const pages=doc.getPages();
    pages.forEach((p,i)=>{
      page=p;
      text('Dati simulati',36,30,9);
      text((i+1)+' / '+pages.length,559,30,9,normal,ink,true);
    });
    return doc.save();
  }
  return {snapshot, generate, channels};
})();
if(typeof module!=='undefined') module.exports=reportPDF;
