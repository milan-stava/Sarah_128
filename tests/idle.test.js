// Assembled bank-6 editor. Filesystem transaction is exercised separately below.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tap=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tap.length;){const n=tap.readUInt16LE(p);blocks.push(tap.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod'),str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
const put=(m,p,s)=>m.set(Buffer.from(s+'\0'),p),word=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
let checks=0;
const ok=(v,msg)=>{assert(v,msg);checks++;},stop={};
// Real unsolicited +IPD/421 parser and recovery dispatch. The status query and
// successful login are modeled; the bottom return must be explicitly installed.
for(const auto of [true,false]){
 let entered=false,idle=false,login=0,status=0;
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.error_handler_loop)entered=true;
  if(pc===S.get_status_ftp){status++;ok(r.stack.at(-2)===S.key_loop,'recovery installs key_loop below status CALL');return {ret:true,a:52,z:false};}
  if(pc===S.auto_login){login++;ok(r.stack.at(-1)===S.key_loop,'login RET targets keyboard, not stale FTP code');return {ret:true};}
  if(pc===S.print_ftp_message){ok(r.stack.at(-2)===421,'421 was temporarily pushed above printer return');return {ret:true};}
  if(pc===S.key_loop){idle=true;throw stop;}
 }});
 u.m[S.flag1]=16|32|64|(auto?0:2);const reply='421 Idle timeout\r\n';
 u.rx.push(...Buffer.from('+IPD,0,'+reply.length+':'+reply));
 try{u.call(S.kl6);}catch(e){if(e!==stop)throw e;}
 ok(entered&&idle&&status===1,'421 returns safely to idle');ok(login===(auto?1:0),'A option respected');
}
// Thousands of ordinary idle iterations, including periodic successful NOOPs.
// Observe actual stack depth at the keyboard; no accumulation is allowed.
{
 let loops=0,depth,noop=0;const u=makeCpu([],bios,S,{image:blocks[3],onIn:()=>1,onOut:()=>{},hook(pc,r){
  if(pc===S.KEYSCAN){if(depth===undefined)depth=r.stack.length;ok(r.stack.length===depth,'stable idle stack');
   if(++loops===2001)throw stop;word(r.m,S.noop_timer+1,1);r.m[S.flag1+24]=0;return {ret:true,a:0};}
  if(pc===S.PAGE128){r.m[S.PAGE128_STATE]=(r.a&7)|16;return {ret:true,a:(r.a&7)|16};}
  if(pc===S.send_noop){noop++;return {ret:true,carry:false};}
  if(pc===r.biosRx)return {ret:true,z:true};
 }});
 // BSD keyboard wrapper itself is covered separately; run its real CALL/RET
 // here by routing its bank entry to KEYSCAN, keeping the loop-depth probe.
 if(S.tap_options_keyboard_bank){u.m.set(blocks[5],0xc000);u.m[S.tap_options_keyboard_bank]=0xc3;word(u.m,S.tap_options_keyboard_bank+1,S.KEYSCAN);}
 u.m[S.flag1]=32;u.m[S.PAGE128_STATE]=16;
 try{u.call(S.key_loop);}catch(e){if(e!==stop)throw e;}
 ok(loops===2001&&noop===2000,'2000 keepalive cycles complete');
}
// Real NOOP construction, prompt/SEND OK and FTP reply parsing through BIOS.
{
 let loops=0,depth,command='',noops=0,u;
 u=makeCpu([],bios,S,{image:blocks[3],onIn:()=>1,onOut:()=>{},hook(pc,r){
  if(pc===S.KEYSCAN){if(depth===undefined)depth=r.stack.length;ok(r.stack.length===depth,'real NOOP stack balanced');
   if(++loops===51)throw stop;word(r.m,S.noop_timer+1,1);r.m[S.flag1+24]=0;return {ret:true,a:0};}
  if(pc===S.PAGE128){r.m[S.PAGE128_STATE]=(r.a&7)|16;return {ret:true,a:(r.a&7)|16};}
  if(pc===S.clear_edit_zone||pc===S.print_ftp_message)return {ret:true};
  if(pc===S.error_handler)throw Error('idle transport error '+(r.bc&255));
  if(pc===S.send_string){command+=str(r.m,r.hl);if(command.endsWith('\r\n')){
   if(command==='AT+CIPSEND=0,6\r\n')u.rx.push(...Buffer.from('> '));
   else if(command==='NOOP\r\n'){noops++;const reply='200 Still here\r\n';u.rx.push(...Buffer.from('SEND OK\r\n+IPD,0,'+reply.length+':'+reply));}
   else throw Error('unexpected command '+command);command='';
  }return {ret:true,z:true};}
 }});
 if(S.tap_options_keyboard_bank){u.m.set(blocks[5],0xc000);u.m[S.tap_options_keyboard_bank]=0xc3;word(u.m,S.tap_options_keyboard_bank+1,S.KEYSCAN);}
 u.m[S.flag1]=32;u.m[S.PAGE128_STATE]=16;
 try{u.call(S.key_loop);}catch(e){if(e!==stop)throw e;}
 ok(noops===50,'50 actual NOOP round trips');
}
console.log({dos:esx?'ESX':'BSD',checks});
