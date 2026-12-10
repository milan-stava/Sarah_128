// Actual bank-6 arithmetic/formatting, only screen output is intercepted.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
let output='',checks=0,draws=[];
const u=makeCpu([],fs.readFileSync('WifiBios21_MB_EL.cod'),S,{image:blocks[3],hook(pc,r){
 if(pc===S.PRINT||pc===S.PRINTHL){let text='';for(let q=r.de;r.m[q];q++)text+=String.fromCharCode(r.m[q]);draws.push({at:r.hl,text});let p=r.de;while(r.m[p])output+=String.fromCharCode(r.m[p++]);return {ret:true};}
}});u.m.set(blocks[5],0xc000);
const put=(p,n)=>{for(let i=0;i<4;i++){u.m[p+i]=n&255;n=Math.floor(n/256);}};
const ok=(v,s)=>{assert(v,s);checks++;};
let seed=123456;
for(let i=0;i<600;i++){
 seed=(Math.imul(seed,1664525)+1013904223)>>>0;let n=seed;
 seed=(Math.imul(seed,1664525)+1013904223)>>>0;let d=seed;
 if(i<6)[n,d]=[[0,0],[0,1],[1,1],[4294967294,4294967295],[4294967295,1],[1,4294967295]][i];
 put(0xb800,n);put(0xb804,d);
 const r=u.call(S.transfer_percent,{hl:0xb800,de:0xb804});
 const expected=d===0?0:Math.min(100,Number(BigInt(n)*100n/BigInt(d)));
 ok(r.a===expected,`${n}/${d}: ${r.a} != ${expected}`);
}
function show({done=0,files=11,completed=0,total=256000,len=20000,rest=9766,sizes=true,final=false}={}){
 put(S.batch_done,done);put(S.batch_total,total);put(S.blen,len);put(S.rest_len,rest);
 u.m[S.batch_files]=files;u.m[S.batch_files+1]=0;
 u.m[S.batch_done_files]=completed;u.m[S.batch_done_files+1]=0;
 u.m[S.batch_sizes]=Number(sizes);output='';u.call(final?S.batch_finish:S.batch_progress);return output.trim();
}
ok(show()==='Batch: 1/11 10234/256000 3%','first partial buffer');
ok(show({done:100000,completed:3})==='Batch: 4/11 110234/256000 43%','completed bytes plus current buffer');
ok(show({sizes:false})==='Batch: 1/11','NLST no totals');
ok(show({done:256000,completed:11,final:true})==='Batch: 11/11 256000/256000 100%','final no double counting');
ok(show({len:256000,rest:0})==='Batch: 1/11 256000/256000 99%','no 100 before success');
ok(show({done:100000,completed:3,final:true})==='Batch: 3/11 100000/256000 39%','abort counts only completed files');
ok(show({done:0,completed:11,total:0,final:true})==='Batch: 11/11 0/0 100%','all empty files completed');
for(const [valid,rank,total,marked] of [[1,1,11,10],[1,65535,65535,65535],[0,0,0,3],[0,0,0,0],[1,0,0,0]]){
 u.m[S.find_result_valid]=valid;put(S.find_result_rank,rank);put(S.find_result_total,total);put(S.mark_counter,marked);
 // The adjacent search words must be set separately after the 32-bit writes.
 u.m[S.find_result_rank]=rank&255;u.m[S.find_result_rank+1]=rank>>8;
 u.m[S.find_result_total]=total&255;u.m[S.find_result_total+1]=total>>8;
 u.m[S.batch_active]=0;draws=[];u.call(S.find_status_bank);
 const found=draws.find(x=>x.text.startsWith('Found ')),mark=draws.find(x=>x.text.startsWith('Marked '));
 ok(mark.text==='Marked '+marked&&mark.at+mark.text.length===S.txt_adr_edit_zone1+64,'Marked total right-aligned');
 ok(valid?found.text===`Found ${rank}/${total}`&&found.at+found.text.length===S.txt_adr_edit_zone1+50:!found,'independent Found right-aligned or hidden');
 ok(u.m.slice(0x5ad0,0x5ad9).every(x=>x===(valid?3:7))&&u.m.slice(0x5ad9,0x5ae0).every(x=>x===(marked?2:7)),'highlight only active Found/nonzero Marked');
}
u.m[S.batch_active]=1;draws=[];u.call(S.find_status_bank);ok(draws.length===0,'batch progress has priority');
console.log({dos:esx?'ESX':'BSD',checks});
