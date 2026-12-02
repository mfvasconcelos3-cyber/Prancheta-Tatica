const fs=require('fs'),p=require('path');fs.mkdirSync('libs',{recursive:true});
[['node_modules/jspdf/dist/jspdf.umd.min.js','libs/jspdf.umd.min.js'],['node_modules/xlsx/dist/xlsx.full.min.js','libs/xlsx.full.min.js']].forEach(([a,b])=>{try{fs.copyFileSync(a,b);console.log('ok',b)}catch(e){console.log('nao copiou',a)}});
