export const furNames=['Smooth','Fluffy','Scruffy','Long-haired','Curly','Rosette (Abyssinian)','Crested','Spiky','Wavy'];
export const colourNames=['White','Ivory','Cream','Beige','Fawn','Honey','Golden','Caramel','Apricot','Ginger','Orange','Copper','Rust','Chestnut','Light Brown','Brown','Chocolate','Dark Brown','Black','Slate Grey','Grey','Silver','Blue Grey','Steel','Pale Tan','Taupe','Mushroom','Sand','Dun','Mocha','Umber','Ebony','Blush Pink','Rose','Lilac','Purple','Blue','Sky Blue','Teal','Turquoise','Mint','Lime','Green','Olive','Sage','Yellow','Gold','Red'];
export const colours=['#f4f1ed','#eee2c7','#f3d39a','#dcb180','#bb884e','#df9a30','#eca425','#b87031','#ecad79','#de7620','#f18219','#b75c25','#973d22','#97552c','#986640','#70462f','#58321f','#382419','#171719','#696571','#929094','#d5d1d5','#8095ad','#586673','#eeb899','#a58b79','#a2917d','#cdad7e','#b69b72','#8b6450','#6c492d','#28212b','#efacc6','#d76e94','#b28ac0','#7844b0','#4b70cf','#90c9ef','#128894','#29c4c7','#a3edac','#bedc38','#638b20','#85862b','#a4af80','#f4dc50','#ebad23','#d83030'];
export const patterns=['Plain','Half and Half','White Middle','White Face','Spotted','Patchy','Striped','Saddle','Face Mask','Eye Patch','Speckled','Three-Colour','Patch','Snow Tummy'];
export const eyes=['Brown','Black','Amber','Green','Blue','Purple','Grey','Red'];
export const eyeHex=['#58341e','#171418','#b87921','#477344','#3979a0','#76549b','#83878b','#a83f36'];
export function validPattern(p,c){const n=c.length;return p==='Plain'?n===1:p==='Half and Half'?n===2:p==='Three-Colour'||p==='Snow Tummy'?n===3:['White Middle','White Face'].includes(p)?n>=2&&c.includes(0):n>=2&&n<=5;}
export function fallback(s){return validPattern(s.pattern,s.colours)?s.pattern:s.colours.length===1?'Plain':'Speckled';}
export function lightness(i){const c=colours[i].slice(1).match(/../g).map(x=>parseInt(x,16)/255).map(v=>v<=.04045?v/12.92:((v+.055)/1.055)**2.4);return c[0]*.2126+c[1]*.7152+c[2]*.0722;}
export function ranked(c){return [...c].sort((a,b)=>lightness(a)-lightness(b)||a-b);}
export function randomPet(){const cs=[...Array(48).keys()].sort(()=>Math.random()-.5).slice(0,1+Math.floor(Math.random()*5));const ps=patterns.filter(p=>validPattern(p,cs));return {fur:Math.floor(Math.random()*9),colours:cs,pattern:ps[Math.floor(Math.random()*ps.length)],eye:Math.floor(Math.random()*8),eyeSize:80+Math.floor(Math.random()*41),size:80+Math.floor(Math.random()*41),name:''};}
export function createSave(){return {version:1,coins:0,pets:[0,1,2].map(i=>({...randomPet(),id:'starter-'+i,starter:true})),demand:0};}
export function buy(save,pet){if(!pet.name.trim())throw Error('Please give your guinea pig a name.');if(save.coins<20)throw Error('You need 10 coins to buy a guinea pig.');if(!validPattern(pet.pattern,pet.colours))throw Error('Choose a compatible pattern.');return {...save,coins:save.coins-20,pets:[...save.pets,{...structuredClone(pet),name:pet.name.trim(),id:crypto.randomUUID(),starter:false}]};}
// Stable coordinates keep markings fixed when the preview size changes.
export function colourAt(s,x,y){const c=s.colours,n=c.length,p=s.pattern;const ripple=.02*Math.sin(y*48)+.012*Math.sin(x*91+y*31);const xx=x+ripple,yy=y+.018*Math.sin(x*40);const band=(v,k=n)=>Math.min(k-1,Math.max(0,Math.floor(v*k)));
if(p==='Plain')return c[0];if(p==='Half and Half')return c[xx<.52?0:1];
if(p==='White Middle')return xx>.39&&xx<.61?0:c.filter(i=>i!==0)[band(x,n-1)];
if(p==='White Face')return xx>.76?0:c.filter(i=>i!==0)[band(x/.76,n-1)];
if(p==='Three-Colour')return c[band(xx)];if(p==='Striped')return c[((Math.floor((xx+yy*.13)*9)%n)+n)%n];
if(p==='Snow Tummy'){const r=ranked(c);return yy>.73?r[2]:xx>.72?r[0]:r[1];}
if(p==='Face Mask')return xx>.73?c[n-1]:c[band(xx/.73,n-1)];
if(p==='Eye Patch')return ((x-.835)/.11)**2+((y-.36)/.14)**2<1?c[n-1]:c[band(x,n-1)];
if(p==='Saddle')return y<.60&&x>.2&&x<.69?c[n-1]:c[band(x,n-1)];
if(p==='Patch'){const r=ranked(c);for(let i=1;i<n;i++){const cx=.17+(i-1)*.65/Math.max(1,n-2),cy=i%2?.48:.68;if(((xx-cx)/.13)**2+((yy-cy)/.24)**2<1)return r[i];}return r[0];}
if(p==='Patchy'){let nearest=Infinity,chosen=c[0];for(let i=0;i<12;i++){const seed=coatSeed(i,17),cx=.04+seed.a*.92,cy=.06+seed.b*.88;const dist=((xx-cx)*1.15)**2+(yy-cy)**2+.015*Math.sin(xx*29+yy*21+i);if(dist<nearest){nearest=dist;chosen=c[i%n];}}return chosen;}
// Neighbouring marks are evaluated together: a spot is never clipped to a square cell.
const scale=p==='Speckled'?13:6,px=xx*scale,py=yy*scale,gx=Math.floor(px),gy=Math.floor(py);let best=1,selected=c[0];
for(let sy=gy-1;sy<=gy+1;sy++)for(let sx=gx-1;sx<=gx+1;sx++){const seed=coatSeed(sx,sy),dx=px-sx-.15-seed.a*.7,dy=py-sy-.15-seed.b*.7;const radius=.24+seed.a*.26;const edge=1+.18*Math.sin(dx*11+dy*7+seed.b*9)+.12*Math.sin(dy*17-dx*5);const distance=(dx*dx*(.7+seed.b)+dy*dy*(.7+seed.a))/(radius*radius*edge);if(distance<best){best=distance;selected=c[1+(((sx*7+sy*13)%(n-1))+(n-1))%(n-1)];}}
return selected;}
const coatSeeds=new Map();
function coatSeed(x,y){const key=x+','+y;if(!coatSeeds.has(key))coatSeeds.set(key,{a:Math.abs(Math.sin(x*127.1+y*311.7)*43758.5453)%1,b:Math.abs(Math.sin(x*91.7+y*57.3)*23421.631)%1});return coatSeeds.get(key);}
