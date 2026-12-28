const fs=require('node:fs'),sharp=require('sharp');
process.chdir(__dirname+'/..');
const names=['clear','partly-cloudy','cloudy','fog','drizzle','rain','snow','thunderstorm','freezing-rain','showers','hail','clear-night','partly-cloudy-night'];
(async()=>{
 for (const id of names){
  const source=fs.readFileSync('assets/large/'+id+'.svg');
  await sharp(source,{density:576}).resize(120,108,{kernel:'lanczos3'}).greyscale().threshold(139).png({palette:true,colours:2}).toFile('assets/large/'+id+'.png');
 }
})();
