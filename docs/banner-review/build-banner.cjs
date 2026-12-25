const fs=require('fs'),sharp=require('sharp');
(async()=>{
const source=process.argv[2];
if(!source) throw new Error('Pass the original attached JPG path; run from repository root.');
console.log(await sharp(source).metadata());
fs.mkdirSync('docs/banner-review',{recursive:true});
for(const [kind,crop,widths] of [ ['desktop',{left:0,top:650,width:1512,height:950},[768,1200,1512]], ['mobile',{left:160,top:670,width:1352,height:1082},[480,800,1200]] ]) {
for(const width of widths) await sharp(source).rotate().extract(crop).resize({width}).webp({quality:90,effort:6,smartSubsample:true}).toFile(`assets/images/optimized/strawberry-banner-${kind}-${width}.webp`);
}
})();
