// Execute the assembled tree walker and local DOS adapters. FTP data/list
// delivery and file transfer are modeled at their existing routine boundaries.
const fs=require('fs'),vm=require('vm'),assert=require('assert'),path=require('path').posix;
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const platform=process.argv[2]||'esx',bsd=platform==='bsd',next=platform==='next',S={};
const symFile=next?'build/dot-a2.sym':bsd?'directory-test.sym':'directory-esx-test.sym';
for(const m of fs.readFileSync(symFile,'utf8').matchAll(/^(?:v[01]|vdot)\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
let image,bank6,resident;
if(next){
 const bin=fs.readFileSync('build/sarah');
 resident=bin.subarray(0,8192);image=bin.subarray(8192,32768);bank6=bin.subarray(32768);
}else{
 const tape=fs.readFileSync(bsd?'SARA_BSDOS_LOADER.tap':'SARA_ESX_LOADER.tap'),blocks=[];
 for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
 image=blocks[3];bank6=blocks[5];
}
const bios=fs.readFileSync(next?'WifiBios21_NX.bin':'WifiBios21_MB_EL.cod');
const put=(m,p,s)=>m.set(Buffer.from(s+'\0'),p),str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
const word=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
const source={
 '/SRC':[['ROOT',true],['OTHER.TAP',false],['Second',true]],
 '/SRC/Second':[['E.TAP',false]],
 '/SRC/ROOT':[['A.TAP',false],['Dir1',true],['B.TAP',false],['Empty',true]],
 '/SRC/ROOT/Dir1':[['dir2',true],['C.TAP',false]],
 '/SRC/ROOT/Dir1/dir2':[['D.TAP',false]],
 '/SRC/ROOT/Empty':[]
};
const sizes={'A.TAP':4507,'B.TAP':65537,'C.TAP':2,'D.TAP':123456,'OTHER.TAP':2048,'E.TAP':4096};
const baseTotal=sizes['A.TAP']+sizes['B.TAP']+sizes['C.TAP']+sizes['D.TAP'];
const dword=(m,p)=>m[p]+256*m[p+1]+65536*m[p+2]+16777216*m[p+3];
function run(failure,mark=0,mixed=false){
 const total=baseTotal+(mixed?sizes['OTHER.TAP']+sizes['E.TAP']:0);
 const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
 const pages=[0,1,3,7],downloads=[],statuses=[],created=[],printed=[],clearRows=[];
 const fatDirs=new Set(['/DEST','/DEST/ROOT']),bsdDirs=new Map([[0,{name:'DISK',parent:0}],[1,{name:'ROOT',parent:5}],[2,{name:'EXISTING',parent:5}],[5,{name:'DEST',parent:0}]]);
 let active=6,remote='/SRC',local='/DEST',id=5,originalCursor=7,lists=0,rootLists=0,checkingClear=false;
 function list(m,entries){
  const raw=[];
  for(const [i,[name,dir]] of [['..',true],...entries].entries()){
   const txt=i===0?'..':(dir?'D':' ')+' '+(dir?0:sizes[name]||1)+' Jan 01 12:34 '+name,n=txt.length+1;
   raw.push(n&255,n>>8,0,...Buffer.from(txt),n&255,n>>8);
  }
  raw.push(0,0);for(const p of pages)banks[p].fill(0);
  raw.forEach((v,i)=>banks[pages[i>>14]][i&16383]=v);
  if(pages.includes(active))m.set(banks[active],0xc000);
 }
 function bsdPath(n){const dir=bsdDirs.get(n);assert(dir);return n===5?'/DEST':bsdPath(dir.parent)+'/'+dir.name;}
 const u=makeCpu([],bios,S,{image,hook(pc,r){
  if(pc===S.PAGE128){
   banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);
   r.m[S.PAGE128_STATE]=active|16;return {ret:true,a:active|16};
  }
  if(pc===S.send_ftp_command){
   if(r.hl===S.ftp_pwd){put(r.m,S.RX_buf,'257 "'+remote+'"');return {ret:true,carry:false,hl:257};}
   const dest=r.hl===S.ftp_cdup?path.dirname(remote):path.resolve(remote,str(r.m,S.INPBUFF));
   assert(r.hl===S.ftp_cdup||r.hl===S.ftp_cwd);
   if(!source[dest]||(failure==='cwd'&&dest.endsWith('/Dir1')))return {ret:true,carry:true,hl:550};
   remote=dest;return {ret:true,carry:false,hl:250};
  }
  if(pc===S.directory_retrieve){
   lists++;let entries=source[remote];assert(entries);
   if(remote==='/SRC/ROOT'&&++rootLists===2&&failure==='changed')entries=[['X.TAP',false],...entries];
   list(r.m,entries);r.m[S.flag_dir]=(r.m[S.flag_dir]&0xf5)|1;
   r.m[S.transfer_flag]=(failure==='list'&&remote.endsWith('/Dir1'))?3:0;
   return {ret:true};
  }
  if(pc===S.fdfv1){
   const name=str(r.m,S.INPBUFF),dst=(bsd?bsdPath(id):local)+'/'+name;
   assert(source[remote].some(([n,dir])=>n===name&&!dir),'file belongs to the current remote directory');
   assert(!downloads.includes(dst),'never copy the same destination twice');
   const stats=active===6?r.m:banks[6],offset=active===6?0:0xc000;
   assert.equal(dword(stats,S.batch_total-offset),total,'denominator covers the entire tree');
   assert.equal(dword(stats,S.batch_done-offset),downloads.reduce((n,f)=>n+sizes[path.basename(f)],0));
   if(failure==='file'&&name==='C.TAP'){r.m[S.transfer_flag]=2;return {ret:true};}
   word(r.m,S.blen,sizes[name]&65535);word(r.m,S.blen+2,sizes[name]>>>16);
   downloads.push(dst);r.m[S.transfer_flag]=0;return {ret:true};
  }
  if(pc===S.print_transfer_status){statuses.push(r.m[S.transfer_flag]);return {ret:true};}
  if([S.PRINTHL,S.PRINT].includes(pc)){printed.push(str(r.m,r.de));return {ret:true};}
  if(checkingClear&&pc===S.cls_9_lines){clearRows.push(r.bc>>8);return {ret:true};}
  if(checkingClear&&pc===S.menu_bank_call)return {ret:true};
  if(pc===S.KEYSCAN)return {ret:true,a:failure==='abort'&&downloads.length===1?98:0};
  if(pc===S.akey)return {ret:true,a:failure==='cancel'?1:32};
  if(pc===S.send_type_command_i){r.m.fill(32,S.INPBUFF,S.INPBUFF+255);put(r.m,S.INPBUFF,'I');return {ret:true,carry:false};}
  if([S.set_3_5mhz,S.passive_receive_off].includes(pc))return {ret:true,carry:false};
  if(pc===S.error_handler)throw Error('unexpected fatal error');
  if(bsd&&pc===S.bsdos){
   const ok={ret:true,carry:true};const dir=bsdDirs.get(id);
   switch(r.a){
    case 0x12:return {...ok,de:(id<<8)|3,hl:originalCursor};
    case 0x14:id=r.de&255;return ok;
    case 0x15:originalCursor=r.bc;return ok;
    case 0x18:return {...ok,de:dir?32:0};
    case 0x26:
     assert(!dir,'CREATX must allocate unused directory number');
     bsdDirs.set(id,{name:'NONAME',parent:0,temporary:true});return {...ok,hl:1};
    case 0x16:
     assert(dir&&r.bc===0);r.m.fill(0,r.ix,r.ix+32);r.m[r.ix]=0x80;r.m[r.ix+5]=dir.parent;
     r.m.set(Buffer.from(dir.name.padEnd(26,' ')),r.ix+6);return {...ok,z:false};
    case 0x1a:{
     const name=Buffer.from(r.m.slice(r.hl,r.hl+26)).toString().trimEnd();
     return {...ok,z:[...bsdDirs.values()].some(d=>d.name===name)};
    }
    case 0x1b:
     assert(dir&&dir.temporary&&r.hl===0);
     dir.parent=r.m[r.ix+5];dir.name=Buffer.from(r.m.slice(r.ix+6,r.ix+32)).toString().trimEnd();
     created.push(bsdPath(id));return ok;
    case 0x28:assert(dir&&dir.temporary&&r.bc===1,'delete only newly created placeholder');delete dir.temporary;return ok;
    default:throw Error('Unexpected BS-DOS call '+r.a);
   }
  }
  if(!bsd&&pc===8){
   const service=r.m[r.stack[r.stack.length-1]++],ptr=next?r.hl:r.ix;
   if(service===0x89)return {ret:true,carry:false,a:0x10};
   assert.equal(r.a,0x10);
   if(service===0xa8){put(r.m,ptr,local);return {ret:true,carry:false};}
   const dest=path.resolve(local,str(r.m,ptr));
   if(next&&service===0xac){
    const exists=fatDirs.has(dest)||downloads.includes(dest);
    return {ret:true,carry:!exists,a:exists?0:5};
   }
   if(service===0xaa){
    if(fatDirs.has(dest))return {ret:true,carry:true,a:18};
    fatDirs.add(dest);created.push(dest);return {ret:true,carry:false};
   }
   if(service===0xa9){assert(fatDirs.has(dest),'chdir only to existing dir');local=dest;return {ret:true,carry:false};}
   throw Error('Unexpected FAT call '+service);
  }
 }});
 if(next)u.m.set(resident,0x2000);
 u.m.set(banks[6],0xc000);u.m[S.PAGE128_STATE]=22;
 u.m[S.flag1]=32;u.m[S.flag_dir]=1;u.m[S.filter_enabled]=1;u.m[S.at_closed]=0;
 word(u.m,S.mark_counter,0);
 list(u.m,source['/SRC']);word(u.m,S.cur_item_addr,0xc007);word(u.m,S.cur_item_addr_page,S.ftp_dir_page+1);
 word(u.m,S.item_counter,2);u.m[S.wind_curs_item]=2;
 if(mark){
  banks[0][9]=mark;
  if(mixed){
   let p=7+banks[0][7]+4;
   banks[0][p+2]=5;
   p+=banks[0][p]+4;
   banks[0][p+2]=1;
  }
  word(u.m,S.mark_counter,mixed?3:1);
  word(u.m,S.cur_item_addr,0xc000+7+banks[0][7]+4);
  word(u.m,S.item_counter,3);u.m[S.wind_curs_item]=3;
 }
 u.call(S.ftp_download_file_dir);
 assert.equal(remote,'/SRC');assert.equal(bsd?id:local,bsd?5:'/DEST');
 assert.equal(u.m[S.tree_active],0);assert.equal(u.m[S.filter_enabled],1);
 assert.equal(u.m[S.flag_dir]&0x14,0,'LIST abbreviated remains selected after copying');
 assert.equal(statuses.at(-1),['abort','cancel'].includes(failure)?1:failure?3:0);
 if(failure==='cancel')assert.equal(downloads.length+created.length,0,'cancel before creating any files or directories');
 if(!failure){
  const root=bsd?'/DEST/ROOT_00001':next?'/DEST/00001_ROOT':'/DEST/ROO00001';
  assert.deepEqual(downloads,[root+'/A.TAP',root+'/Dir1/dir2/D.TAP',root+'/Dir1/C.TAP',root+'/B.TAP',...(mixed?['/DEST/OTHER.TAP','/DEST/Second/E.TAP']:[])]);
  assert.deepEqual(created,[root,root+'/Dir1',root+'/Dir1/dir2',root+'/Empty',...(mixed?['/DEST/Second']:[])]);
  assert.equal(lists,mixed?23:mark?19:15);
  assert.equal(dword(u.m,S.batch_total),total);
  assert.equal(dword(u.m,S.batch_done),total);
  assert.equal(u.m[S.batch_files],mixed?6:4);
  assert.equal(u.m[S.batch_done_files],mixed?6:4);
  assert.equal(u.m[S.batch_dirs],mixed?5:4);
  assert.equal(u.m[S.batch_done_dirs],mixed?5:4);
  assert(printed.includes(String(Math.floor(total/1024))),'size in KB shown before download');
  u.call(S.batch_finish);
  assert.deepEqual(printed.slice(-2),['100','%']);
  if(next){
   const long='Long Mixed-Case Directory or File.Tap';
   u.m.fill(32,S.INPBUFF,S.INPBUFF+255);put(u.m,S.INPBUFF,long);
   u.call(S.next_local_name_bank);
   assert.equal(str(u.m,S.exp_name),long);
  }
  assert(printed.includes(' D:'));
  u.m[S.tree_scan_phase]=1;u.call(S.wifi_unwait);assert.equal(u.m[23295],55);
  u.m[S.tree_scan_phase]=0;u.call(S.wifi_unwait);assert.equal(u.m[23295],7);
  checkingClear=true;
  u.m[S.tree_active]=1;u.call(S.clear_edit_zone);
  u.m[S.tree_active]=0;u.call(S.clear_edit_zone);
  assert.deepEqual(clearRows,[8,16],'keep batch progress row during copy');
 }
 if(bsd){assert.equal(bsdDirs.get(1).name,'ROOT');assert.equal(bsdDirs.get(2).name,'EXISTING');assert.equal(originalCursor,7);assert([...bsdDirs.values()].every(d=>!d.temporary));}
 else assert(fatDirs.has('/DEST/ROOT'));
}
if(bsd){
 const full='ABCDEFGHIJKLMNOPQRSTUVWXYZ';
 const names=new Set();
 const cpu=makeCpu([],bios,S,{image,hook(pc,r){
  if(pc!==S.bsdos)return;
  const ok={ret:true,carry:true};
  switch(r.a){
   case 0x12:return {...ok,de:0x503};
   case 0x14:return ok;
   case 0x18:return {...ok,de:0};
   case 0x26:return {...ok,hl:1};
   case 0x16:return {...ok,z:false};
   case 0x1a:return {...ok,z:names.has(Buffer.from(r.m.slice(r.hl,r.hl+26)).toString())};
   case 0x1b:{
    assert.equal(r.m[r.ix+5],5);
    names.add(Buffer.from(r.m.slice(r.ix+6,r.ix+32)).toString());
    return ok;
   }
   case 0x28:return ok;
   default:throw Error('Unexpected BSDOS call '+r.a);
  }
 }});
 cpu.m.set(bank6,0xc000);
 for(const [input,expected] of [[full,full],[full+'extra',full.slice(0,20)+'_00001'],[full,full.slice(0,20)+'_00002'],['Short','Short'],['Short','Short_00001'],['Mixed Case 123456789','Mixed Case 123456789']]){
  put(cpu.m,S.INPBUFF,input);
  assert(!cpu.call(S.tree_local_new).carry);
  assert.equal([...names].at(-1),expected.padEnd(26,' '));
  assert.equal(str(cpu.m,S.INPBUFF),input);
 }
}
for(const fail of ['', 'list', 'file', 'cwd', 'changed', 'abort'])run(fail);
run('',1); // SPACE
run('',5); // FIND
run('',1,true); // two directories and one file, mixed SPACE/FIND
run('cancel',1,true);
// Actual second clock, confirmed-byte counters, minute rollover and missing RTC.
{
 let sec=59,display='';
 const u=makeCpu([],bios,S,{image,onRtc(port){return sec===null?255:port===0x0103?Math.floor(sec/10):sec%10;},hook(pc,r){
  if(pc===S.PRINTHL){display=str(r.m,r.de);return {ret:true};}
  if(next&&pc===8){assert.equal(r.m[r.stack[r.stack.length-1]++],0x8e);return {ret:true,carry:sec===null,hl:(sec||0)<<8};}
 }});
 if(next)u.m.set(resident,0x2000);
 u.call(S.speed_begin);
 assert.equal(display,' --KB/s');
 word(u.m,S.rest_chunk,2048);
 for(let i=0;i<15;i++)u.call(S.speed_download_chunk);
 sec=0;u.call(S.speed_download_chunk);
 assert.equal(display,' 32KB/s');
 u.call(S.speed_begin);assert.equal(dword(u.m,S.speed_bytes),32768,'next file keeps cumulative rate');
 for(let i=0;i<8;i++)u.call(S.speed_download_chunk);
 for(let i=0;i<7;i++)u.call(S.speed_download_chunk);
 sec=2;u.call(S.speed_download_chunk);
 assert.equal(display,' 16KB/s');
 sec=null;for(let i=0;i<2;i++)u.call(S.speed_download_chunk);
 assert.equal(display,' --KB/s');
 // Upload starts a new measurement and counts only acknowledged payload.
 u.m[S.speed_started]=0;sec=10;u.call(S.speed_begin);
 word(u.m,S.ftp_upl_len,2048);
 for(let i=0;i<3;i++)u.call(S.speed_upload_chunk);
 sec=11;u.call(S.speed_upload_chunk);
 assert.equal(display,'  8KB/s');
}
console.log(platform+' tree copy, directory totals, rate, restore and failures passed');
