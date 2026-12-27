import {readFileSync} from 'node:fs';
import assert from 'node:assert/strict';
import vm from 'node:vm';
// DOM minimo per verificare i valori generati senza browser.
class Element {
 value=''; children=[]; style={};
 set textContent(v){this.children=[String(v)]}
 get textContent(){return this.children.map(c=>c.textContent??c).join('')}
 append(...v){this.children.push(...v)}
 replaceChildren(){this.children=[]}
 add(v){this.append(v)}
 insertRow(){const row=new Element();this.append(row);return row}
}
const nodes={};
const get=id=>nodes[id]??=new Element();
const ctx={document:{getElementById:get,createElement:()=>new Element(),addEventListener(){}},Option:Element,setTimeout:fn=>fn()};
vm.runInNewContext(readFileSync(new URL('index.html',import.meta.url),'utf8').split('<script>')[1].split('</script>')[0],ctx);
const amount=node=>Number(node.textContent.replace(/\D/g,''));
function check(filters,n,total){
 for(const [k,v] of Object.entries(filters))get(k).value=v;
 ctx.render();
 assert.equal(amount(get('total')),total);
 assert.equal(get('count').textContent,n+' vendite');
 for(const id of ['pivot','detail','chart']){
 const rows=id==='chart'?get(id).children.slice(1):get(id).children[0]?.children?.slice(1)??[];
 if(id==='detail')assert.equal(rows.length,n);
 assert.equal(rows.reduce((s,r)=>s+amount(id==='chart'?r:r.children.at(-1)),0),total);
 }
}
const sum=indices=>indices.reduce((s,i)=>s+100+i*73%850,0);
const all=Array.from({length:36},(_,i)=>i);
check({},36,sum(all));
check({area:'Nord',linea:'Hardware'},6,sum([0,6,12,18,24,30]));
get('local').value='Assente';
ctx.render();
assert.equal(get('subtotal').textContent.split(' ')[0],'1');
assert.equal(amount(get('total')),sum([0,6,12,18,24,30]));
check({local:'',agente:'Assente'},1,100);
check({from:'2026-01-10',to:'2026-01-10'},1,100);
check({area:'Sud'},0,0);
check({from:'2026-02-10'},0,0);
assert.match(get('status').textContent,/non valido/);
for(const k of ['area','linea','agente','from','to'])get(k).value='';
get('filters').onreset();
check({},36,sum(all));
check({area:'Nord'},12,sum(all.filter(i=>i%3===0)));
check({area:''},36,sum(all));
console.log('OK');
