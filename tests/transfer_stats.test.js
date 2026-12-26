// Actual bank-6 arithmetic/formatting, only screen output is intercepted.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',next=process.argv[2]==='next',S={};
for(const m of fs.readFileSync(next?'build/next.sym':esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v(?:[01]|next)\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
if(next){blocks[3]=fs.readFileSync('build/next-main.bin');blocks[5]=fs.readFileSync('build/next-bank6.bin');}
let output='',checks=0,draws=[];
const u=makeCpu([],biosData(),S,{image:blocks[3],hook(pc,r){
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
 u.m[S.batch_active]=1;
 put(S.batch_done,done);put(S.batch_total,total);put(S.blen,len);put(S.rest_len,rest);
 u.m[S.batch_files]=files;u.m[S.batch_files+1]=0;
 u.m[S.batch_done_files]=completed;u.m[S.batch_done_files+1]=0;
 u.m[S.transfer_flag]=final?0:2;
 u.m[S.batch_sizes]=Number(sizes);output='';u.call(final?S.batch_finish:S.batch_progress);return output.trim();
}
ok(show()==='Batch: 1/11 10234/256000 3%','first partial buffer');
ok(show({done:100000,completed:3})==='Batch: 4/11 110234/256000 43%','completed bytes plus current buffer');
ok(show({sizes:false})==='Batch: 1/11','NLST no totals');
ok(show({done:256000,completed:11,final:true})==='Batch: 11/11 256000/256000 100%','final no double counting');
ok(show({len:256000,rest:0})==='Batch: 1/11 256000/256000 99%','no 100 before success');
ok(show({done:100000,completed:3,final:true})==='Batch: 3/11 100000/256000 39%','abort counts only completed files');
ok(show({done:0,completed:11,total:0,final:true})==='Batch: 11/11 0/0 100%','all empty files completed');
for(const [len,rest,expected] of [[100,100,0],[100,50,50],[100,0,99],[0,0,0],[0xffffffff,0x80000000,49]]){
 u.m[S.batch_active]=0;
 put(S.blen,len);put(S.rest_len,rest);output='';
 u.call(S.download_progress);
 ok(output.trim()===`Batch: 1/1 ${len-rest}/${len} ${expected}%`, 'single download: '+output);
}
output='';u.m[S.transfer_flag]=0;u.call(S.batch_finish);
ok(output.trim()==='Batch: 1/1 4294967295/4294967295 100%','confirmed single download');
u.m[S.batch_active]=0;put(S.blen,256000);put(S.rest_len,256000);
u.call(S.download_progress);
put(S.rest_len,245766);output='';u.call(S.download_progress);
ok(output.trim()==='Batch: 1/1 10234/256000 3%','second buffer uses the same total');
output='';u.m[S.transfer_flag]=1;u.call(S.batch_finish);
ok(output.trim()==='Batch: 0/1 0/256000 0%','aborted single file is not counted');
for(const active of [0,1]){
 u.m[S.batch_active]=active;u.m.fill(3,0x5ad0,0x5ad9);u.m.fill(2,0x5ad9,0x5ae0);
 u.m[0x5aff]=47;output='';u.call(S.batch_progress);
 ok(u.m.slice(0x5ad0,0x5ae0).every(v=>v===7),'progress replaces Found/Marked colours with white');
 ok(u.m[0x5aff]===47,'progress preserves cyan indicator');
 if(!active)ok(output==='','single file/upload does not invent a batch counter');
}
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
// Every dialog shares this real cleanup; retain counters and restore paging.
for(const original of [0,3,6])for(const valid of [0,1])for(const batch of [0,1]){
 const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(blocks[5]);
 banks[6][S.find_result_valid-0xc000]=1;banks[6][S.find_result_rank-0xc000]=1;banks[6][S.find_result_total-0xc000]=11;
 let active=original,texts=[];
 const c=makeCpu([],biosData(),S,{image:blocks[3],hook(pc,r){
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
  if(pc===S.PRINTHL||pc===S.PRINT){let t='';for(let p=r.de;r.m[p];p++)t+=String.fromCharCode(r.m[p]);texts.push(t);return {ret:true};}
 }});
 c.m.set(banks[original],0xc000);c.m[S.PAGE128_STATE]=16+original;c.m[S.flag_dir]=valid;c.m[S.batch_active]=batch;c.m[S.mark_counter]=10;c.m[S.mark_counter+1]=0;
 const result=c.call(S.clear_edit_zone);
 ok(result.a===0&&result.z&&active===original,'dialog cleanup preserves return flags and mapped bank');
 ok(valid&&!batch?texts.includes('Found 1/11')&&texts.includes('Marked 10'):texts.length===0,'dialog cleanup restores counters only with valid directory and no transfer');
 if(valid&&!batch)ok(c.m.slice(0x5ad0,0x5ad9).every(v=>v===3)&&c.m.slice(0x5ad9,0x5ae0).every(v=>v===2),'restored counters retain magenta/red');
}
function biosData(){return next?[]:fs.readFileSync('WifiBios21_MB_EL.cod');}
for(const length of [0,5,10,15]){
 for(const p of [S.var_name,S.host_url,S.var_user]){
  u.m.fill(65,p,p+length);
  u.m[p+length]=0;
 }
 u.call(S.menu_value_colours);
 for(const [row,labels] of [[0x5a20,[[0,5],[8+length,6]]],[0x5a40,[[0,5],[8+length,5],[16+2*length,5]]]]){
  const expected=Array(32).fill(7);
  for(const [start,count] of labels){
   for(let i=start;i<start+count;i++)expected[i>>1]=4;
  }
  ok(expected.every((colour,i)=>u.m[row+i]===colour),'profile labels and values '+length);
 }
}
console.log({dos:next?'NEXT':esx?'ESX':'BSD',checks});
