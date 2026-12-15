const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const esx=process.argv[2]==='esx',S={},blocks=[];
for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const tap=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap');
for(let p=0;p<tap.length;){const n=tap.readUInt16LE(p);blocks.push(tap.subarray(p+3,p+n+1));p+=n+2;}
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
// The old bug cleared ROM coordinates #0000 rather than the top bitmap rows.
{
 const u=makeCpu([],[],S,{image:blocks[3],hook(pc,r){
  if(pc===S.PRINTHL||pc===S.CHAR)return {ret:true};
 }});
 u.m.fill(0x81,0,0x6000);u.call(S.print_title);
 ok(u.m.slice(0,0x4000).every(v=>v===0x81),'title never writes into ROM');
 for(let y=0;y<192;y++){
  const p=0x4000+((y&192)<<5)+((y&7)<<8)+((y&56)<<2);
  ok(u.m.slice(p,p+32).every(v=>v===(y<16?0:0x81)),'title clears exactly top sixteen pixel rows');
 }
}
// Long filter masks are truncated for display only and never touch status right.
{
 let writes=[];const u=makeCpu([],[],S,{image:blocks[3],hook(pc,r){
  if(pc===S.PRINTHL){let t='';for(let p=r.de;r.m[p];p++)t+=String.fromCharCode(r.m[p]);writes.push({at:r.hl,text:t});return {ret:true};}
 }});u.m.set(blocks[5],0xc000);u.m[S.flag_dir]=1;
 const mask='x'.repeat(31);u.m.set(Buffer.from(mask+'\0'),S.filter_mask);
 u.m.fill(3,0x5ad0,0x5ad9);u.m.fill(2,0x5ad9,0x5ae0);
 u.call(S.filter_status_bank);
 ok(writes.every(w=>w.at===S.txt_adr_edit_zone1&&w.text.length<=32),'all filter output stays left');
 ok(writes.at(-1).text.endsWith('~'),'truncation is visible');
 ok(Buffer.from(u.m.slice(S.filter_mask,S.filter_mask+31)).toString()===mask,'stored mask stays complete');
 ok(u.m.slice(0x5ad0,0x5ad9).every(v=>v===3)&&u.m.slice(0x5ad9,0x5ae0).every(v=>v===2),'Found/Marked colours untouched');
 for(const field of [S.input_colour_active,S.batch_active]){
  writes=[];u.m[field]=1;u.call(S.filter_status_bank);ok(writes.length===0,'dialog/transfer takes precedence');u.m[field]=0;
 }
}
// Dialog colours must not erase the independent activity cell.
{
 const u=makeCpu([],[],S,{image:blocks[3]});u.m.set(blocks[5],0xc000);
 for(const indicator of [7,47,31,55])for(const ink of [3,6,7]){
  u.m[0x5aff]=indicator;u.call(S.input_colour_rows,{a:ink});
  ok(u.m[0x5aff]===indicator,'dialog preserves activity cell');
  ok(u.m.slice(0x5ae0,0x5aff).every(v=>v===ink),'input row retains requested colour');
 }
 u.call(S.wifi_wait);ok(u.m[0x5aff]===47,'Wi-Fi indicator cyan');
 u.call(S.input_closed_bank);ok(u.m[0x5aff]===47,'closing dialog does not extinguish Wi-Fi');
 u.call(S.wifi_unwait);ok(u.m[0x5aff]===7,'explicit end extinguishes indicator');
}
// Help restores cached upper status even offline; no AT commands for repaint.
for(const initialized of [false,true])for(const status of [50,51,52,53,85]){
 const texts=[],chars=[];const u=makeCpu([],[],S,{image:blocks[3],hook(pc,r){
  if([S.send_string,S.get_status_ftp,S.auto_login].includes(pc))throw Error('help repaint contacted ESP');
  if(pc===S.PRINTHL||pc===S.PRINT){let t='';for(let p=r.de;r.m[p];p++)t+=String.fromCharCode(r.m[p]);texts.push(t);return {ret:true};}
  if(pc===S.CHAR){chars.push([r.hl,r.a]);return {ret:true};}
 }});u.m.set(blocks[5],0xc000);u.m[S.flag1]=initialized?64:0;u.m[S.flag1+7]=14;u.m[S.flag1+2]=16;
 u.m[S.status_byte]=status;u.m.set(Buffer.from('test.example\0'),S.current_host);u.m.set(Buffer.from('OK\0'),S.current_login);
 u.call(S.help_restore_status);
 ok(texts.includes('test.example')&&texts.includes('OK'),'help redraws saved host/login');
 ok(texts.some(t=>t.includes('STATUS')),'help redraws status label');
 ok(texts.some(t=>t.trim()==='14')===initialized,'help shows actual known UART speed');
 ok(chars.length===1&&chars[0][0]===S.txt_adr_speed_login+35&&chars[0][1]===(status<=53?status:63),'help status number or unknown marker');
}
console.log({checks});
