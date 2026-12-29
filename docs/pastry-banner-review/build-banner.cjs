const fs=require('fs'),sharp=require('sharp');
(async()=>{const source=process.argv[2]; if(!source) throw Error('Pass the original pastry-tray JPG path; run from repository root.');console.log(await sharp(source).metadata());for(const width of [320,480,640])await sharp(source).rotate(90).resize({width,withoutEnlargement:true}).webp({quality:94,effort:6,smartSubsample:true}).toFile(`assets/images/optimized/pastry-tray-banner-${width}.webp`);
})();
