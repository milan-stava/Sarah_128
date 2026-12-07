// Real fdf_loop: buffer boundaries must flush before a zero-byte UART request.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod');
const put=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;},get=(m,p)=>m[p]|m[p+1]<<8;
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
for(const size of [56,16384,16385,32768,40000])for(const chunk of [512,1460,2048]){
 let received=0,saved=0,inBuffer=0;const writes=[];
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.KEYSCAN)return {ret:true,a:0};
  if(pc===S.data_available_in_module_file)return {ret:true,hl:Math.min(chunk,size-received),z:false,carry:false};
  if(pc===S.fdf_sub1){ok(r.bc>0,'never issue CIPRECVDATA with zero length');received+=r.bc;inBuffer+=r.bc;ok(inBuffer<=16384,'receive stays within disk buffer');return {ret:true};}
  if(pc===S.bsdos){const n=r.de*65536+r.hl-r.bc;return {ret:true,hl:n&65535,de:n>>>16};}
  if(pc===S.save_into_file){ok(inBuffer>0,'write a nonempty buffer');saved+=inBuffer;writes.push(inBuffer);inBuffer=0;return {ret:true};}
 }});
 put(u.m,S.disk_buf_len,16384);put(u.m,S.rest_len,size);put(u.m,S.rest_len+2,0);
 while(get(u.m,S.rest_len)){u.call(S.fdf_loop);ok(writes.length<=Math.ceil(size/16384),'bounded disk writes');}
 ok(received===size&&saved===size,'all received data flushed');
 ok(writes.length===Math.ceil(size/16384),'exact number of writes');
}
console.log({dos:esx?'ESX':'BSD',checks});