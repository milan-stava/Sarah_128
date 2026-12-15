// Execute real launcher code; OS loaders are endpoints, not emulated ROMs.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const S={};for(const m of fs.readFileSync('build/next.sym','utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const image=fs.readFileSync('build/next-main.bin'),bank6=fs.readFileSync('build/next-bank6.bin');
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;},stop={};
const str=(m,p,end)=>{let s='';for(let n=0;n<256;n++){if(m[p]===end)return s;s+=String.fromCharCode(m[p++]);}throw Error('unterminated filename');};
for(const type of [0,1,2,5,6])for(const outcome of ['success','download-fail','os-fail','attach-fail']){
 let page=3,calls=[],reports=0,saved=0,takeover=false,irq=false,im=0;
 const name='Long local filename with spaces.'+(['TAP','Z80','SNA'][type]||'TRD');
 const u=makeCpu([],[],S,{image,onOut(p,a){
  ok(p===0x7ffd&&(a===16||a===7),'documented OS paging');page=a&7;u.m.fill(0,0xc000);
 },hook(pc,r){
  if(r.m[pc]===0xfb)irq=true;if(r.m[pc]===0xf3)irq=false;
  if(r.m[pc]===0xed&&r.m[pc+1]===0x56){im=1;r.m[pc]=r.m[pc+1]=0;}
  if(pc===S.ftp_download_file_under_cursor)return {ret:true,z:outcome!=='download-fail',a:outcome==='download-fail'?1:0};
  if(pc===S.PAGE128){page=r.a&7;if(page===6)r.m.set(bank6,0xc000);r.m[S.PAGE128_STATE]=16+page;return {ret:true};}
  if(pc===S.set_3_5mhz)return {ret:true};
  if(pc===0xfd)throw Error('direct snapshot loader must not run');
  if(pc===S.PRINTHL){ok(str(r.m,r.de,0).includes('NextZXOS Browser'),'snapshot points to Browser');saved++;return {ret:true};}
  if(pc===S.print_ez2){ok(str(r.m,r.de,0)===name,'shows saved filename');return {ret:true};}
  if(pc===S.akey||pc===S.clear_edit_zone)return {ret:true};
  if(pc===8){
   const addr=r.stack[r.stack.length-1]++,service=r.m[addr];calls.push(service);
   ok(addr<0xc000,'OS call remains mapped during handoff');ok(r.iy===0x5c3a,'OS receives system variable IY');
   if(service===0x94)throw Error('snapshot must stay in Sarah');
   if(service===0x8b){
    ok(type===0&&(r.bc>>8)===0&&r.a===42,'attach tape on current drive');
    ok(str(r.m,r.ix,0)===name,'actual saved filename');
    return {ret:true,carry:outcome==='attach-fail',a:5};
   }
   if(service===0x90){
    ok(type===0&&r.a===0&&page===0&&r.m[0x5b5c]===16,'autoload receives attached tape and coherent paging');
    ok(irq&&im===1,'BASIC starts with IM1 interrupts enabled');
   }else throw Error('unexpected esxDOS service');
   if(outcome==='success'){takeover=true;throw stop;}
   return {ret:true,carry:service===0x90,a:5,ix:0x7777};
  }
  if(pc===S.display_error){reports++;ok(page===3&&r.ix===S.flag1,'failure restores Sarah bank and IX');ok(!irq,'failure disables ROM interrupts again');return {ret:true};}
 }});
 u.m[S.PAGE128_STATE]=19;u.m[S.item_extension]=type;u.m[S.DefaultDrive]=42;
 u.m.set(Buffer.from(name+'\0'),S.exp_name);
 try{u.call(S.enter_snap);}catch(e){if(e!==stop)throw e;}
 const success=type===0&&outcome==='success';ok(takeover===success,'only supported successful loads take over');
 ok(reports===(success||outcome==='download-fail'||type===1||type===2?0:1),'failure reported once');
 if(outcome==='download-fail'||type>=5)ok(calls.length===0,'no loader after failed download/unsupported personality');
 ok(saved===((type===1||type===2)&&outcome!=='download-fail'?1:0),'only saved snapshots show the Browser message');
 if(!takeover)ok(page===3,'original bank restored');
 if(type===0&&outcome==='attach-fail')ok(calls.join(',')==='139','failed attach never autoloads a stale tape');
}
console.log({checks});
