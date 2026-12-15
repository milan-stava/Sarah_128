const fs=require('fs'),cp=require('child_process');
const files=fs.readdirSync('tests').filter(f=>f.endsWith('.test.js')).sort(),results=[];
for(const file of files){
 const source=fs.readFileSync('tests/'+file,'utf8');let jobs=[[]];
 if(file==='tap_handoff.test.js')jobs=[['.']];
 else if(file==='text_viewer.test.js')jobs=[[],['.','SARA_ESX_LOADER.tap','directory-esx-test.sym']];
 else if(/process\.argv\[2\]\s*===\s*['"]esx['"]/.test(source))jobs=[[],['esx']];
 if(file==='transfer_stats.test.js')jobs.push(['next']);
 for(const args of jobs){const r=cp.spawnSync(process.execPath,['tests/'+file,...args],{encoding:'utf8',env:process.env,maxBuffer:8*1024*1024});const checks=Array.from(r.stdout.matchAll(/\bchecks:\s*(\d+)/g),m=>Number(m[1])).reduce((a,b)=>a+b,0);results.push({file,args,status:r.status,checks,stdout:r.stdout,stderr:r.stderr});if(r.status!==0)console.error('FAIL '+file+' '+args.join(' ')+'\n'+r.stderr+'\n'+r.stdout);}
}
fs.writeFileSync(process.argv[2]||'tests/bios21-regression-results.json',JSON.stringify(results,null,2)+'\n');
const failed=results.filter(r=>r.status!==0);console.log({runs:results.length,checks:results.reduce((n,r)=>n+r.checks,0),failed:failed.length});if(failed.length)process.exitCode=1;
