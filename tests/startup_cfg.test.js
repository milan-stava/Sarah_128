// Real startup decision, paging bridge and two-pass CFG parser; disk/network/UI
// endpoints are modeled. Covers fresh launches and repeated execution in RAM.
function startupCfgRegression(makeCpu,image,bios,S,bank6,sample) {
 let checks=0;
 const assert=(v,s)=>{if(!v)throw Error(s);checks++;};
 const str=(m,p)=>{let t='';while(m[p])t+=String.fromCharCode(m[p++]);return t;};
 const profile=host=>'Default=1\nName=Startup\nHost='+host+'\nPort=2121\nUser=cfg-user\nPass=cfg-pass\nFile=test.tap\nStart=32768\n';
 for(const status of ['logged','2','3','4','5'])for(const automatic of [false,true])for(const kind of ['valid','missing','invalid','no-default']) {
  const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
  let active=0,u,reads=0,probes=0,draws=0,mux=0,end='',currentHost='first-host';const stop={};
  u=makeCpu([],bios,S,{image,hook(pc,r){
   if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
   if(pc===S.get_status_ftp){probes++;return {ret:true,z:status==='logged',a:status==='logged'?0:status.charCodeAt(0)};}
   if(pc===S.cfg_read_file){
    reads++;assert(active===6,'read global CFG at every launch, in bank 6');
    if(kind==='missing')return {ret:true,carry:true};
    let text=profile(currentHost);if(kind==='invalid')text=text.replace('Port=2121','Port=65536');if(kind==='no-default')text=text.replace('Default=1','Default=0');
    r.m.set(Array.from(text,c=>c.charCodeAt(0)),S.cfg_file_here);return {ret:true,carry:false,hl:S.cfg_file_here,bc:text.length};
   }
   if(pc===S.cfg_show_settings){draws++;assert(active===6&&r.ix===S.flag1,'restore IX after parser before UI');return {ret:true};}
   if(pc===S.at_send_ok){assert(r.hl===S.at_cipmux,'only expected startup modem setup');mux++;return {ret:true,carry:false};}
   if(pc===S.resume_directory_screen)return {ret:true};
   if(pc===S.ftp_login)throw Error('A=NO must not invoke manual login');
   for(const [name,label] of [['auto_login','auto'],['al_user_pass','credentials'],['key_loop','idle'],['directory_retrieve','directory'],['error_handler','error']])if(pc===S[name]){end=label;if(label==='error')assert((r.bc&255)===25,'bounded unavailable-AP error');return {ret:true};}
  }});
  u.m.set(banks[0],0xc000);u.m[S.PAGE128_STATE]=16;
  function run(){u.m[S.flag1]=automatic?8:10;u.m[S.flag_dir]=1;u.m[S.startup_cfg_pending]=1;end='';try{u.call(S.startup_connection);}catch(e){if(e!==stop)throw e;}
   assert(active===0,'startup restores original RAM mapping');
   assert(end===(status==='logged'||!automatic?'idle':status==='3'?'credentials':status==='5'?'error':'auto'),'A/status routing '+status+'/'+automatic+'/'+kind);
   assert(!!(u.m[S.flag_dir]&1)===(status==='logged'),'only healthy connection preserves directory cache');
   assert(!!(u.m[S.flag1]&2)===!automatic,'CFG does not change option A');
   assert(u.m[S.startup_cfg_pending]===0,'startup consumes or dismisses pending profile');
  }
  run();assert(reads===1&&draws===(status!=='logged'&&kind!=='missing'?1:0),'CFG read once; only disconnected profile changes redraw settings');
  assert(mux===0,'startup defers modem setup to the actual connection routine');
  assert(str(u.m,S.host_url)===(status!=='logged'&&kind==='valid'?'first-host':'sarah.speccy.cz'),'valid default applied atomically, invalid/missing leaves saved host');
  currentHost='second-host';run();assert(reads===2,'repeat launch rereads CFG, not stale RAM buffer');
  assert(str(u.m,S.host_url)===(status!=='logged'&&kind==='valid'?'second-host':'sarah.speccy.cz'),'repeat launch applies current file contents');
  assert(probes===(automatic&&status==='5'?16:2),'AP waiting bounded, other states probed once per launch');
 }
 // Error recovery follows live settings and never silently reloads startup CFG.
 {let u,end='',reads=0;const stop={};u=makeCpu([],bios,S,{image,hook(pc){
  if(pc===S.get_status_ftp)return {ret:true,z:false,a:52};
  if(pc===S.cfg_read_file){reads++;throw Error('recovery reloaded CFG');}
  if(pc===S.key_loop){end='idle';return {ret:true};}
 }});u.m[S.flag1]=10;u.m[S.flag_dir]=1;try{u.call(S.kl5);}catch(e){if(e!==stop)throw e;}assert(!reads&&end==='idle','A=NO recovery stays idle without reloading CFG');}
 // A=NO startup can leave CIPMUX untouched; later explicit L/SS+L must set it.
 for(const failed of [false,true]){let commands=0,reached=false;const stop={};const u=makeCpu([],bios,S,{image,hook(pc,r){
  if(pc===S.at_send_ok){assert(r.hl===S.at_cipmux,'connection prepares CIPMUX');commands++;return {ret:true,carry:failed};}
  if(pc===S.wifi_wait){assert(!failed&&commands===1,'prepare modem before opening TCP');reached=true;throw stop;}
  if(pc===S.error_handler){assert(failed&&(r.bc&255)===3,'CIPMUX failure uses existing error');reached=true;throw stop;}
 }});u.m[S.flag1]=10;try{u.call(S.connect_to_ftp_server);}catch(e){if(e!==stop)throw e;}assert(reached&&commands===1,'manual/automatic connection shares setup');}
 // An orphaned data socket causes get_status_ftp to unwind via recovery rather
 // than return to startup_connection. The pending profile must survive that.
 for(const automatic of [false,true])for(const pending of [false,true]){
  const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
  let active=0,u,reads=0,logins=0,idle=false;const stop={};
  u=makeCpu([],bios,S,{image,hook(pc,r){
   if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
   if(pc===S.get_status_ftp){r.m.set([0x0e,36,0xc3,S.ftp_recovery_begin&255,S.ftp_recovery_begin>>8],pc);}
   if(pc===S.cfg_read_file){reads++;const text=profile('after-orphan');r.m.set(Array.from(text,c=>c.charCodeAt(0)),S.cfg_file_here);return {ret:true,carry:false,hl:S.cfg_file_here,bc:text.length};}
   if(pc===S.at_send_ok){assert(r.hl===S.at_cipclose5,'close orphan before choosing fresh connection');return {ret:true,carry:false};}
   if([S.at_probe_drain,S.passive_receive_off,S.ftp_upload_baud_restore,S.wifi_unwait,S.cls_9,S.print_ftp_status,S.print_title,S.cfg_show_settings].includes(pc))return {ret:true,carry:false};
   if(pc===S.auto_login){logins++;assert(automatic,'A=NO must not reconnect during recovery');assert(str(r.m,S.host_url)===(pending?'after-orphan':'sarah.speccy.cz'),'recovery uses startup CFG before login, runtime keeps edited settings');return {ret:true};}
   if(pc===S.key_loop){idle=true;throw stop;}
   if(pc===S.display_error)throw Error('orphan cleanup failed');
  }});u.m.set(banks[0],0xc000);u.m[S.PAGE128_STATE]=16;u.m[S.flag1]=automatic?72:74;u.m[S.flag_dir]=1;u.m[S.startup_cfg_pending]=pending?1:0;
  try{u.call(S.startup_connection);}catch(e){if(e!==stop)throw e;}
  assert(idle&&reads===(pending?1:0)&&logins===(automatic?1:0),'startup orphan cleanup/profile/A behavior');
  assert(str(u.m,S.host_url)===(pending?'after-orphan':'sarah.speccy.cz'),'orphan A=NO still loads startup profile');
  assert(u.m[S.startup_cfg_pending]===0,'orphan recovery consumes startup intent once');
 }
 // Exercise the full native BS-DOS loader too, not a cfg_read_file stub.
 if(S.work_tap!==undefined)for(const automatic of [false,true]){
  const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
  const text=(sample||profile('native-host')).replace(/Autoconnect=1/, 'Autoconnect='+Number(automatic)),services=[];let active=0,u,done=false,loads=0;
  u=makeCpu([],bios,S,{image,hook(pc,r){
   if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
   if(pc===S.get_status_ftp)return {ret:true,z:false,a:52};
   if(pc===S.bsdos){services.push(r.a);
    if(r.a===S.seasx){assert(str(r.m,r.hl)==='sara.cfg  ','native startup padded filename');return {ret:true,z:true,carry:true};}
    if(r.a===S.getcst)return {ret:true,hl:7,carry:true};
    if(r.a===S.getsub){assert(r.ix===S.header,'native GETSUB header destination');r.m[S.blen]=text.length&255;r.m[S.blen+1]=text.length>>8;r.m[S.blen+2]=r.m[S.blen+3]=0;return {ret:true,z:false,carry:true,ix:0x7777,iy:0x8888};}
    if(r.a===S.howsec)return {ret:true,bc:Math.ceil(text.length/1024)};
    if(r.a===S.loa1x){loads++;assert(active===6&&r.ix===S.cfg_file_here&&r.bc===0,'native body destination/sector');r.m.set(Array.from(text,c=>c.charCodeAt(0)),r.ix);return {ret:true,carry:true,ix:0x9999,iy:0xaaaa};}
    if(r.a===S.sub32){const n=(r.hl+r.de*65536-r.bc)>>>0;return {ret:true,hl:n&65535,de:n>>>16};}
    throw Error('unexpected native startup service '+r.a);
   }
   if(pc===S.cfg_show_settings){assert(r.ix===S.flag1,'native loader restores IX before UI');return {ret:true};}
   if(pc===S.error_handler)throw Error('native startup disk error '+r.bc);
   if(pc===(automatic?S.auto_login:S.key_loop)){done=true;return {ret:true};}
  }});u.m.set(banks[0],0xc000);u.m[S.PAGE128_STATE]=16;u.m[S.flag1]=automatic?8:10;
  u.m[S.disk_buf_len]=0;u.m[S.disk_buf_len+1]=64;u.m[S.startup_cfg_pending]=1;u.call(S.startup_connection);
  const chosen=text.split(/(?:^|\n)Default=1\r?\n/)[1],expected=chosen?.match(/^Host=([^\r\n]*)/m)?.[1];
  assert(done&&loads===1&&services.includes(S.sub32),'native startup completes disk load/parameter update');
  assert(str(u.m,S.host_url)===expected,'native startup host '+str(u.m,S.host_url)+' expected '+expected);
  assert(active===0,'native startup restores original bank');
 }
 return {checks};
}
if(typeof require!=='undefined'&&typeof module!=='undefined') {
 const fs=require('fs'),vm=require('vm'),esx=process.argv[2]==='esx',S={};vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
 for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
 const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];for(let p=0;p<tape.length;){const n=tape[p]|tape[p+1]<<8;p+=2;blocks.push(tape.subarray(p+1,p+n-1));p+=n;}
 console.log(startupCfgRegression(makeCpu,blocks[3],fs.readFileSync('WifiBios21_MB_EL.cod'),S,blocks[5],fs.readFileSync('sara.cfg','utf8')));
}
