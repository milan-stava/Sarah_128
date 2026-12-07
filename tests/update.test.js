const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod');
const put=(m,p,s)=>m.set(Buffer.from(s+'\0'),p),str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
const word=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;},get=(m,p)=>m[p]|m[p+1]<<8;
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
const names=['SARA21ES.TAP','SARA21BS.TAP','SARA21NX.TAP'];
const manifest=(v,eol='\r\n')=>[v,...names].join(eol)+eol;
function cpu(hook){const u=makeCpu([],bios,S,{image:blocks[3],hook});u.m.set(blocks[5],0xc000);u.m[S.PAGE128_STATE]=22;return u;}
for(const [v,newer]of [['0.0',false],['1.65535',false],['2.0',false],['2.1',true],['2.10',true],['2.100',true],['3.0',true],['65535.65535',true],['0002.0000',false]]){
 for(const eol of ['\r\n','\n','\r']){
  const u=cpu();put(u.m,S.update_buffer,manifest(v+' (release on 3.12.2026)',eol)+manifest('1.2',eol));
  const r=u.call(S.update_parse_manifest,{hl:S.update_buffer});
  ok(!r.carry&&r.a===Number(newer),'numeric version comparison '+v);
  ok(str(u.m,get(u.m,S.update_filename))===names[esx?0:1],'DOS chooses correct row');
  ok(str(u.m,get(u.m,S.update_release))===v+' (release on 3.12.2026)','release caption retained');
  ok(get(u.m,S.update_major)===Number(v.split('.')[0])&&get(u.m,S.update_minor)===Number(v.split('.')[1]),'exact 16-bit components');
 }
}
for(const v of ['', '2', '.1','2.','2.x','-1.0','65536.0','2.65536','99999999999999.0','2.1beta','2.1.3','2.1\tbad','2.1 '+ 'x'.repeat(60)]){
 const u=cpu();put(u.m,S.update_buffer,manifest(v));
 ok(u.call(S.update_parse_manifest,{hl:S.update_buffer}).carry,'reject invalid version '+v);
}
for(const body of ['2.1\n', '2.1\nESX.TAP\n', '2.1\nESX.TAP\nBSD.TAP\n', '2.1\n\nBSD.TAP\nNEXT.TAP\n']){
 const u=cpu();put(u.m,S.update_buffer,body);ok(u.call(S.update_parse_manifest,{hl:S.update_buffer}).carry,'reject incomplete first block');
}
for(const name of ['SARA.TAP','sara_2.1.tap','../SARA.TAP','foo/SARA.TAP','foo\\SARA.TAP','ftp:SARA.TAP','*.TAP','a?.TAP','x TAP.TAP','.TAP','SARA.BIN','TOOLONGNAME.TAP']){
 const u=cpu();u.m.fill(0x58,S.INPBUFF,S.INPBUFF+256);put(u.m,S.update_buffer,name);word(u.m,S.update_filename,S.update_buffer);
 const valid=['SARA.TAP','sara_2.1.tap'].includes(name),r=u.call(S.update_prepare_name);
 ok(r.carry===!valid,'validate manifest filename '+name);
 if(valid){const count=u.call(S.input_l_count);ok(count.bc===('/~update/'+name).length,'standard FTP argument length excludes stale manifest/cache bytes');}
 if(valid)ok(str(u.m,S.INPBUFF)==='/~update/'+name,'absolute update path assembled'); if(valid){
  u.m.fill(0xa5,S.exp_name,S.exp_name+14);
  u.call(S.update_local_name);
  const expected=esx?name+'\0':name.slice(0,-4).padEnd(10,' ');
  ok(Buffer.from(u.m.slice(S.exp_name,S.exp_name+expected.length)).toString()===expected,'local name retains selected basename including internal dots');
  ok(u.m[S.exp_name+(esx?13:10)]===0xa5,'local name stays inside DOS buffer');
  ok(str(u.m,S.INPBUFF)==='/~update/'+name,'local preparation preserves remote path');
 }
}

// Real SIZE command builder must append CRLF directly after the path, even
// when the manifest cache left printable garbage throughout INPBUFF.
{
 let sent=0;const name=names[esx?0:1];
 const u=cpu((pc,r)=>{
  if(pc===S.clear_edit_zone)return {ret:true};
  if(pc===S.cipsend_request){
   sent++;ok(str(r.m,S.TX_buf)==='SIZE /~update/'+name+'\r\n','standard SIZE command has immediate CRLF and no cache tail');
   ok(r.stack.pop()===213,'standard SIZE expects reply213');
   return {ret:true,carry:false,hl:213};
  }
 });
 u.m.fill(0x58,S.INPBUFF,S.INPBUFF+256);
 put(u.m,S.update_buffer,name);word(u.m,S.update_filename,S.update_buffer);
 u.call(S.update_prepare_name);u.call(S.update_size);
 ok(sent===1,'update uses the standard command builder');
}

// Real prefix reader/parser/UI; only FTP transport and disk download are modeled.
function flow(body,{yes=true,missing=false,badReply=false,partial=false}={}){
 const blob=Buffer.from(body);let offset=0,request=0,aborts=0,closes=0,downloads=0,reads=0,keys=0,waits=0,views=0;const messages=[];
 const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(blocks[5]);let active=6;
 const u=cpu((pc,r)=>{
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=active|16;return {ret:true,a:active|16};}
  if([S.set_20mhz,S.set_3_5mhz,S.send_type_command_i,S.enter_passive_mode,S.passive_receive_on,S.passive_receive_off,S.send_ftp_command_in_passive_mode].includes(pc))return {ret:true,carry:false};
  if(pc===S.pts1){waits++;ok(messages.length>0,'result printed before waiting');return {ret:true};}
  if(pc===S.text_browse){views++;
   ok(get(r.m,S.text_local_base)===0,'notes viewer reads original RAM4');
   const n=get(r.m,S.text_length);
   ok(Buffer.from(banks[4].slice(0,n)).toString()===body.slice(0,n),'notes retain original line endings, no parser NULs');
   ok(!body.slice(0,n).includes(names[0]),'viewer excludes TAP rows/history');
   return {ret:true};
  }
  if(pc===S.print_whole_screen)return {ret:true};
  if(pc===S['resume_directory_screen.cached']){banks[active].set(r.m.slice(0xc000));active=0;r.m.set(banks[0],0xc000);return {ret:true};}
  if(pc===S.KEYSCAN){keys++;return {ret:true,a:yes?121:110};}
  if(pc===S.send_ftp_command){
   ok(r.hl===S.ftp_size,'only SIZE via synchronous FTP command');
   put(r.m,S.RX_buf,'213 '+blob.length+'\r\n');return {ret:true,carry:missing,hl:missing?550:213};
  }
  if(pc===S.data_available_in_module_file){const n=partial&&offset?0:Math.min(17,blob.length-offset);return {ret:true,hl:n,z:n===0,carry:false};}
  if(pc===S.ask_for_data_in_passive_mode){request=Math.min(r.bc,blob.length-offset);word(r.m,S.rest_chunk,request);reads++;return {ret:true};}
  if(pc===S.rece_block){ok(r.bc===request,'reader consumes exact modem length');r.m.set(blob.subarray(offset,offset+request),r.hl);offset+=request;return {ret:true,carry:true,hl:r.hl+request};}
  if(pc===S.ftp_wait_terminal)return {ret:true,carry:false};
  if(pc===S.ask_for_reply_in_passive_mode)return {ret:true,hl:badReply?426:226};
  if(pc===S.ftp_close_data){closes++;return {ret:true};}
  if(pc===S.ftp_abort_transfer){aborts++;return {ret:true};}
  if(pc===S.update_download_file){downloads++;ok(str(r.m,S.INPBUFF)==='/~update/'+names[esx?0:1],'download selected OS only');ok(Buffer.from(r.m.slice(S.exp_name,S.exp_name+(esx?names[0].length+1:10))).toString() === (esx?names[0]+'\0':names[1].slice(0,-4).padEnd(10,' ')),'new local filename');return {ret:true,a:0,z:true};}
  if(pc===S.pts||pc===S.print_ez1||pc===S.PRINTHL||pc===S.PRINT){messages.push(str(r.m,r.de));return {ret:true};}
  if(pc===S.error_handler)throw Error('unexpected fatal error '+r.bc);
 });
 u.m[S.flag1]=96;u.m[S.flag_dir]=1;u.m[S.transfer_flag]=1;put(u.m,S.current_host,'sarah.speccy.cz');
 const settings=u.m.slice(S.var_name,S.cfg_name);
 u.call(S.update_check_bank);
 ok(Buffer.from(u.m.slice(S.var_name,S.cfg_name)).equals(Buffer.from(settings)),'user settings unchanged');
 ok(active===6&&u.m[S.flag_dir]===1,'prefix leaves program bank and cached directory intact');
 return {offset,aborts,closes,downloads,reads,keys,waits,views,messages};
}
{
 const r=flow(manifest('2.1 (release on 3.12.2026)'));
 ok(r.downloads===1&&r.aborts===0&&r.closes===1&&r.waits===1,'new release downloaded after complete manifest');
}
{
 const r=flow(manifest('2.1')+manifest('1.2').repeat(200));
 ok(r.offset===4096&&r.aborts===1&&r.downloads===1,'growing history reads bounded prefix and aborts remainder');
}
for(const v of ['2.0','1.99']){const r=flow(manifest(v));ok(r.downloads===0&&r.waits===1&&r.messages.some(x=>x.startsWith('No newer')),'same/older not downloaded');}
ok(flow(manifest('2.1'),{yes:false}).downloads===0,'download confirmation can be declined');
ok(flow(manifest('2.1'),{missing:true}).downloads===0,'missing manifest cannot launch download');
ok(flow(manifest('2.1'),{badReply:true}).downloads===0,'failed FTP completion cannot launch download');
ok(flow(manifest('2.1'),{partial:true}).downloads===0,'partial manifest cannot launch download');

// Extended format: version, blank, WHATS NEW paragraph, blank, three TAPs.
for(const eol of ['\r\n','\n','\r']){
 const body=['2.1 (release on 7.12.2026)','','WHATS NEW','Download fix.','Bookmark fix.','',...names].join(eol)+eol;
 const r=flow(body);ok(r.views===1&&r.downloads===1,'new notes shown before download '+JSON.stringify(eol));
 const old=flow(body.replace('2.1 ','2.0 '));ok(old.views===0&&old.downloads===0,'equal version does not offer update');
 const no=flow(body,{yes:false});ok(no.views===1&&no.downloads===0,'close notes then decline download');
}
{
 const body=['2.1','','WHATS NEW',...Array(35).fill('Notes longer than the old 512 byte prefix.'),'',...names].join('\n')+'\n';
 ok(body.length>512,'large notes fixture');const r=flow(body);ok(r.views===1&&r.downloads===1,'notes larger than512 read using shared downloader');
}
for(const body of ['2.1\n\nWHATS NEW\nmissing separator\n'+names.join('\n'), '2.1\n\nWHATS NEW\n'+('x'.repeat(60)+'\n').repeat(80)]){
 const r=flow(body);ok(r.downloads===0&&r.views===0,'missing separator/truncated block rejected');
}
{
 const body=fs.readFileSync('update-server/VERSION.TXT','utf8');
 const u=cpu();put(u.m,S.update_buffer,body);
 ok(!u.call(S.update_parse_manifest,{hl:S.update_buffer}).carry,'distributed server manifest parses');
}
// No Wi-Fi: no network command. Other hosts/disconnected sessions reconnect.
for(const [flags,closed,host,connects] of [[0,0,'sarah.speccy.cz',0],[64,0,'sarah.speccy.cz',1],[96,1,'sarah.speccy.cz',1],[96,0,'other.example',1]]){
 let calls=0;
 const u=cpu((pc,r)=>{
  if(pc===S.print_ez1||pc===S.pts1)return {ret:true};
  if(pc===S.update_connect){calls++;return {ret:true,carry:true};}
  if([S.send_type_command_i,S.send_ftp_command,S.send_string,S.at_send_ok].includes(pc))throw Error('failed connect must not read manifest');
 });
 u.m[S.flag1]=flags;u.m[S.at_closed]=closed;put(u.m,S.current_host,host);
 u.call(S.update_check_bank);ok(calls===connects,'dispatch reconnect only when needed');
}
// Exercise shared connection builder and USER/PASS; preserve a foreign profile.
for(const failure of ['', 'close', 'close-empty', 'close-live', 'USER ', 'PASS ', 'status']){
 let connects=0;const commands=[];
 const u=cpu((pc,r)=>{
  if(pc===S.ftp_mark_disconnected){r.m[S.flag1]&=223;r.m[S.flag_dir]=0;return {ret:true};}
  if([S.wifi_wait,S.clear_RX_buf,S.passive_receive_off,S.fl2].includes(pc))return {ret:true};
  if(pc===S.at_send_ok){const close=r.hl===S.at_cipclose5;return {ret:true,carry:close&&failure.startsWith('close'),a:failure==='close'?254:S.AT_ERROR};}
  if(pc===S.send_string)return {ret:true,z:true};
  if(pc===S.at_status_response){r.m[S.at_status_haslink]=failure==='close-live'?1:0;r.m[S.at_status_data]=0;return {ret:true,carry:false};}
  if(pc===S.cipstart_connect){connects++;ok(str(r.m,S.TX_buf)==='0,"TCP","sarah.speccy.cz",21\r\n','fixed update endpoint ignores profile port');return {ret:true,carry:false};}
  if(pc===S.send_ftp_command){const verb=str(r.m,r.hl);commands.push(verb);ok(str(r.m,S.INPBUFF)===(verb==='USER '?'sarah':'zxftpc'),'shared auth uses update credentials');return {ret:true,carry:verb===failure};}
  if(pc===S.error_handler)return {ret:true,carry:true};
  if(pc===S.get_status_ftp){r.m[S.flag1]=failure==='status'?64:96;r.m[S.at_closed]=0;return {ret:true};}
 });
 put(u.m,S.host_url,'other.example:2121');put(u.m,S.var_user,'private-user');put(u.m,S.var_pasw,'private-password');put(u.m,S.ftp_port,'2121');
 const settings=u.m.slice(S.var_name,S.cfg_name),port=u.m.slice(S.ftp_port,S.ftp_port+6);
 const r=u.call(S.update_connect,{ix:S.flag1});
 ok(r.carry===!['','close-empty'].includes(failure),'connection result '+failure);
 ok(connects===(['close','close-live'].includes(failure)?0:1),'failed close prevents reconnect');
 ok(Buffer.from(u.m.slice(S.var_name,S.cfg_name)).equals(Buffer.from(settings)),'profile preserved on success and failures');
 ok(Buffer.from(u.m.slice(S.ftp_port,S.ftp_port+6)).equals(Buffer.from(port)),'profile port preserved');
 if(connects)ok(commands.join(',')===(failure==='USER '?'USER ':'USER ,PASS '),'USER failure never sends PASS');
}
// Normal profile login uses the same helper with its own credentials.
{
 const sent=[];const u=cpu((pc,r)=>{
  if(pc===S.send_ftp_command){sent.push([str(r.m,r.hl),str(r.m,S.INPBUFF)]);return {ret:true,carry:false};}
 });
 put(u.m,S.var_user,'my-user');put(u.m,S.var_pasw,'my-pass');
 const r=u.call(S.ftp_auth_values,{hl:S.var_user,de:S.var_pasw});
 ok(!r.carry&&JSON.stringify(sent)===JSON.stringify([['USER ','my-user'],['PASS ','my-pass']]),'normal login retains profile credentials');
}
// Completion refreshes an invalid directory through the normal guarded R path.
// This includes UPDATE FAILED after successful login, but not a cached listing.
for(const [valid,online] of [[false,true],[true,true],[false,false]]){
 let listings=0,guards=0;
 const u=cpu((pc,r)=>{
  if(pc===S.PAGE128){r.m[S.PAGE128_STATE]=r.a;return {ret:true};}
  if(pc===S.update_check_bank){r.m[S.flag_dir]=valid?1:0;r.m[S.flag1]=online?96:64;r.m[S.at_closed]=online?0:1;return {ret:true};}
  if(pc===S.directory_retrieve){guards++;ok(r.m[S.PAGE128_STATE]===16,'restore original bank before reread');}
  if(pc===S.reset_item_position){listings++;r.stack.pop();return {ret:true};}
 });
 u.m[S.PAGE128_STATE]=16;
 // Skip the directory transport after its real ftp_ready guard succeeds.
 u.call(S.update_check,{ix:S.flag1});
 ok(guards===Number(!valid),'only invalid directory enters reread');
 ok(listings===Number(!valid&&online),'offline completion never starts listing');
}
// A bank-switching disk download returns through fixed RAM, not bank-6 code.
{
 let downloaded=0,off=0;const u=cpu((pc,r)=>{
  if(pc===S.aft3){downloaded++;r.m[S.PAGE128_STATE]=20;r.m.fill(0,0xc000);r.m[S.transfer_flag]=0;return {ret:true};}
  if(pc===S.set_3_5mhz)return {ret:true};
  if(pc===S.passive_receive_off){off++;return {ret:true};}
  if(pc===S.PAGE128){ok((r.a&7)===6,'download bridge remaps program bank');r.m.set(blocks[5],0xc000);r.m[S.PAGE128_STATE]=22;return {ret:true,a:22};}
 });
 const r=u.call(S.update_download_file);ok(r.a===0&&downloaded===1&&off===1&&u.m[S.PAGE128_STATE]===22,'balanced fixed-RAM disk bridge');
}
console.log({dos:esx?'ESX':'BSD',checks});
