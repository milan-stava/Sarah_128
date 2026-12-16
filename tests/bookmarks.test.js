// Assembled bank-6 editor. Filesystem transaction is exercised separately below.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tap=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tap.length;){const n=tap.readUInt16LE(p);blocks.push(tap.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod'),str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
const put=(m,p,s)=>m.set(Buffer.from(s+'\0'),p),word=(m,p,n)=>{m[p]=n&255;m[p+1]=n>>8;};
const profile=(name,host='old',def=0)=>`Default=${def}\r\nName=${name}\r\nHost=${host}\r\nPort=21\r\nUser=u\r\nPass=p\r\nFile=old.tap\r\nStart=1\r\n`;
let checks=0;
function run(file,keys,{host='old',liveHost=host.split(':')[0],live=true,loginFail=false,closed=false,pwd='/current/',writeFail=false,readFail=false,cwdFail=false}={}){
 let saves=0,loads=0,commands=[],messages=[],connects=0,logoffs=0,rows=[],cursors=[];
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.PAGE128||pc===S.directory_retrieve||pc===S.auto_login)throw Error('bank-6 code must not page directory');
  if(pc===S.cfg_read_file){if(++loads>1&&readFail)return {ret:true,carry:true};put(r.m,S.cfg_file_here,file);return {ret:true,carry:false,hl:S.cfg_file_here,bc:file.length};}
  if(pc===S.cfg_write_file){saves++;if(!writeFail)file=str(r.m,S.cfg_file_here);return {ret:true,carry:writeFail};}
  if(pc===S.KEYSCAN){assert(keys.length,'unexpected key wait');return {ret:true,a:keys.shift()};}
  if(pc===S.input_line_edit_limit)throw Error('ADD must not prompt for a path');
  if(pc===S.send_ftp_command){const c=str(r.m,r.hl);commands.push(c);if(c.startsWith('PWD'))put(r.m,S.RX_buf,`257 "${pwd.replaceAll('"','""')}" directory\r\n`);return {ret:true,carry:cwdFail&&c.startsWith('CWD')};}
  if(pc===S.connect_to_ftp_server){connects++;return {ret:true};}
  if(pc===S.logoff_current){logoffs++;return {ret:true};}
  if(pc===S.get_status_ftp){const ready=connects?!loginFail:live;r.m[S.flag1]=ready?32:0;return {ret:true,z:ready};}
  if(pc===S.ftp_frame_error)throw Error('unexpected FTP error');
  if(pc===S.draw_cursor_row){cursors.push({hl:r.hl,a:r.a});return {ret:true};}
  if(pc===S.PRINTHL){rows.push(str(r.m,r.de));return {ret:true};}
  if([S.cfg_draw_profiles,S.cfg_draw_cursor,S.cfg_hide_cursor,S.cfg_scroll,S.cfg_clear_window,S.cfg_show_settings,S.PRINT,S.akey1].includes(pc))return {ret:true};
  if(pc===S.print_ez1){messages.push(str(r.m,r.de));return {ret:true};}
 }});
 u.m.set(blocks[5],0xc000);put(u.m,S.host_url,host);put(u.m,S.current_host,liveHost);put(u.m,S.var_user,'u');put(u.m,S.var_pasw,'p');put(u.m,S.ftp_port,'21');u.m[S.flag1]=32;u.m[S.status_byte]=51;u.m[S.at_closed]=0;
 if(closed)u.m[S.at_closed]=1;
 const before=u.m.slice(S.var_name,S.cfg_name),r=u.call(S.cfg_browser);
 if(r.a===0){assert.deepEqual(u.m.slice(S.var_name,S.cfg_name),before);checks++;}
 return {u,r,file,saves,loads,commands,messages,connects,logoffs,rows,cursors};
}
const b='b'.charCodeAt(0),a='a'.charCodeAt(0),first=profile('First'),second=profile('Second','two');
for(const newline of ['\r\n','\n']){
 const src=(first+'Bookmark=/one/\r\nBookmark=/two/\r\n'+second+'Bookmark=/other/').replaceAll('\r\n',newline);
 let x=run(src,[b,10,13]);assert.equal(x.r.a,2);assert.deepEqual(x.commands,['CWD /two/']);assert.equal(x.connects,0);checks+=3;
 x=run(src,[b,12,1,1]);assert.equal(x.saves,1);assert(!x.file.includes('Bookmark=/one/'));assert(x.file.includes('Bookmark=/two/'));assert(x.file.includes(second.replaceAll('\r\n',newline)));checks+=4;
 x=run(src,[10,b,13]);assert.equal(x.r.a,2);assert.equal(x.connects,1);assert.equal(x.logoffs,1);assert.deepEqual(x.commands,['USER ','PASS ','CWD /other/']);checks+=4;
}
for(const tail of ['', '\r\n', '\r\n'+second, '\r\n'+second.replace('Default=0\r\n','')]){
 const src=first.trimEnd()+tail,x=run(src,[b,a,1,1]);assert.equal(x.saves,1);assert(x.file.includes('Bookmark=/current/'));assert.equal(x.commands[0],'PWD');checks+=3;
}
{
 const src=first+'Bookmark=/current/\r\n'+second,x=run(src,[b,a,1,1]);assert.equal(x.saves,0);assert.equal(x.file,src);checks+=2;
}
for(const key of ['s','d','a']){
 // SAVE/DEFAULT use the original editor; ADD profile has a distinct 31-char input.
 if(key==='a')continue;
 const src=first+'Bookmark=/one/\r\n'+second+'Bookmark=/two/\r\n',x=run(src,[key.charCodeAt(0),1]);assert(x.file.includes('Bookmark=/one/'));assert(x.file.includes('Bookmark=/two/'));checks+=2;
}
for(const path of ['/hello world/','/a"b/', '/trailing ']){
 const x=run(first,[b,a,1,1],{pwd:path});assert(x.file.includes('Bookmark='+path+'\r\n'));checks++;
 const y=run(first+'Bookmark='+path,[b,13]);assert.equal(y.commands.at(-1),'CWD '+path);checks++;
}
for(const path of ['relative','/'+ 'x'.repeat(127),'/bad\x01']){
 const x=run(first+'Bookmark='+path,[b,13,1]);assert.equal(x.commands.length,0);checks++;
}
{
 const x=run(first+Array.from({length:12},(_,i)=>'Bookmark=/'+i+'\r\n').join(''),[b,...Array(10).fill(10),13]);assert.equal(x.commands.at(-1),'CWD /10');assert(x.rows.includes('/10'));assert.equal(x.cursors.at(-1).hl,0x59e0);assert.equal(x.cursors.at(-1).a,S.unmark_cursor);checks+=4;
}
{
 const src=first+';'+ 'x'.repeat(S.cfg_capacity-first.length-1),x=run(src,[b,a,1,1]);assert.equal(x.saves,0);assert.equal(x.file,src);checks+=2;
}
{
 const x=run(first+second,[10,b,a,1,1]);assert(x.file.indexOf('Bookmark=/current/')>x.file.indexOf('Name=Second'));assert.deepEqual(x.commands,['PWD']);checks+=2;
}
for(const opts of [{closed:true},{pwd:'relative'}]){
 const x=run(first,[b,a,1,1],opts);assert.equal(x.saves,0);assert.equal(x.file,first);assert.deepEqual(x.commands,opts.closed?[]:['PWD']);checks+=3;
}
for(const opts of [{writeFail:true},{writeFail:true,readFail:true}]){
 const x=run(first,[b,a,...(opts.readFail?[]:[1,1])],opts);assert.equal(x.file,first);assert.equal(x.r.a,0);checks+=2;
}
{
 const src=first+'Bookmark=/first/\r\n'+profile('First','two')+'Bookmark=/second/';
 const x=run(src,[10,b,13]);assert.equal(x.commands.at(-1),'CWD /second/');assert.equal(x.connects,1);checks+=2;
}
{
 const x=run(first+'Bookmark=/missing/',[b,13],{cwdFail:true});assert.equal(x.r.a,2);assert(x.messages.includes('Bookmark path unavailable'));assert.equal(x.u.m[S.flag1+1]&1,0);checks+=3;
}
// A preserved profile after CS+U must not reuse the update server session.
for(const opts of [{liveHost:'sarah.speccy.cz'}, {live:false}, {liveHost:'old-extra'}]){
 const x=run(first+'Bookmark=/games/',[b,13],opts);
 assert.equal(x.connects,1);assert.deepEqual(x.commands,['USER ','PASS ','CWD /games/']);checks+=2;
}
{
 const x=run(profile('First','old:21')+'Bookmark=/games/',[b,13],{host:'old:21'});
 assert.equal(x.connects,0);assert.deepEqual(x.commands,['CWD /games/']);checks+=2;
 const y=run(first,[b,a,1,1],{liveHost:'sarah.speccy.cz'});
 assert.deepEqual(y.commands,['PWD']);assert(y.file.includes('Bookmark=/current/'));checks+=2;
 assert.throws(()=>run(first+'Bookmark=/games/',[b,13],{liveHost:'other',loginFail:true}),/unexpected FTP error/);checks++;
}
// Directory loading must run after restoring the original bank, exactly once.
{
 let page=3,reads=0,logins=0;
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.PAGE128){page=r.a;return {ret:true};}
  if(pc===S.cfg_browser){assert.equal(page,6);return {ret:true,a:2,ix:S.flag1};}
  if(pc===S.clear_edit_zone)return {ret:true};
  if(pc===S.dir_move4)throw Error('obsolete directory redraw');
  if(pc===S.auto_login){logins++;return {ret:true};}
  if(pc===S.directory_retrieve){assert.equal(page,3);reads++;return {ret:true};}
 }});
 u.m[S.PAGE128_STATE]=3;u.m[S.flag1+1]=0;
 u.call(S.cfg_choose_profile);assert.equal(reads,1);assert.equal(logins,0);checks+=4;
}
{
 const x=run(first,[b,1,1]);assert.equal(x.cursors.length,0);checks++;
 const y=run(first+Array.from({length:12},(_,i)=>'Bookmark=/'+i+'\r\n').join(''),[b,...Array(10).fill(10),...Array(9).fill(11),13]);
 assert.equal(y.cursors.at(-1).hl,0x5900);assert.equal(y.commands.at(-1),'CWD /1');checks+=2;
}
for(const nl of ['\r\n','\n']){
 const next='\r\n\r\n;profile 2\r\n'+second;
 const src=(first+next).replaceAll('\r\n',nl);
 const x=run(src,[b,a,1,1],{pwd:'/first/'});
 assert(x.file.includes('Start=1\r\nBookmark=/first/'+nl+next.replaceAll('\r\n',nl)));
 const y=run(x.file,[b,a,1,1],{pwd:'/second/'});
 assert(y.file.includes('Bookmark=/first/\r\nBookmark=/second/'+nl+next.replaceAll('\r\n',nl)));
 assert(y.file.endsWith(next.replaceAll('\r\n',nl)));checks+=3;
}
console.log({dos:esx?'ESX':'BSD',checks});
