// Disegna in SVG le opzioni ECharts lette da stdin; per ogni opzione restituisce {ok, byte, avvisi} o {ok: false, errore}.
import * as echarts from 'echarts';

const pezzi = [];
for await (const pezzo of process.stdin) pezzi.push(pezzo);
const opzioni = JSON.parse(Buffer.concat(pezzi).toString('utf8'));

const avvisi = [];
console.warn = (...a) => avvisi.push(a.join(' '));
console.error = (...a) => avvisi.push(a.join(' '));

const esiti = opzioni.map((opzione) => {
  avvisi.length = 0;
  let grafico;
  try {
    grafico = echarts.init(null, null, { renderer: 'svg', ssr: true, width: 600, height: 400 });
    grafico.setOption(opzione);
    const svg = grafico.renderToSVGString();
    return { ok: avvisi.length === 0 && svg.includes('<path'), byte: svg.length, avvisi: [...avvisi] };
  } catch (e) {
    return { ok: false, errore: String(e?.message ?? e) };
  } finally {
    grafico?.dispose();
  }
});
process.stdout.write(JSON.stringify(esiti));
process.exit(0);
