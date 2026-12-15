const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const S={};for(const m of fs.readFileSync('build/next.sym','utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const image=fs.readFileSync('build/next-main.bin'),bank6=fs.readFileSync('build/next-bank6.bin');
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;},stop={};
const str=(m,p)=>{let s='';for(let n=0;n<273;n++){if(!m[p])return s;s+=String.fromCharCode(m[p++]);}throw Error('unterminated name');};
for(const name of ['a','hello world.tap','many.dots.in.the.name.Z80',...Array.from({length:251},(_,n)=>'x'.repeat(n+1)+'.tap')]){
 for(const collisions of [0,1,3]){
  let probes=[],opened=false;const u=makeCpu([],[],S,{image,hook(pc,r){
   if(pc===S.PAGE128){r.m.set(bank6,0xc000);return {ret:true};}
   if(pc===8){const service=r.m[r.stack[r.stack.length-1]++];
    if(service===S.F_STAT){probes.push(str(r.m,r.ix));return {ret:true,carry:probes.length>collisions,a:5};}
    ok(service===S.F_OPEN,'only stat and create');
    const expected=collisions?String(collisions).padStart(5,'0')+'_'+name.slice(-249):name;
    ok(str(r.m,r.ix)===expected,'collision-safe full filename');opened=true;throw stop;
   }
   if(pc===S.error_handler)throw Error('unexpected disk error');
  }});
  u.m.set(bank6,0xc000);u.m.fill(0,S.INPBUFF,S.INPBUFF+256);u.m.set(Buffer.from(name),S.INPBUFF);
  u.m[S.exp_name+256]=0xa5;u.call(S.next_local_name_bank);
  ok(str(u.m,S.exp_name)===name,'prepare keeps spaces, dots, full name');
  try{u.call(S.save_file_head);}catch(e){if(e!==stop)throw e;}
  ok(opened&&probes.length===collisions+1,'probe every candidate before create');
  ok(u.m[S.exp_name+256]===0xa5,'LFN stays inside 256-byte buffer');
  ok(str(u.m,S.INPBUFF)===name,'remote filename unaffected by local collision');
 }
}
// Non-ENOENT stat errors must not be followed by a destructive F_OPEN.
for(const error of [6,8,11,12]){
 let caught=false;const u=makeCpu([],[],S,{image,hook(pc,r){
  if(pc===8){ok(r.m[r.stack[r.stack.length-1]++]===S.F_STAT,'no open on stat error');return {ret:true,carry:true,a:error};}
  if(pc===S.error_handler){caught=true;throw stop;}
 }});u.m.set(bank6,0xc000);u.m.set(Buffer.from('test.tap\0'),S.exp_name);
 try{u.call(S.next_unique_name_bank);}catch(e){if(e!==stop)throw e;}ok(caught,'disk error reported');
}
// Max-length RETR command cannot overwrite the following keyboard code/data.
{
 let sent=false;const u=makeCpu([],[],S,{image,hook(pc,r){
  if(pc===S.send_string){if(r.hl===S.TX_buf){ok(str(r.m,r.hl)==='RETR '+'n'.repeat(255)+'\r\n','full FTP command');sent=true;throw stop;}return {ret:true,z:true};}
  if(pc===S.check_module_answer)return {ret:true,carry:false};
 }});u.m.fill(110,S.INPBUFF,S.INPBUFF+255);u.m[S.INPBUFF+255]=0;
 try{u.call(S.send_ftp_command_in_passive_mode,{hl:S.ftp_retr,carry:true});}catch(e){if(e!==stop)throw e;}
 ok(sent&&u.m[S.TX_buf+272]===110,'TX guard untouched');
}
console.log({checks});
