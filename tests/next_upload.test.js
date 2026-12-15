// Actual assembled Next upload splitter, UART transmit routine and ACK timeout.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const S={};for(const m of fs.readFileSync('build/next.sym','utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const image=fs.readFileSync('build/next-main.bin');
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
{
 const sent=[],sizes=[];
 const data=Buffer.from(Array.from({length:769},(_,i)=>(i*31)&255));
 const u=makeCpu([],[],S,{image,hook(pc,r){
  if([S.set_20mhz,S.set_7mhz,S.KEYSCAN].includes(pc))return {ret:true,a:0};
  if(pc===S.cipsend_lod){sizes.push(r.m[S.ftp_upl_len]+256*r.m[S.ftp_upl_len+1]);return {ret:true,carry:false};}
  if(pc===S.send_byte){sent.push(r.a);return {ret:true,carry:false};}
  if(pc===S.at_wait_send)return {ret:true,carry:false,a:4};
 }});
 u.m.set(data,0xc000);
 u.m[S.portion_len]=data.length&255;u.m[S.portion_len+1]=data.length>>8;
 u.call(S.ftp_send_loop);
 ok(sizes.join(',')==='256,256,256,1','Next upload requests bounded binary chunks');
 ok(Buffer.from(sent).equals(data),'every binary byte sent once, in order');
}
for(const cancel of [false,true]){
 let polls=0,reason;const stop={};
 const u=makeCpu([],[],S,{image,onIn:()=>0x33,onOut(){},hook(pc,r){
  if(pc===S.rece_byte){polls++;if(polls>128)throw Error('ACK timeout is unbounded');return {ret:true,z:true,carry:false,bc:1};}
  if(pc===S.inkey)return {ret:true,a:cancel?98:0};
  if(pc===S.error_handler||pc===S.ful_abort){reason=r.bc&255;throw stop;}
 }});
 u.m[S.ftp_upload_wait]=1;
 try{u.call(S.ftp_read_byte);}catch(e){if(e!==stop)throw e;}
 ok(reason===(cancel?20:48),cancel?'B still aborts':'missing SEND OK reaches timeout');
}
console.log({checks});
