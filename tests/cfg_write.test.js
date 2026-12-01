// Actual DOS adapters and transaction, with failure at every disk operation.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tap=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tap.length;){const n=tap.readUInt16LE(p);blocks.push(tap.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod');
const word=(m,p)=>m[p]|m[p+1]<<8,put=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
const name=(m,p)=>{let s='';while(m[p]&&(esx||s.length<10))s+=String.fromCharCode(m[p++]);return s.trimEnd();};
let checks=0;
function run(failAt=0,{short=false,size=1100}={}){
 let calls=0,next=4,found=0,handle=0,opened=false;
 const records=new Map([[1,{name:'sara.cfg',body:Buffer.from('original'),header:new Uint8Array(32)}],[2,{name:'sara.bak',body:Buffer.from('older'),header:new Uint8Array(32)}]]);
 for(const r of records.values()){r.header[0]=0xb0;r.header.set(Buffer.from(r.name.padEnd(10)),6);}
 const find=n=>[...records].find(([id,r])=>r.name===n);
 const payload=Buffer.alloc(size,65);
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if((esx&&pc!==8)||(!esx&&pc!==S.bsdos))return;
  const service=esx?r.m[r.stack[r.stack.length-1]++]:r.a;
  calls++;
  if(calls===failAt)return {ret:true,carry:esx,a:6,z:false};
  if(esx){
   if(service===S.F_OPEN){assert.equal(name(r.m,r.ix),'sara.tmp');assert.equal(r.bc>>8,14);handle=next++;opened=true;records.set(handle,{name:'sara.tmp',body:Buffer.alloc(0)});return {ret:true,a:handle,carry:false};}
   if(service===S.F_WRITE){assert(opened);assert.equal(r.bc,size);records.get(handle).body=Buffer.from(r.m.slice(r.ix,r.ix+r.bc));return {ret:true,carry:false,bc:short?r.bc-1:r.bc};}
   if(service===S.F_CLOSE){assert(opened);opened=false;return {ret:true,carry:false};}
   if(service===S.F_UNLINK){const f=find(name(r.m,r.ix));if(f)records.delete(f[0]);return {ret:true,carry:!f,a:f?0:5};}
   if(service===0xb0){const f=find(name(r.m,r.ix)),dest=name(r.m,r.de);if(!f||find(dest))return {ret:true,carry:true,a:5};f[1].name=dest;return {ret:true,carry:false};}
  }else{
   if(service===S.seasx){const f=find(name(r.m,r.hl));found=f?.[0]||0;return {ret:true,carry:true,z:!!f};}
   if(service===S.getcst)return {ret:true,carry:true,hl:found};
   if(service===S.creatx){const hdr=r.m.slice(r.ix,r.ix+32),id=next++;records.set(id,{name:name(r.m,r.ix+6),body:Buffer.alloc(0),header:hdr});assert.equal(word(hdr,16),size);assert.equal(word(hdr,24),size);return {ret:true,carry:true,hl:id};}
   if(service===S.savex){assert.equal(r.de&255,Math.ceil(size/1024));assert(r.ix+Math.ceil(size/1024)*1024<=65536,'rounded sector read stays in bank6');records.get(r.hl).body=Buffer.from(r.m.slice(r.ix,r.ix+size));return {ret:true,carry:true};}
   if(service===S.getsub){assert(records.has(r.bc));r.m.set(records.get(r.bc).header,r.ix);return {ret:true,carry:true,ix:0x7777,iy:0x8888};}
   if(service===S.owsub){const rec=records.get(r.hl);assert(rec);rec.header=r.m.slice(r.ix,r.ix+32);rec.name=name(r.m,r.ix+6);return {ret:true,carry:true};}
   if(service===S.erasex){assert(records.has(r.bc));records.delete(r.bc);return {ret:true,carry:true};}
  }
  throw Error('unexpected service '+service);
 }});
 u.m.set(blocks[5],0xc000);u.m.set(payload,S.cfg_file_here);put(u.m,S.cfg_write_len,size);u.m[S.DefaultDrive||0]=2;
 const result=u.call(S.cfg_write_file);
 const current=find('sara.cfg')?.[1],backup=find('sara.bak')?.[1];
 if(!failAt&&!short){assert(!result.carry);assert(current.body.equals(payload));assert.equal(backup.body.toString(),'original');}
 else {assert(result.carry,'failure reported '+failAt);assert(current?.body.toString()==='original'||backup?.body.toString()==='original','old CFG recoverable after failure '+failAt);}
 checks+=3;
 return calls;
}
const calls=run();
for(let fail=1;fail<=calls;fail++)run(fail);
if(esx)run(0,{short:true});
for(const size of [1,1023,1024,1025,S.cfg_capacity])run(0,{size});
console.log({checks});
