// Bounded 512-byte RX FIFO. Whole response may arrive while the CPU is busy.
// Models wire/BIOS delivery, executes actual request builder and AT parser.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const S={};for(const m of fs.readFileSync('build/next.sym','utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const image=fs.readFileSync('build/next-main.bin');
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
const readstr=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
function fixture(legacy=false){
 let fifo=[],overflow=false,command='',offset=0,peak=0,requests=[];
 const source=Buffer.from(('file.tap\r\nOK\r\nERROR\r\n+CIPRECVDATA,4:xx\0').repeat(70),'binary');
 const u=makeCpu([],[],S,{image,onIn:p=>{ok(p===0x253b,'CPU speed read uses Next');return 0x33;},onOut:(p,a)=>ok(p===0x243b&&a===7,'CPU speed select '+p.toString(16)+' value '+a),hook(pc,r){
  if(pc===S.error_handler)throw Object.assign(new Error('firmware error '+(r.bc&255)),{code:r.bc&255});
  if(pc===S.rece_byte){
   if(!fifo.length)throw Object.assign(new Error('RX starved'),{starved:true});
   const a=fifo.shift(),carry=overflow;overflow=false;
   return {ret:true,a,z:false,carry};
  }
  if(pc===S.send_string){
   command+=readstr(r.m,r.hl);
   if(command.endsWith('\r\n')){
    const n=Number(/^AT\+CIPRECVDATA=1,(\d+)\r\n$/.exec(command)?.[1]);
    ok(n>0&&n<=source.length-offset,'valid request');requests.push(n);
    const response=Buffer.concat([Buffer.from('+CIPRECVDATA,'+n+':'),source.subarray(offset,offset+n),Buffer.from('\r\nOK\r\n')]);
    offset+=n;command='';fifo=Array.from(response.subarray(0,512));overflow=response.length>512;peak=Math.max(peak,response.length);
   }
   return {ret:true,z:true};
  }
 }});
 if(legacy){
  // Recreate old port: 2048-byte request, no overflow branch after BIOS read.
  ok(u.m[S.dam_available]===0x11,'limit immediate operand');
  u.m[S.dam_available+1]=0;u.m[S.dam_available+2]=8;
  const start=S['ftp_read_byte.wait'];
  ok(u.m[start]===0x37&&u.m[start+1]===0xcd&&u.m[start+4]===0xda,'overflow branch follows actual BIOS call');
  u.m.fill(0,start+4,start+7);
 }
 function receive(){const out=[];
  while(offset<source.length){
   const count=u.call(S.dam_available,{hl:source.length-offset}).hl;
   u.call(S.ask_for_data_in_passive_mode,{bc:count});
   for(let i=0;i<count;i++)out.push(u.call(S.ftp_read_byte).a);
   ok(!u.call(S.ftp_wait_terminal).carry,'terminal consumed outside binary payload');
  }
  return Buffer.from(out);
 }
 return {u,source,receive,requests,get peak(){return peak;}};
}
{
 const f=fixture(true);let failed=false;
 try{f.receive();}catch(e){if(!e.starved)throw e;failed=true;}
 ok(failed&&f.requests[0]===2048&&f.peak>512,'old request loses bytes in bounded FIFO and cannot finish');
}
{
 const f=fixture();const received=f.receive();
 ok(received.equals(f.source),'all chunks including binary AT-looking text arrive unchanged');
 ok(f.requests.length>8&&f.requests.every(n=>n<=256)&&f.peak<512,'all data requests leave FIFO room for AT framing');
 for(const n of [0,1,128,255,256,257,511,2048,65535]){
  const r=f.u.call(S.dam_available,{hl:n});ok(r.hl===Math.min(n,256),'available length capped without rounding');
 }
}
// Overflow is fatal immediately, whether the status also reports a byte or not.
for(const z of [false,true]){
 let error;const u=makeCpu([],[],S,{image,onIn:()=>0x33,onOut(){},hook(pc,r){
  if(pc===S.rece_byte)return {ret:true,a:0,z,carry:true};
  if(pc===S.error_handler){error=r.bc&255;throw error;}
 }});
 try{u.call(S.ftp_read_byte);}catch(e){if(e!==52)throw e;}
 ok(error===52,'RX overrun reported before timeout');
}
console.log({checks});
