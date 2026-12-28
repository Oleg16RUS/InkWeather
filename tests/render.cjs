const fs=require('node:fs'),sharp=require('sharp');
const art='';
const color=v=>Number(v)>7?'#101010':'white';
const view=name=>{
 let s='<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="480" height="800" stroke-linecap="round" stroke-linejoin="round">';
 for(const row of fs.readFileSync('tests/out/'+name+'.txt','utf8').trim().split('\n')){
  const [op,...a]=row.split('\t'),[x,y,w,h,c,r,b]=a;
  if(op==='clear')s+='<rect width="480" height="800" fill="white"/>';
  if(op==='rect')s+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+(+b?'none':color(c))+'" stroke="'+color(c)+'" stroke-width="'+b+'"/>';
  if(op==='text')s+='<text x="'+x+'" y="'+(+y+[0,6,7,9][+w])+'" font-family="DejaVu Sans" font-size="'+[0,17,21,26][w]+'" font-weight="'+(+c?700:400)+'" text-anchor="'+({center:'middle',left:'start',right:'end'})[r]+'" fill="'+color(h)+'">'+b+'</text>';
  if(op==='polygon')s+='<polygon points="'+y+'" fill="'+color(x)+'"/>';
  if(op==='polyline')s+='<polyline points="'+w+'" stroke="'+color(x)+'" stroke-width="'+y+'" fill="none"/>';
  if(op==='line')s+='<line x1="'+x+'" y1="'+y+'" x2="'+w+'" y2="'+h+'" stroke="'+color(c)+'" stroke-width="'+r+'"/>';
  if(op==='circle')s+='<circle cx="'+x+'" cy="'+y+'" r="'+(+w-c/2)+'" fill="'+(+c?'none':color(h))+'" stroke="'+color(h)+'" stroke-width="'+c+'"/>';
  if(op==='image')s+='<image x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" xlink:href="data:image/jpeg;base64,'+art+'"/>';
 }
 return sharp(Buffer.from(s+'</svg>')).png().toBuffer()
};
(async()=>{
 for(const name of ['main','cities','languages','example-ru','face-zh','main-zh','cities-fr','main-fr','main-de','art','face-ru']) fs.writeFileSync('tests/out/'+name+'.png',await view(name));
 const panels=await Promise.all(['main','example-ru','extras-ru','offline-ru','journal-demo','files'].map(view));
 await sharp({create:{width:1492,height:1636,channels:3,background:'#d9d8d2'}})
  .composite(panels.map((input,i)=>({input,left:14+492*(i%3),top:12+812*Math.floor(i/3)}))).png().toFile('tests/out/overview.png');
})();
