// Real assembled Next code; model ports/ROM, not the application routines.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const S={};
for(const m of fs.readFileSync('build/next.sym','utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const main=fs.readFileSync('build/next-main.bin'),bank6=fs.readFileSync('build/next-bank6.bin');
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
const nex=fs.readFileSync('SARA_NEXT.NEX');
ok(nex.toString('ascii',0,8)==='NextV1.2','NEX v1.2 signature');
ok(nex[139]===8&&nex.readUInt16LE(14)===0xe000,'bootstrap in bank8');
ok(nex[18+5]===0&&nex[18+7]===0,'OS sysvars and disk workspace not loaded');
ok(nex[18+2]===1&&nex[18+6]===1&&nex[18+8]===1,'exactly application banks');
ok(nex.length===512+3*16384,'no accidental extra banks');
ok(nex.subarray(512,512+16384).equals(main.subarray(8192)),'fixed image #8000');
ok(nex.subarray(512+16384,512+32768).equals(bank6),'complete bank6 including upper 8K');
ok(nex.subarray(512+32768,512+32768+8192).equals(main.subarray(0,8192)),'lower image staged, no sysvar overwrite');
// Execute the loader copy and ROM selection; stop at shared application entry.
{
 let entered=false;const ports=[];
 const u=makeCpu([],[],S,{image:main,onOut(p,a){ports.push([p,a]);},hook(pc){
  if(pc===S.start_ldir){entered=true;return {ret:true};}
 }});
 u.m.fill(0xa5,0x4000,0x8000);
 u.m.set(nex.subarray(512+32768),0xc000);
 u.call(0xe000);
 ok(entered&&Buffer.from(u.m.slice(0x6000,0x8000)).equals(main.subarray(0,8192)),'bootstrap installs lower program then enters shared start');
 ok(u.m.slice(0x4000,0x6000).every((v,i)=>v===(i===0x1b5c?16:i===0x1b67?4:0xa5)),'bootstrap preserves screen/system variables except paging shadows');
 ok(JSON.stringify(ports)===JSON.stringify([[0x123b,0],[0x1ffd,4],[0x7ffd,16]]),'disk ROM mapping and Layer2 write protection set before start');
}
for(const input of [0,1,2,3,4,5,6,7,16,23,255]){
 let selected=0;const regs=new Map();
 const u=makeCpu([],[],S,{image:main,onOut(p,a){ok(p===0x243b||p===0x253b,'only Next ports');if(p===0x243b)selected=a;else regs.set(selected,a);}});
 const r=u.call(S.PAGE128,{a:input,bc:0x1234,de:0x5678,hl:0x9abc});
 const logical=input&7,physical=logical===7?8:logical;
 ok(regs.get(0x56)===physical*2&&regs.get(0x57)===physical*2+1,'both MMU halves mapped');
 ok(r.a===16+logical&&u.m[S.PAGE128_STATE]===16+logical,'logical paging shadow retained');
 ok(r.bc===0x1234&&r.de===0x5678&&r.hl===0x9abc,'caller registers preserved');
}
// Unsupported Next upload speed must never be attempted, nor query get_baud.
{
 const u=makeCpu([],[],S,{image:main});u.m[S.ftp_upload_baud_saved]=255;
 const r=u.call(S.ftp_upload_baud_begin);
 ok(r.z&&!r.carry&&u.m[S.ftp_upload_baud_saved]===255,'upload keeps verified baud');
}
// Only exact ERROR from CIPRECVMODE receives upgrade advice.
for(const event of [1,2,5,6]){
 let failure=null;const stop={};
 const u=makeCpu([],[],S,{image:main,hook(pc,r){
  if(pc===S.send_string)return {ret:true,z:true};
  if(pc===S.check_module_answer)return {ret:true,a:event,carry:event!==1};
  if(pc===S.error_handler){failure=r.bc&255;throw stop;}
 }});
 try{u.call(S.passive_receive_on);}catch(e){if(e!==stop)throw e;}
 ok(failure===(event===1?null:event===2?53:39),'ERROR distinguished from busy/send failure');
}
// Next update selects the third filename; TAP must not pass extension validation.
for(const extension of ['NEX','nex','TAP']){
 const u=makeCpu([],[],S,{image:main});u.m.set(bank6,0xc000);
 const manifest='2.1\r\nSARA21ES.TAP\r\nSARA21BS.TAP\r\nSARA21NX.'+extension+'\r\n';
 u.m.set(Buffer.from(manifest+'\0'),0x4000);
 const r=u.call(S.update_parse_manifest,{hl:0x4000});
 ok(!r.carry&&r.a===1,'newer manifest accepted');
 const p=u.m[S.update_filename]|u.m[S.update_filename+1]<<8;
 ok(Buffer.from(u.m.slice(p,p+8)).toString()==='SARA21NX','Next third filename selected');
 ok(u.call(S.update_prepare_name).carry===(extension==='TAP'),'only NEX extension accepted');
}
// RX/TX are asymmetric on Next. RX clearing must preserve the prepared CIPSTART.
for(const legacy of [false,true]){
 const stop={};let command=null;
 const u=makeCpu([],[],S,{image:main,hook(pc,r){
  if(pc===S.at_send_ok)return {ret:true,carry:false};
  if(pc===S.cipstart_connect){let p=S.TX_buf;command='';while(r.m[p])command+=String.fromCharCode(r.m[p++]);throw stop;}
 }});
 if(legacy){const n=S.buffers_len/2-1;u.m[S.clear_RX_buf+1]=n&255;u.m[S.clear_RX_buf+2]=n>>8;}
 u.m.fill(0xa5,S.RX_buf,S.TX_buf);u.m.fill(0x5a,S.TX_buf,S.TX_buf+272);
 u.m.set(Buffer.from('sarah.speccy.cz\0'),S.host_url);u.m.set(Buffer.from('21\0'),S.ftp_port);
 try{u.call(S.connect_to_ftp_server);}catch(e){if(e!==stop)throw e;}
 ok(command===(legacy?'':'0,"TCP","sarah.speccy.cz",21\r\n'),'prepared connection survives RX clear; old code reproduces empty command');
 ok(u.m.slice(S.RX_buf,S.TX_buf).every(v=>v===0),'entire RX cleared');
 ok(u.m[S.TX_buf+271]===0x5a,'TX end is untouched');
}
console.log({checks});
