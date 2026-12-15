// Real global parser and startup routing; only disk/network/drawing are modeled.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={};
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];
for(let p=0;p<tape.length;){const n=tape.readUInt16LE(p);blocks.push(tape.subarray(p+3,p+n+1));p+=n+2;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod');let checks=0;
const ok=(v,s)=>{assert(v,s);checks++;};
const put=(m,p,s)=>m.set(Buffer.from(s+'\0'),p);
const str=(m,p)=>{let s='';while(m[p])s+=String.fromCharCode(m[p++]);return s;};
for(const eol of ['\n','\r','\r\n'])for(const initial of [0,2,8,10,255])for(const a of ['0','1','','2','01','1x'])for(const w of ['0','1','','9']){
 const u=makeCpu([],bios,S,{image:blocks[3]});u.m.set(blocks[5],0xc000);u.m[S.flag1]=initial;
 put(u.m,S.cfg_file_here,['; comment','[Settings]','Autoconnect='+a,'KeepWifi='+w,'Default=1','Name=x','Autoconnect=0','KeepWifi=0'].join(eol));
 u.call(S.cfg_global_settings,{hl:S.cfg_file_here});
 let expected=initial;if(a==='0'||a==='1')expected=(expected&~2)|(a==='0'?2:0);if(w==='0'||w==='1')expected=(expected&~8)|(w==='1'?8:0);
 ok(u.m[S.flag1]===expected,'exact boolean values, other bits and profile lines preserved');
}
for(const text of ['','Default=1\nAutoconnect=0','[Settings]x\nKeepWifi=0','Autoconnect=0\nKeepWifi=0']){
 const u=makeCpu([],bios,S,{image:blocks[3]});u.m.set(blocks[5],0xc000);u.m[S.flag1]=8;put(u.m,S.cfg_file_here,text);
 u.call(S.cfg_global_settings,{hl:S.cfg_file_here});ok(u.m[S.flag1]===8,'legacy/missing section preserves options');
}
for(const live of [false,true])for(const a of [0,1])for(const w of [0,1]){
 const banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(blocks[5]);let active=3,reads=0,endpoint='';
 const u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
  if(pc===S.get_status_ftp)return {ret:true,z:live,a:live?0:52};
  if(pc===S.cfg_read_file){reads++;const text=`[Settings]\nAutoconnect=${a}\nKeepWifi=${w}\n\nDefault=1\nName=Default\nHost=new.host\nPort=21\nUser=u\nPass=\nFile=\nStart=\n`;put(r.m,S.cfg_file_here,text);return {ret:true,carry:false,hl:S.cfg_file_here,bc:text.length};}
  if([S.cfg_show_settings,S.resume_directory_screen].includes(pc))return {ret:true};
  if(pc===S.auto_login||pc===S.key_loop){endpoint=pc===S.auto_login?'login':'idle';return {ret:true};}
 }});
 u.m.set(banks[3],0xc000);u.m[S.PAGE128_STATE]=19;u.m[S.flag1]=8;u.m[S.flag_dir]=1;u.m[S.startup_cfg_pending]=1;put(u.m,S.host_url,'live.host');
 u.call(S.startup_connection);
 ok(reads===1&&active===3,'one startup read with original bank restored');
 ok((u.m[S.flag1]&10)===((a?0:2)|(w?8:0)),'global options applied even to live session');
 ok(endpoint===(live||!a?'idle':'login'),'Autoconnect controls startup login');
 ok(str(u.m,S.host_url)===(live?'live.host':'new.host'),'live session retains profile, disconnected uses default');
 ok(u.m[S.startup_cfg_pending]===0,'startup settings consumed once');
}
console.log({checks});
