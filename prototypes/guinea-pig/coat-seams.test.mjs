import assert from 'node:assert/strict';
import {colourAt} from './model.js';
let checked=0;
for(const pattern of ['Speckled','Spotted'])for(let count=2;count<=5;count++){
 const s={pattern,colours:[40,39,35,7,18].slice(0,count)},scale=pattern==='Speckled'?13:6;
 for(let line=1;line<scale;line++)for(let i=0;i<300;i++){
  const a=line/scale,b=(i+.371)/300,epsilon=1e-9;
  assert.equal(colourAt(s,a-epsilon,b),colourAt(s,a+epsilon,b),'No vertical cell seam');
  assert.equal(colourAt(s,b,a-epsilon),colourAt(s,b,a+epsilon),'No horizontal cell seam');
  checked+=2;
 }
}
console.log('PASS: '+checked+' samples across former square-cell boundaries, with no clipped seams.');
