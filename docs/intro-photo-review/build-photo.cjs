const sharp=require('sharp');
sharp('assets/images/bagel-sandwiches-outside.jpg').resize({width:440,withoutEnlargement:true}).webp({quality:92,effort:6,smartSubsample:true}).toFile('assets/images/optimized/bagel-sandwiches-outside-440.webp').catch(e=>{console.error(e);process.exit(1);});
