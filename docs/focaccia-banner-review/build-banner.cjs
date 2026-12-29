const sharp=require('sharp');
(async()=>{const source='assets/images/focaccia-on-display.jpg';
for(const [kind,crop,widths] of [['desktop',{left:0,top:1200,width:1512,height:700},[768,1200,1512]],['mobile',{left:320,top:850,width:1192,height:894},[480,800,1192]]])for(const width of widths)await sharp(source).extract(crop).resize({width,withoutEnlargement:true}).webp({quality:91,effort:6,smartSubsample:true}).toFile(`assets/images/optimized/focaccia-banner-${kind}-${width}.webp`);
})();
