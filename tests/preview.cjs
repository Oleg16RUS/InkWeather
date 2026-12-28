const sharp=require('sharp');
const names=['face','midnight','files'];
sharp({create:{width:1504,height:832,channels:3,background:'#d9d8d2'}})
.composite(names.map((s,i)=>({input:'tests/out/emu-'+s+'.png',left:16+496*i,top:16})))
.png().toFile('tests/out/screens.png').catch(err=>{console.error(err);process.exit(1)});
