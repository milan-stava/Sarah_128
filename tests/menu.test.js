// Execute real menu masks, paging and idle refresh; model only text drawing.
function menuRegression(makeCpu,image,bios,S,bank6) {
 let checks=0;
 const assert=(v,s)=>{if(!v)throw Error(s);checks++;};
 for(const original of [0,3,6]) {
  let active=original,u,cursor=0,draws=0;
  const screen=new Map(),banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
  u=makeCpu([],bios,S,{image,hook(pc,r){
   if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
   if(pc===S.PRINTHL||pc===S.PRINT){if(pc===S.PRINTHL)cursor=r.hl;let n=0;for(let p=r.de;r.m[p];p++,n++)screen.set(cursor+n,String.fromCharCode(r.m[p]));assert((cursor&255)+n<=64,'no row spill');cursor+=n;draws++;return {ret:true};}
  }});u.m.set(banks[original],0xc000);u.m[S.PAGE128_STATE]=16+original;
  u.m[S.fdp_pointer]=0x34;u.m[S.fdp_pointer+1]=0x12;
  const row=at=>Array.from({length:64},(_,i)=>screen.get(at+i)||' ').join('');
  for(const [online,dir,closed,mb,full,nlst] of [[0,0,1,1,0,0],[1,0,0,1,0,0],[1,1,0,1,0,0],[1,1,0,1,1,0],[1,1,0,1,0,1],[1,1,1,0,0,0],[0,0,1,0,0,0]]) {
   u.m[S.flag1]=16|(online?32:0);u.m[S.flag_dir]=(dir?1:0)|(full?2:0)|(nlst?8:0);u.m[S.flag2]=mb?4:0;u.m[S.at_closed]=closed;u.m[S.status_byte]=online?51:52;
   u.call(S.print_menu);
   const first=row(S.txt_adr_menu1),second=row(S.txt_adr_menu2),third=row(S.txt_adr_meziradek),directory=row(S.txt_adr_dir_info).slice(22);
   const ftp=!!online&&!closed,ready=ftp&&!!dir;
   for(const key of ['F-','A-','H-','E-','P-','Q-','G-','K-'])assert(first.includes(key),'local key '+key);
   assert(first.includes('U-up')===ftp&&first.includes('S-sz')===ftp,'transfer availability');
   assert(first.includes('T-start')===Boolean(S.menu_is_bsd),'DOS-specific T');
   assert(second.includes('W-wifi')===!!mb,'hardware-specific W');
   assert(second.includes('O-off')===ftp&&second.includes('R-read')===ftp,'FTP availability');
   assert(second.includes('D-down')===ready&&second.includes('Z-Txt')===ready,'directory actions');
   assert(second.includes('B-flt')===(ready&&(!full||!!nlst)),'supported filtering');
   assert(third.includes('CS/ssD-get')===ftp,'named download');
   assert(third.includes('CS/ssM-mark')===ready,'marking');
   assert(directory.includes('I-find')===ready&&directory.includes('Ent')===ready,'directory hint disappears offline');
   assert(active===original&&u.m[S.fdp_pointer]===0x34&&u.m[S.fdp_pointer+1]===0x12,'paging restored');
   const before=draws;u.call(S.menu_bank_call,{bc:19});assert(draws===before,'unchanged idle does not redraw');
  }
  // Reconnect through idle refresh (without explicitly printing the screen).
  u.m[S.flag1]=48;u.m[S.flag_dir]=1;u.m[S.at_closed]=0;u.m[S.status_byte]=51;
  u.call(S.menu_bank_call,{bc:19});assert(row(S.txt_adr_menu2).includes('D-down'),'idle restores valid commands');
 }
 return {checks};
}
if(typeof require!=='undefined'&&typeof module!=='undefined') {
 const fs=require('fs'),vm=require('vm'),esx=process.argv[2]==='esx',S={};vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
 for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
 const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];for(let p=0;p<tape.length;){const n=tape[p]|tape[p+1]<<8;p+=2;blocks.push(tape.subarray(p+1,p+n-1));p+=n;}
 console.log(menuRegression(makeCpu,blocks[3],fs.readFileSync('WifiBios21_MB_EL.cod'),S,blocks[5]));
}
