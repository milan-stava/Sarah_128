// Deterministic instruction-count comparison, not a UART/FPGA timing model.
// Run with node tests/directory_speed.cjs. Baseline is the saved verified build.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const word=(m,p)=>m[p]|m[p+1]<<8,put=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
function load(dir,esx){
 const S={};for(const m of fs.readFileSync(dir+'/'+(esx?'directory-esx-test.sym':'directory-test.sym'),'utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
 const t=fs.readFileSync(dir+'/'+(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap')),blocks=[];
 for(let p=0;p<t.length;){const n=t[p]|t[p+1]<<8;p+=2;blocks.push(t.subarray(p+1,p+n-1));p+=n;}
 return {S,image:blocks[3],bank6:blocks[5]};
}
function fixture(build,extra=()=>{}){
 const {S,image,bank6}=build,banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
 let active=0,instructions=0;const cpu=makeCpu([],fs.readFileSync('WifiBios21_MB_EL.cod'),S,{image,hook(pc,r){
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
  const result=extra(pc,r);if(result)return result;
  instructions++;return undefined;
 }});cpu.m.set(banks[0],0xc000);put(cpu.m,S.fdp_pointer,S.ftp_dir_page+1);cpu.m[S.PAGE128_STATE]=16;
 return {cpu,banks,steps:()=>instructions,flush:()=>banks[active].set(cpu.m.slice(0xc000))};
}
const pages=[0,1,3,7];
function search(build,nlst){
 const {S}=build,bytes=[],starts=[],matches=[];
 function record(text){const n=text.length+1;starts.push(bytes.length);bytes.push(n&255,n>>8,0,...Buffer.from(text),n&255,n>>8);}
 record('..');
 for(let i=1;bytes.length<61000;i++){const name=(i%3===0?'S':'a')+String(i).padStart(4,'0')+'x'.repeat(75);if(i%3===0)matches.push(starts.length);record((nlst?'':'F 123 Jan 01 12:34 ')+name);}
 bytes.push(0,0);assert(bytes.length>49152&&bytes.length<65536);
 const f=fixture(build,(pc,r)=>{
  if(pc===S.find_input){r.m[S.INPBUFF]=83;return {ret:true,hl:S.INPBUFF,bc:1,z:false};}
  if([S.print_ez1,S.clear_edit_zone,S.prn_mark_items,S.wifi_unwait,S.print_page,S.draw_cursor].includes(pc))return {ret:true};
 });
 bytes.forEach((v,i)=>f.banks[pages[i>>14]][i&16383]=v);f.cpu.m.set(f.banks[0],0xc000);f.cpu.m[S.flag_dir]=nlst?9:1;
 put(f.cpu.m,S.cur_item_addr,0xc000);put(f.cpu.m,S.cur_item_addr_page,S.ftp_dir_page+1);
 f.cpu.call(S.find_items);f.flush();
 assert.equal(word(f.cpu.m,S.mark_counter),matches.length);
 const selected=(word(f.cpu.m,S.cur_item_addr_page)-S.ftp_dir_page-1)*16384+word(f.cpu.m,S.cur_item_addr)-0xc000;
 assert.equal(selected,starts[matches[0]]);
 starts.slice(1).forEach((p,i)=>assert.equal(f.banks[pages[(p+2)>>14]][(p+2)&16383]&1,matches.includes(i+1)?1:0));
 return {instructions:f.steps(),bytes:bytes.length,items:starts.length-1,matches:matches.length};
}
function parser(build){
 const {S}=build,f=fixture(build,(pc)=>pc===S.dr4?{ret:true}:undefined);let hl=0xc000;
 for(let i=0;i<62000;i++)hl=f.cpu.call(S.dr5_all,{hl,a:i&255,bc:i,de:2}).hl;
 f.flush();for(let i=0;i<62000;i++)assert.equal(f.banks[pages[i>>14]][i&16383],i&255);
 return {instructions:f.steps(),bytes:62000};
}
function boundaries(build){
 const {S}=build;let checks=0;
 for(const page of [0,1,2,3])for(const offset of [0,1,2,0x3ffe,0x3fff])for(const distance of [0,1,2,3,255,512,16383,16384,16385,32768,49152,65535])for(const backwards of [false,true]){
  const f=fixture(build);f.cpu.call(S.PAGE128,{a:pages[page]});put(f.cpu.m,S.fdp_pointer,S.ftp_dir_page+1+page);
  const result=f.cpu.call(backwards?S.DIR128_SUB_DE:S.DIR128_ADD_DE,{hl:0xc000+offset,de:distance,bc:0x1234});
  const expected=page*16384+offset+(backwards?-distance:distance),valid=expected>=0&&expected<65536;
  assert.equal(result.carry,!valid);assert.equal(result.bc,0x1234);assert.equal(result.de,distance);
  if(valid){assert.equal(result.hl,0xc000+(expected&16383));assert.equal(word(f.cpu.m,S.fdp_pointer),S.ftp_dir_page+1+(expected>>14));}
  checks++;
 }
 return checks;
}
function copyAndFull(build){
 const {S}=build;let checks=0;
 for(const page of [0,1,2,3])for(const offset of [0,0x3e00,0x3ffe,0x3fff])for(const length of [0,1,2,3,255,512,513]){
  const f=fixture(build);for(let i=0;i<65536;i++)f.banks[pages[i>>14]][i&16383]=(i*37)&255;
  f.cpu.m.set(f.banks[0],0xc000);put(f.cpu.m,S.item_name_page,S.ftp_dir_page+1+page);
  const result=f.cpu.call(S.DIR128_COPY_NAME_TO_DE,{hl:0xc000+offset,bc:length,de:0x5000});
  const start=page*16384+offset,valid=start+length<=65536;
  assert.equal(result.carry,!valid);
  for(let i=0;i<Math.min(length,65536-start);i++)assert.equal(f.cpu.m[0x5000+i],((start+i)*37)&255);
  if(valid){assert.equal(result.bc,0);assert.equal(result.de,0x5000+length);}
  checks++;
 }
 let full=false;const f=fixture(build,pc=>pc===S.dr4?{ret:true}:pc===S.dr_dir_full?(full=true,{ret:true}):undefined);let hl=0xc000;
 for(let i=0;i<65536;i++){hl=f.cpu.call(S.dr5_all,{hl,a:i&255,bc:i,de:2}).hl;assert.equal(full,i===65535);}
 f.flush();for(let i=0;i<65536;i++)assert.equal(f.banks[pages[i>>14]][i&16383],i&255);
 assert.equal(f.cpu.m[S.dir128_parser_status],1);return checks+1;
}
const results=[];
for(const esx of [false,true]){
 const old=load('tests/directory-speed-baseline',esx),current=load('.',esx);
 for(const [name,fn] of [['FIND S NLST',b=>search(b,true)],['FIND S LIST',b=>search(b,false)],['store received bytes',parser]]){
  const before=fn(old),after=fn(current);results.push({dos:esx?'ESXDOS':'BSDOS',name,before,after,instructionReductionPercent:+(100*(1-after.instructions/before.instructions)).toFixed(2)});
 }
 console.log('Arithmetic boundary checks',esx?'ESX':'BSD',boundaries(current));
 console.log('Copy and full RAM checks',esx?'ESX':'BSD',copyAndFull(current));
}
fs.writeFileSync('tests/directory-speed-results.json',JSON.stringify(results,null,2)+'\n');console.log(results);
