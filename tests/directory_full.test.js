// Actual full-buffer exit, bank-6 cleanup and FTP ABOR/NOOP handshake.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tap=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tap.length;){const n=tap.readUInt16LE(p);blocks.push(tap.subarray(p+3,p+n+1));p+=n+2;}
const word=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
const string=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
let checks=0;
for(const entry of ['dr5_all','dr_item_loop','dr4','dr_dir_full'])for(const tail of ['', '\0\r\nOK\r\nERROR\r\n', 'x'.repeat(2047)])for(const codes of [[426,226],[226,225]]){
 let u,active=7,pending='',outgoing='',wire=[],displayed=false,closed=false;
 const stop={},banks=Array.from({length:8},()=>new Uint8Array(16384));
 banks[6].set(blocks[5]);banks[7].fill(0x5a);
 const feed=s=>u.rx.push(...Buffer.from(s));
 u=makeCpu([],fs.readFileSync('WifiBios21_MB_EL.cod'),S,{image:blocks[3],hook(pc,r){
  // The model relocates BIOS to E000, which our bank mapping replaces.
  if(pc===r.biosRx){assert(u.rx.length,'unexpected UART read');return {ret:true,a:u.rx.shift(),z:false};}
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
  if(pc===S.set_3_5mhz||pc===S.print_ftp_message)return {ret:true};
  if(pc===S.error_handler)throw Error('error '+(r.bc&255));
  if(pc===S.dr6){displayed=true;throw stop;}
  if(pc===S.send_string){
   assert.equal(u.rx.length,0,'consume binary tail and terminal BEFORE next TX');checks++;
   outgoing+=string(r.m,r.hl);
   if(!outgoing.endsWith('\r\n'))return {ret:true,z:true};
   const cmd=outgoing;outgoing='';wire.push(cmd);
   if(cmd==='AT+CIPSEND=0,6\r\n')feed('OK\r\n>');
   else if(cmd==='ABOR\r\n'){pending+=codes.map(c=>c+' reply\r\n').join('');feed('SEND OK\r\n');}
   else if(cmd==='NOOP\r\n'){pending+='200 NOOP\r\n';feed('SEND OK\r\n');}
   else if(cmd==='AT+CIPRECVLEN?\r\n')feed('+CIPRECVLEN:'+pending.length+',0,0,0,0\r\nOK\r\n');
   else if(cmd==='AT+CIPRECVDATA=0,128\r\n'){const part=pending.slice(0,3);pending=pending.slice(3);feed('+CIPRECVDATA,'+part.length+':'+part+'\r\nOK\r\n');}
   else if(cmd==='AT+CIPCLOSE=1\r\n'){closed=true;feed('1,CLOSED\r\nOK\r\n');}
   else if(cmd==='AT+CIPRECVMODE=0\r\n'){assert(closed);feed('OK\r\n');}
   else throw Error('unexpected command '+JSON.stringify(cmd));
   return {ret:true,z:true};
  }
 }});
 u.m.set(banks[7],0xc000);u.m[S.PAGE128_STATE]=23;
 word(u.m,S.fdp_pointer,S.ftp_dir_page+4);
 const item=entry==='dr_item_loop'?0xffff:0xfff0;
 word(u.m,S.item_addr,item);word(u.m,S.item_addr_page,S.ftp_dir_page+4);
 u.m[S.dr_reply_pending]=1;u.m[S.recvmode]=49;u.m[S.flag1]|=64;
 feed((entry==='dr4'?'\r\n':'')+tail+'\r\nOK\r\n');
 try{u.call(S[entry],{hl:0xffff,a:88,de:tail.length+(entry==='dr5_all'?1:entry==='dr4'?2:0)});}catch(e){if(e!==stop)throw e;}
 assert(displayed);assert.equal(active,7);assert.equal(u.m[S.transfer_flag],3);
 assert.equal(u.m[item],0);if(item<65535)assert.equal(u.m[item+1],0);
 assert(u.m.slice(0xc000,item).every(v=>v===0x5a),'previous complete items unchanged');
 assert.equal(u.rx.length,0);assert.equal(pending,'');assert.equal(u.m[S.ftp_control_left],0);
 assert.equal(u.m[S.dr_reply_pending],0);
 assert.equal(wire.filter(s=>s==='ABOR\r\n').length,1);
 assert.equal(wire.filter(s=>s==='NOOP\r\n').length,1);
 assert.equal(wire.filter(s=>s==='AT+CIPCLOSE=1\r\n').length,1);
 checks+=12;
}
console.log({checks});
