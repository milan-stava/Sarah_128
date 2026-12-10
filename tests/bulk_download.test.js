// Execute bulk iteration and bank-crossing name copy; mock network/disk only.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod'),pages=[0,1,3,7];
const put=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;},get=(m,p)=>m[p]|m[p+1]<<8;
const str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
function run(entries,{failAt=-1,debug=false,nlst=false}={}){
 const raw=[],starts=[],all=[{name:'..',dir:true},...entries];
 for(let i=0;i<all.length;i++){
  const e=all[i],txt=i===0?'..':nlst?e.name:(e.dir?'D':' ')+' '+(e.size??0)+' Jan 01 12:34 '+e.name,n=txt.length+1;
  starts.push(raw.length);raw.push(n&255,n>>8,(e.mark?1:0)|(e.hidden?2:0)|(e.found?4:0),...Buffer.from(txt),n&255,n>>8);
 }
 raw.push(0,0);ok(raw.length<65536,'fixture fits directory banks');
 const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(blocks[5]);raw.forEach((v,i)=>banks[pages[i>>14]][i&16383]=v);
 let active=6,downloads=[],redraws=0,attrs=0,pending=null,refreshes=0;
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=active|16;return {ret:true,a:active|16};}
  if(pc===S.batch_refresh_attrs)pending=[get(r.m,S.cur_item_addr),get(r.m,S.cur_item_addr_page),get(r.m,S.cursor_w_curad)];
  if(pc===S.prn_mark_items&&pending){
   ok(pending.every((v,i)=>v===get(r.m,S[['cur_item_addr','cur_item_addr_page','cursor_w_curad'][i]])),'per-file refresh preserves iterator and cursor');
   const visible=all.map((e,i)=>({e,i})).slice(0,8);
   visible.forEach(({i},row)=>{
    const off=starts[i]+2,bank=pages[off>>14],attr=(bank===active?r.m[0xc000+(off&16383)]:banks[bank][off&16383]),marked=attr&1;
    const cursor=0x5900+row*32===pending[2];
    const color=(marked&&(attr&4)?1:0)|S[cursor?(marked?'mark_cursor':'unmark_cursor'):(marked?'mark_no_cursor':'unmark_no_curs')];
    ok(r.m.slice(0x5900+row*32,0x5920+row*32).every(v=>v===color),'visible marking/cursor updated before next download');
   });
   refreshes++;pending=null;
  }
  if([S.send_type_command_i,S.set_3_5mhz,S.passive_receive_off,S.print_transfer_status,S.prn_mark_items,S.draw_cursor].includes(pc))return {ret:true};
  if(pc===S.directory_retrieve||pc===S.cls_9)throw Error('bulk must not clear/reread directory');
  if(pc===S.print_item_attrs)attrs++;
  if(pc===S.dir_move4){redraws++;return {ret:true};}
  if(pc===S.fdfv1){
   downloads.push(str(r.m,S.INPBUFF));
   const entry=entries.find(e=>e.name===downloads.at(-1));let size=Number(entry.size??0);for(let i=0;i<4;i++){r.m[S.blen+i]=size&255;size=Math.floor(size/256);}
   banks[active].set(r.m.slice(0xc000));active=4;r.m.fill(0x71,0xc000);r.m[S.PAGE128_STATE]=20;
   r.m[S.transfer_flag]=downloads.length-1===failAt?1:0;return {ret:true};
  }
 }});
 u.m.set(banks[6],0xc000);u.m.fill(0xa6,0x4000,0x5800);
 u.m[S.flag1]=32;u.m[S.flag_dir]=1|(nlst?8:0);u.m[S.flag2]=debug?1:0;u.m[S.at_closed]=0;u.m[S.AP_a_page]=8;
 const table=S.ftp_dir_page;u.m[table]=4;pages.forEach((v,i)=>u.m[table+1+i]=v);u.m[table+5]=255;
 const initial=Math.min(3,all.length-1),off=starts[initial];
 put(u.m,S.cur_item_addr,0xc000+(off&16383));put(u.m,S.cur_item_addr_page,table+1+(off>>14));
 put(u.m,S.item_pg_start,0xc000);put(u.m,S.item_pg_start_page,table+1);
 put(u.m,S.cursor_w_curad,0x5900+initial*32);put(u.m,S.cursor_w_stadr,0x5900);u.m[S.wind_curs_item]=initial+1;
 put(u.m,S.mark_counter,entries.filter(e=>e.mark&&!e.hidden).length);
 const original=[get(u.m,S.cur_item_addr),get(u.m,S.cur_item_addr_page),get(u.m,S.cursor_w_curad)];
 u.call(S.ftp_download_file_dir);
 ok(original.every((v,i)=>v===get(u.m,S[['cur_item_addr','cur_item_addr_page','cursor_w_curad'][i]])),'restore original cursor address and bank');
 ok(u.m.slice(0x4000,0x5800).every(v=>v===0xa6),'bitmap VRAM never used as scratch');
 ok(redraws===Number(debug),'only diagnostic TX mode redraws');
 banks[active].set(u.m.slice(0xc000));
 const marks=starts.map(off=>banks[pages[(off+2)>>14]][(off+2)&16383]&1);
 const m=banks[6],i=n=>S[n]-0xc000; const total=(m[i("batch_total")]|m[i("batch_total")+1]<<8|m[i("batch_total")+2]<<16|m[i("batch_total")+3]<<24)>>>0;
 const done=(m[i('batch_done')]|m[i('batch_done')+1]<<8|m[i('batch_done')+2]<<16|m[i('batch_done')+3]<<24)>>>0;
 return {refreshes,done,total,sizes:m[i('batch_sizes')],files:get(m,i('batch_files')),downloads,marks,remaining:get(u.m,S.mark_counter),attrs};
}
const many=Array.from({length:280},(_,i)=>({name:'file'+String(i).padStart(3,'0')+'x'.repeat(150)+'.tap',mark:i%3===0,found:i%3===0&&i%2===0}));
let r=run(many);ok(JSON.stringify(r.downloads)===JSON.stringify(many.filter(e=>e.mark).map(e=>e.name)),'all marked names beyond old2KB buffer, across directory banks');ok(r.remaining===0&&!r.marks.some(Boolean),'success clears selected marks');ok(r.refreshes===r.downloads.length,'refresh after each successful file');
r=run(many,{failAt:2});ok(r.downloads.length===3&&r.remaining===many.filter(e=>e.mark).length-2,'abort stops batch and retains pending marks');ok(r.marks[7]===1,'failed file remains marked');ok(r.refreshes===2,'failed file does not clear screen marking');
const mixed=[{name:'dir',dir:true,mark:true},{name:'hidden.tap',hidden:true},{name:'yes.tap',mark:true},{name:'no.tap'}];
r=run(mixed);ok(JSON.stringify(r.downloads)==='["yes.tap"]'&&r.remaining===1,'directories skipped and remain marked');
r=run([{name:'one.tap',mark:true}],{debug:true});ok(r.downloads.length===1,'diagnostic mode retains correct transfer');
r=run([{name:'first.tap',mark:true},{name:'second.tap',mark:true}],{nlst:true});ok(r.downloads.length===2,'NLST unknown entries supported');
r=run([{name:'large.tap',mark:true,size:123456789},{name:'b.tap',mark:true,size:100000}]);ok(r.sizes===1&&r.total===123556789&&r.done===123556789&&r.files===2,'full 32-bit directory sizes');
r=run([{name:'a.tap',mark:true,size:4294967295},{name:'b.tap',mark:true,size:1}]);ok(r.sizes===0,'sum overflow hides totals');
r=run([{name:'a.tap',mark:true,size:4294967296}]);ok(r.sizes===0,'invalid 32-bit size hides totals');
r=run([{name:'a.tap',mark:true}],{nlst:true});ok(r.sizes===0&&r.files===1,'NLST count only');
r=run([{name:'hidden.tap',hidden:true,mark:true},{name:'visible.tap',mark:true}]);ok(r.downloads.join(',')==='visible.tap'&&r.files===1,'hidden marked first item excluded consistently');
r=run([{name:'found.tap',mark:true,found:true},{name:'manual.tap',mark:true}]);ok(r.downloads.length===2,'D includes FIND and manual selections');
console.log({dos:esx?'ESX':'BSD',checks});