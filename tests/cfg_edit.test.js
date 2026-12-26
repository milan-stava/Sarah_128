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
function run(file,key,index=0,{cancel=false,name='New profile',fail=false,invalid=false,readFailure=false}={}){
 let u,saves=0,loads=0,keys=[...Array(index).fill(10),key.charCodeAt(0),1],messages=[],original=file;
 u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if([S.send_string,S.auto_login].includes(pc))throw Error('editing may not access FTP');
  if(pc===S.cfg_read_file){if(++loads>1&&readFailure)return {ret:true,carry:true};put(r.m,S.cfg_file_here,file);return {ret:true,carry:false,hl:S.cfg_file_here,bc:file.length};}
  if(pc===S.cfg_write_file){saves++;if(!fail)file=str(r.m,S.cfg_file_here);return {ret:true,carry:fail};}
  if(pc===S.KEYSCAN){assert(keys.length,'unexpected key wait');return {ret:true,a:keys.shift()};}
  if(pc===S.input_line_edit_limit){assert.equal(r.bc&255,31);put(r.m,S.INPBUFF,name);return {ret:true,z:cancel,hl:S.INPBUFF,bc:name.length};}
  if([S.cfg_draw_profiles,S.cfg_draw_cursor,S.cfg_hide_cursor,S.cfg_scroll,S.cfg_clear_window,S.cfg_show_settings,S.PRINTHL,S.PRINT,S.akey1].includes(pc))return {ret:true};
  if(pc===S.print_ez1){messages.push(str(r.m,r.de));return {ret:true};}
 }});
 u.m.set(blocks[5],0xc000);put(u.m,S.host_url,invalid?'':'current.host');put(u.m,S.var_user,'current-user');put(u.m,S.var_pasw,'current-pass');put(u.m,S.ftp_port,'2121');put(u.m,S.var_name,'current.tap');word(u.m,S.var_start,24576);
 const before=u.m.slice(S.var_name,S.cfg_name),port=u.m.slice(S.ftp_port,S.ftp_port+6);
 const r=u.call(S.cfg_browser);
 assert.equal(r.a,0);assert.deepEqual(u.m.slice(S.var_name,S.cfg_name),before);assert.deepEqual(u.m.slice(S.ftp_port,S.ftp_port+6),port);checks+=3;
 return {file,saves,messages,original,u};
}
const first=profile('First','one',1),second=profile('Second','two',0),third=profile('Third','three',1);
{
 const rows=[],u=makeCpu([],bios,S,{image:blocks[3],hook(pc,r){
  if(pc===S.cfg_clear_window)return {ret:true};
  if(pc===S.PRINTHL){if(r.de===S.cfg_marker)rows.push(str(r.m,r.de));return {ret:true};}
 }});
 u.m.set(blocks[5],0xc000);
 put(u.m,S.cfg_file_here,second+profile('A'.repeat(31),'one',1)+profile('Other','two',0));
 u.call(S.cfg_draw_profiles);
 assert.deepEqual(rows,[' Second','*'+'A'.repeat(31),' Other']);
 checks++;
}
for(const index of [0,1,2]){
 const x=run('; untouched header\r\n'+first+second+third,'s',index);
 assert.equal(x.saves,1);assert(x.file.startsWith('; untouched header\r\n'));
 for(const [i,p] of [first,second,third].entries())if(i!==index)assert(x.file.includes(p),'other profile byte-for-byte unchanged');
 assert(x.file.includes('Host=current.host\r\nPort=2121\r\nUser=current-user\r\nPass=current-pass\r\nFile=current.tap\r\nStart=24576\r\n'));
 checks+=5;
}
for(const index of [0,1,2]){
 const x=run(first+second+third,'d',index);
 assert.equal(x.saves,1);assert.equal((x.file.match(/Default=1/g)||[]).length,1);
 assert(x.file.includes('Default=1\r\nName='+['First','Second','Third'][index]));
 assert(!x.file.includes('current.host'));checks+=4;
}
for(const ending of ['\r\n','\n','','\r\n\r\n\r\n\r\n']){
 const src=first.trimEnd()+ending,x=run(src,'a');
 assert(x.file.startsWith(first.trimEnd()+'\r\n\r\n\r\nDefault=0'));assert(x.file.includes('Default=0\r\nName=New profile\r\nHost=current.host'));
 assert.equal(x.saves,1);checks+=3;
}
for(const key of ['s','a','d']){
 const x=run(first+second,key,0,{fail:true});assert.equal(x.file,x.original);assert.equal(x.saves,1);checks+=2;
}
for(const option of [{cancel:true},{name:'bad\r\nHost=evil'},{invalid:true}]){
 const x=run(first,'a',0,option);assert.equal(x.file,first);assert.equal(x.saves,0);checks+=2;
}
{
 const x=run(Array.from({length:32},(_,i)=>profile('p'+i)).join(''),'a');assert.equal(x.file,x.original);assert.equal(x.saves,0);checks+=2;
}
{
 const file=first+';'+ 'x'.repeat(S.cfg_capacity-first.length-1),x=run(file,'a');assert.equal(x.file,file);assert.equal(x.saves,0);checks+=2;
}
{
 const x=run(first.replace('Default=1\r\n',''),'d');assert(x.file.startsWith('\r\nDefault=1\r\nName=First'));checks++;
}
{
 const src=second.replace('File=old.tap','File=').replace('Start=1','Start=');
 const x=run(src,'d');assert.equal(x.file,src.replace('Default=0','Default=1'));checks++;
}
{
 const x=run(first,'s',0,{readFailure:true,fail:true});assert.equal(x.file,first);assert.equal(x.saves,1);checks+=2;
}
for(const ending of ['\r\n','\n','\r\n\r\n\r\n\r\n']){
 const src=first.trimEnd()+ending+second;
 let x=run(src,'s',1);
 assert(x.file.startsWith(first.trimEnd()+'\r\n\r\n\r\nDefault=0\r\nName=Second'));
 x=run(x.file,'s',1);
 assert(x.file.startsWith(first.trimEnd()+'\r\n\r\n\r\nDefault=0\r\nName=Second'));
 x=run(x.file,'d',1);
 assert(x.file.includes('Start=1\r\n\r\n\r\nDefault=1\r\nName=Second'));checks+=3;
}
for(const key of ['s','a','d']){
 const header='[Settings]\r\nAutoconnect=0\r\nKeepWifi=1\r\n\r\n';
 const x=run(header+first+second,key);
 assert.equal(x.saves,1);assert(x.file.startsWith(header),'profile edits preserve global settings verbatim');checks+=2;
}
console.log({checks});
