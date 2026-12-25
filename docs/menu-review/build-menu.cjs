const fs=require('fs'),sharp=require('sharp');
(async()=>{for(let n=1;n<=2;n++)for(const width of [640,1200,1458])await sharp(`tmp/pdfs/menu-${n}.png`).resize({width}).webp({lossless:true,effort:6}).toFile(`assets/menu/page-${n}-${width}.webp`);
})();
