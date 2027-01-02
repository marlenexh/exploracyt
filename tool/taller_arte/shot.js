const {chromium}=require('playwright'); const fs=require('fs'); const path=require('path');
const dir=process.argv[2]; const lista=JSON.parse(fs.readFileSync(path.join(dir,'lista.json')));
(async()=>{const b=await chromium.launch({args:['--allow-file-access-from-files']});const p=await b.newPage();
for (const [n,w,h] of lista){ await p.setViewportSize({width:w,height:h}); await p.goto('file://'+path.join(dir,n+'.svg')); await p.waitForTimeout(60);
 await p.screenshot({path:path.join(dir,n+'.png'), omitBackground: n.endsWith('_zati')}); }
await b.close();})();
