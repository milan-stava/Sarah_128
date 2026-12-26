// Assembled bank-6 editor. Filesystem transaction is exercised separately below.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tap=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tap.length;){const n=tap.readUInt16LE(p);blocks.push(tap.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod'),str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
const put=(m,p,s)=>m.set(Buffer.from(s+'\0'),p),word=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
const get=(m,p)=>m[p]|m[p+1]<<8,pages=[0,1,3,7];
let checks=0;
const ok=(v,msg)=>{assert(v,msg);checks++;};
function fixture(entries,{nlst=false,full=false}={}){
 const bytes=[],starts=[];
 for(const [i,e] of [{name:'..',dir:true},...entries].entries()){
  starts.push(bytes.length);
  const text=i===0?'..':nlst?e.name:(e.dir?'D':' ')+' 0 Jan 01 12:34 '+e.name;
  const n=text.length+1;bytes.push(n&255,n>>8,e.mark?1:0,...Buffer.from(text),n&255,n>>8);
 }
 bytes.push(0,0);assert(bytes.length<=65536);
 const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(blocks[5]);
 bytes.forEach((v,i)=>banks[pages[i>>14]][i&16383]=v);
 let active=6,cpu,edit='*.tap',cancel=false,edited=false,notices=[],printed=[];
 cpu=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S["filter_apply_bank.done"]){ok(r.m[23295]===55,"yellow indicator throughout scan");}
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
  if(pc===S.print_ez1){notices.push(str(r.m,r.de));return {ret:true};}
  if(pc===S.PRINTHL||pc===S.PRINT){printed.push(str(r.m,r.de));return {ret:true};}
  if(pc===S.input_line_edit){put(r.m,S.INPBUFF,edit);return {ret:true,hl:S.INPBUFF,bc:edit.length,z:!edit};}
  if(pc===S.input_line_edit_limit){edited=true;ok([...r.m.slice(0x5ac0,0x5ad0),...r.m.slice(0x5ae0,0x5aff)].every(v=>v===((r.bc&255)===63?3:6)),"FIND magenta, filter/J yellow");ok(r.m.slice(0x5ad0,0x5ad9).every(v=>v===3)&&r.m.slice(0x5ad9,0x5ae0).every(v=>v===2),"Found/Marked colours survive editor");put(r.m,S.INPBUFF,edit);return {ret:true,a:cancel?4:edit.charCodeAt(edit.length-1)||0,z:cancel||!edit,hl:S.INPBUFF,bc:edit.length};}
  if([S.clear_edit_zone,S.akey1,S.PRINTHL,S.PRINT,S.print_page,S.draw_cursor,S.prn_mark_items].includes(pc))return {ret:true};
 }});
 cpu.m.set(banks[6],0xc000);cpu.m[S.PAGE128_STATE]=22;cpu.m.fill(3,0x5ad0,0x5ad9);cpu.m.fill(2,0x5ad9,0x5ae0);cpu.m[S.flag_dir]=1|(nlst?8:0)|(full?2:0);
 const map=n=>cpu.call(S.PAGE128,{a:n});
 function ptr(n){const off=starts[n];word(cpu.m,S.cur_item_addr,0xc000+(off&16383));word(cpu.m,S.cur_item_addr_page,S.ftp_dir_page+1+(off>>14));}
 function index(){const off=(get(cpu.m,S.cur_item_addr_page)-S.ftp_dir_page-1)*16384+get(cpu.m,S.cur_item_addr)-0xc000;return starts.indexOf(off);}
 function apply(mask,type=0){map(6);put(cpu.m,S.filter_mask,mask);cpu.m[S.filter_type]=type;cpu.call(S.filter_apply_bank);ok(active===6,'apply returns bank6');ok(cpu.m[23295]===7,'indicator cleared after scan');}
 function attrs(){map(6);return starts.map(off=>banks[pages[(off+2)>>14]][(off+2)&16383]);}
 function walk(back=false){ptr(back?starts.length-1:0);const out=[index()];for(let n=0;n<starts.length+1;n++){const r=cpu.call(back?S.item_sub:S.item_add,{bc:S.cur_item_addr,de:S.cur_item_addr_page});if(r.z)return out;out.push(index());}throw Error('walk loops');}
 return {cpu,banks,starts,map,ptr,index,apply,attrs,walk,notices,printed,input(v){edit=v;},edit(v,c=false){edit=v;cancel=c;edited=false;map(6);cpu.m.fill(3,0x5ad0,0x5ad9);cpu.m.fill(2,0x5ad9,0x5ae0);const r=cpu.call(S.filter_edit_bank,{a:10});ok(!edited||[...cpu.m.slice(0x5ac0,0x5ad0),...cpu.m.slice(0x5ae0,0x5aff)].every(v=>v===6),"filter stays yellow until outer dialog close (close mocked here)");ok(cpu.m.slice(0x5ad0,0x5ad9).every(v=>v===3)&&cpu.m.slice(0x5ad9,0x5ae0).every(v=>v===2),"Found/Marked colours survive closing editor");return r;}};
}
const entries=[{name:'Games',dir:true,mark:true},{name:'Sara.TAP',mark:true},{name:'demo.tap'},{name:'readme.txt',mark:true},{name:'empty.tap',dir:true}];
{
 const f=fixture(entries);f.apply('*.tap');ok(JSON.stringify(f.walk())==='[0,2,3,5]','filtered forward');
 ok(JSON.stringify(f.walk(true))==='[5,3,2,0]','filtered backward');
 ok(get(f.cpu.m,S.item_file_count)===2&&get(f.cpu.m,S.dir_counter)===1,'visible counts');
 ok(get(f.cpu.m,S.mark_counter)===1,'only visible marks count');
 ok((f.attrs()[1]&3)===2&&(f.attrs()[4]&3)===2,'hidden marks cleared');
 f.apply('*.tap',2);ok(JSON.stringify(f.walk())==='[0,2,3]','files only');
 f.apply('',1);ok(JSON.stringify(f.walk())==='[0,1,5]','directories only');
 f.apply('nothing');ok(JSON.stringify(f.walk())==='[0]','zero matches retains parent');
 f.apply('');ok(JSON.stringify(f.walk())==='[0,1,2,3,4,5]','off restores all');
 ok(get(f.cpu.m,S.item_file_count)===3&&get(f.cpu.m,S.dir_counter)===2,'full counts restored');
}
// Match oracle, including backtracking, empty suffix and case conversion.
for(const mask of ['*','*.tap','?ara.*','*a*p','a*b*c','**x**','*?*?','*.','no','*LONG*END']){
 const names=['Sara.TAP','demo.tap','abc','axbyc','abbbc','x','xx','a.','LONG'+ 'x'.repeat(130)+'END',''];
 const f=fixture(names.map(name=>({name})));
 f.apply(mask);
 const re=new RegExp('^'+mask.replace(/[.+^${}()|[\]\\]/g,'\\$&').replaceAll('*','.*').replaceAll('?','.')+'$','i');
 const expected=[0,...names.flatMap((n,i)=>re.test(n)?[i+1]:[])];
 ok(JSON.stringify(f.walk())===JSON.stringify(expected),'glob '+mask);
}
{
 const list=Array.from({length:650},(_,i)=>({name:'entry'+i+'x'.repeat(60)+(i%3?'.txt':'.tap'),mark:true,dir:i%7===0}));
 const f=fixture(list);ok(f.starts.at(-1)>49152,'fixture crosses four banks');f.apply('*.tap',2);
 const expected=[0,...list.flatMap((e,i)=>!e.dir&&e.name.endsWith('.tap')?[i+1]:[])];
 ok(JSON.stringify(f.walk())===JSON.stringify(expected),'four-bank filtered traversal');
 // Last physical item is hidden: failed forward walk must preserve last visible.
 f.ptr(expected.at(-1));const r=f.cpu.call(S.item_add,{bc:S.cur_item_addr,de:S.cur_item_addr_page});ok(r.z&&f.index()===expected.at(-1),'hidden tail preserves pointer');
 f.map(6);f.ptr(0);f.cpu.call(S.un_mark_all,{carry:false});
 const attrs=f.attrs();ok(attrs.every((a,i)=>!(a&2)||!(a&1)),'mark all never selects hidden first/tail');
}
{
 const f=fixture(entries);f.apply('*.tap');const r=f.edit('',true);ok(r.bc===0,'cancel');f.map(6);ok(str(f.cpu.m,S.filter_mask)==='*.tap','cancel preserves mask');
 f.ptr(3);f.edit('');ok(f.index()===3,'empty ENTER retains selected physical item');
 ok(JSON.stringify(f.walk())==='[0,1,2,3,4,5]','empty ENTER disables mask');
 f.map(6);f.cpu.call(S.filter_edit_bank,{a:11});ok(JSON.stringify(f.walk())==='[0,1,5]','SS+B dirs');
 f.map(6);f.ptr(5);f.cpu.call(S.filter_edit_bank,{a:11});ok(f.index()===5,'type filter off retains selected directory');
 ok(JSON.stringify(f.walk())==='[0,1,2,3,4,5]','repeat toggles off');
}
{
 const f=fixture(entries,{nlst:true});f.apply('*.tap');ok(JSON.stringify(f.walk())==='[0,2,3,5]','NLST name mask');
 f.map(6);const r=f.cpu.call(S.filter_edit_bank,{a:12});ok(r.bc===0&&f.notices.length===1,'NLST type rejected');
}
{
 const f=fixture(entries);f.apply('*.tap');f.map(6);put(f.cpu.m,S.find_cache,'tap');
 f.cpu.call(S.find_next_bank);ok(f.index()===2,'SS+I first visible match');
 f.map(6);f.cpu.call(S.find_next_bank);ok(f.index()===3,'SS+I next visible match');
 f.map(6);f.ptr(5);f.cpu.call(S.item_position_bank);ok(get(f.cpu.m,S.item_counter)===4,'visible position cache');
 f.map(6);f.input('2');const jump=f.cpu.call(S.jump_item_bank);ok(jump.bc===3,'J visible number bound');
 f.cpu.m[S.wind_curs_item]=1;word(f.cpu.m,S.cursor_w_stadr,0x5900);f.cpu.call(S.restore_dir_view,{bc:jump.bc});ok(f.index()===3,'J skips hidden item');
 f.map(6);f.input('4');ok(f.cpu.call(S.jump_item_bank).bc===0,'J rejects beyond visible count');
}
for(const boundary of [16382,16383,32766,49151]){
 const pad=boundary-7-5-' 0 Jan 01 12:34 '.length;
 const f=fixture([{name:'x'.repeat(pad)},{name:'keep.tap'},{name:'hide.txt'},{name:'last.tap'}]);
 f.apply('*.tap');ok(JSON.stringify(f.walk())==='[0,2,4]','header/attribute cross-bank '+boundary);
 ok(JSON.stringify(f.walk(true))==='[4,2,0]','reverse cross-bank '+boundary);
}
{
 const f=fixture(entries,{full:true});ok(f.edit('*.tap').bc===0,'full LIST rejected without parser');
}
{
 const f=fixture(entries);f.apply('*.tap',2);f.map(6);f.printed.length=0;f.cpu.call(S.filter_status_bank);
 ok(f.printed.join('').trimStart()==='FILTER F: *.tap','persistent mask/type indicator');
 f.apply('');f.map(6);f.printed.length=0;const r=f.cpu.call(S.filter_status_bank);
 ok(r.z&&f.printed.join('')===' '.repeat(32),'inactive filter clears only its left half');
}
{
 const f=fixture([{name:'one.tap'},{name:'two.txt',mark:true},{name:'three.tap'}]);
 f.input('tap');word(f.cpu.m,S.cursor_w_curad,0x5900);word(f.cpu.m,S.cursor_w_stadr,0x5900);f.cpu.m[S.wind_curs_item]=1;f.cpu.m[S.AP_a_page]=8;
 f.cpu.call(S.find_items);
 ok(JSON.stringify(f.attrs())==='[0,5,0,5]','I marks matches with shared selection and FIND origin only');
 ok(get(f.cpu.m,S.mark_counter)===2,'I selects two files');
 f.ptr(1);word(f.cpu.m,S.cursor_w_curad,0x5900);f.cpu.call(S.print_item_attrs);ok(f.cpu.m[0x5900]===3,'FIND selection is magenta');
 f.ptr(1);f.cpu.call(S.mark_item);ok(f.attrs()[1]===0&&get(f.cpu.m,S.mark_counter)===1,'SPACE removes FIND selection and origin');
 f.ptr(1);f.cpu.call(S.mark_item);ok(f.attrs()[1]===1&&get(f.cpu.m,S.mark_counter)===2,'SPACE reselects manually');
 f.ptr(1);word(f.cpu.m,S.cursor_w_curad,0x5900);f.cpu.call(S.print_item_attrs);ok(f.cpu.m[0x5900]===2,'manual selection is red');
 f.ptr(2);f.cpu.call(S.mark_item);ok(get(f.cpu.m,S.mark_counter)===3,'nonmatching manual file joins same selection');
 f.map(6);f.cpu.call(S.find_next_bank);ok(f.index()===3&&get(f.cpu.m,S.mark_counter)===3,'SS+I still follows text matches and keeps all selections');
 f.map(6);ok(get(f.cpu.m,S.find_result_total)===2,'Found independent of Marked');
 f.cpu.call(S.un_mark_all,{carry:false});ok(JSON.stringify(f.attrs())==='[0,1,1,1]','mark all makes every selection manual');
 f.cpu.call(S.un_mark_all,{carry:true});ok(JSON.stringify(f.attrs())==='[0,0,0,0]','unmark all clears origins');
}
console.log({dos:esx?'ESX':'BSD',checks});
