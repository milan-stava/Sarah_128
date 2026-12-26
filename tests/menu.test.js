// Execute real menu masks, paging and idle refresh; model only text drawing.
function menuRegression(makeCpu,image,bios,S,bank6) {
 let checks=0;
 const assert=(v,s)=>{if(!v)throw Error(s);checks++;};
 for(const original of [0,3,6]) {
  let active=original,u,cursor=0,draws=0;
  const screen=new Map(),banks=Array.from({length:8},()=>new Uint8Array(16384));banks[6].set(bank6);
  u=makeCpu([],bios,S,{image,hook(pc,r){
   if(pc===S.PAGE128){banks[active].set(r.m.slice(0xc000));active=r.a&7;r.m.set(banks[active],0xc000);r.m[S.PAGE128_STATE]=16+active;return {ret:true,a:16+active};}
   if(pc===S.CHAR){screen.set(r.hl,String.fromCharCode(r.a));return {ret:true};}
   if(pc===S.PRINTHL||pc===S.PRINT){if(pc===S.PRINTHL)cursor=r.hl;let n=0;for(let p=r.de;r.m[p];p++,n++)screen.set(cursor+n,String.fromCharCode(r.m[p]));assert((cursor&255)+n<=64,'no row spill');cursor+=n;draws++;return {ret:true};}
  }});u.m.set(banks[original],0xc000);u.m[S.PAGE128_STATE]=16+original;
  u.m[S.fdp_pointer]=0x34;u.m[S.fdp_pointer+1]=0x12;
  const row=at=>Array.from({length:64},(_,i)=>screen.get(at+i)||' ').join('');
  for(const [online,dir,closed,mb,full,nlst] of [[0,0,1,1,0,0],[1,0,0,1,0,0],[1,1,0,1,0,0],[1,1,0,1,1,0],[1,1,0,1,0,1],[1,1,1,0,0,0],[0,0,1,0,0,0]]) {
   u.m[S.flag1]=16|(online?32:0);u.m[S.flag_dir]=(dir?1:0)|(full?2:0)|(nlst?8:0);u.m[S.flag2]=mb?4:0;u.m[S.at_closed]=closed;u.m[S.status_byte]=online?51:52;
   u.call(S.print_menu);
   assert(u.m.slice(0x5840,0x58e0).every(v=>v===5),'Wi-Fi rows cyan');
   assert(u.m.slice(0x5a20,0x5a3d).every(v=>v===4)&&u.m.slice(0x5a40,0x5abc).every((v,i)=>v===(S.menu_is_bsd&&[0x4b,0x51].includes(i)?7:4)),'controls including J-go green');
   assert(u.m.slice(0x5abc,0x5ac0).every(v=>v===7),'LIST/NLST and abbr/full white');
   assert(u.m.slice(0x5a00,0x5a0a).every(v=>v===6),'Dirs/Files yellow');
   assert(u.m.slice(0x5a3d,0x5a40).every(v=>v===6),'item ordinal yellow');
   assert(u.m.slice(0x5a0a,0x5a20).every(v=>v===4),'unfiltered directory hints green');
   const first=row(S.txt_adr_menu1),second=row(S.txt_adr_menu2),third=row(S.txt_adr_meziradek),directory=row(S.txt_adr_dir_info).slice(20);
   const ftp=!!online&&!closed,ready=ftp&&!!dir;
   for(const key of ['G-cfig','H-host','E-user','SS/P-pass','SS/L-logg','Q-quit','CS+U-updt'])assert(first.includes(key),'local key '+key);
   assert(second.includes('F-file')&&third.includes('K-hlp'),'local file/help controls');
   assert(!first.includes('A-')&&!second.includes('W-')&&!second.includes('V-save'),'CFG-only options and disabled Save App absent');
   assert(second.includes(S.menu_is_bsd?'U-up':'U-uplo')===ftp&&second.includes('S-size')===ftp&&second.includes(S.menu_is_bsd?'CS/SS/D-dl':'CS/SS/D-dwnl')===ftp,'transfer availability');
   assert(second.includes('T-strt')===Boolean(S.menu_is_bsd)&&second.includes('CS+T Run Y SS+T Del N')===Boolean(S.menu_is_bsd),'both TAP/start hints BSD-only');
   assert(first.includes('O-lgof')===ftp,'logout availability');
   assert(third.includes('Z-view')===ready&&third.includes('X-scrl')===ready&&third.includes('CS/SS/M-mark')===ready,'directory actions');
   assert(third.includes('B-fltr')===(ready&&(!full||!!nlst)),'supported filtering');
   assert(third.includes('CS/SS/B-fltr')===(ready&&!full&&!nlst),'type filtering requires LIST abbr');
   assert(directory.includes('SS/I-find')===ready&&directory.includes('J-jmp')===ready&&directory.includes('R-Rr')===ready,'directory hint disappears offline');
   assert(third.slice(56)==='LISTabbr'&&third[55]===' ','listing mode visible, separated from K-hlp');
   assert(active===original&&u.m[S.fdp_pointer]===0x34&&u.m[S.fdp_pointer+1]===0x12,'paging restored');
   const before=draws;u.call(S.menu_bank_call,{bc:19});assert(draws===before,'unchanged idle does not redraw');
  }
  // Reconnect through idle refresh (without explicitly printing the screen).
  u.m[S.flag1]=48;u.m[S.flag_dir]=1;u.m[S.at_closed]=0;u.m[S.status_byte]=51;
  u.call(S.menu_bank_call,{bc:19});assert(row(S.txt_adr_menu2).includes(S.menu_is_bsd?'CS/SS/D-dl':'CS/SS/D-dwnl'),'idle restores valid commands');
  for(const [flags,mode] of [[1,'LISTabbr'],[5,'LISTfull'],[17,'NLSTabbr'],[21,'NLSTfull']]){
   u.m[S.flag_dir]=flags;const before=row(S.txt_adr_meziradek).slice(0,56);
   u.call(S.prn_lst_nlst_abbr_ful);
   assert(row(S.txt_adr_meziradek).slice(0,56)===before&&row(S.txt_adr_meziradek).slice(56)===mode,'mode changes never overwrite shortcuts');
   assert(u.m.slice(0x5abc,0x5ac0).every(v=>v===7),'mode stays white after N/SS+N');
  }
  u.m[S.flag_dir]=1;
  for(const [dirs,files] of [[0,0],[4000,5360],[9360,0],[0,9360]]){
   for(const [addr,n] of [[S.dir_counter,dirs],[S.item_file_count,files]]){u.m[addr]=n&255;u.m[addr+1]=n>>8;}
   u.call(S.print_dir_files_items);const counts=row(S.txt_adr_dir_info).slice(0,20);
   u.call(S.print_dir_menu);
   assert(row(S.txt_adr_dir_info).slice(0,20)===counts&&counts.includes('Dirs:'+dirs)&&counts.includes('Files:'+files),'counts fit reduced width without clipping');
   assert(row(S.txt_adr_dir_info).slice(20)==='R-Rr 6-Rn 7-MD BR-UD SS/I-find DEL SPC J-jmp','44-column directory hint starts at column 20');
  }
  const bankByte=(addr,value)=>{banks[6][addr-0xc000]=value;if(active===6)u.m[addr]=value;};
  for(const [mask,type,flags,colour] of [[42,0,1,6],[0,0,1,7],[42,0,3,7],[42,0,9,6],[0,1,9,7],[0,1,1,6]]) {
   bankByte(S.filter_mask,mask);bankByte(S.filter_mask+1,0);bankByte(S.filter_type,type);
   u.m[S.flag_dir]=flags;
   u.call(S.menu_bank_call,{bc:1});
   u.call(S.menu_bank_call,{bc:8});
   assert(u.m.slice(0x5a0a,0x5a20).every(v=>v===4),'filter never recolours directory shortcuts');
   assert(row(S.txt_adr_dir_info).includes('J-jmp'),'filter does not hide directory shortcuts');
   assert(u.m.slice(0x5ac0,0x5ad0).every(v=>v===colour),'filter left status colour follows effective filter');
  }
 }
 return {checks};
}
if(typeof require!=='undefined'&&typeof module!=='undefined') {
 const fs=require('fs'),vm=require('vm'),esx=process.argv[2]==='esx',S={};vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
 for(const m of fs.readFileSync(esx?'directory-esx-test.sym':'directory-test.sym','utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
 const tape=fs.readFileSync(esx?'SARA_ESX_LOADER.tap':'SARA_BSDOS_LOADER.tap'),blocks=[];for(let p=0;p<tape.length;){const n=tape[p]|tape[p+1]<<8;p+=2;blocks.push(tape.subarray(p+1,p+n-1));p+=n;}
 console.log(menuRegression(makeCpu,blocks[3],fs.readFileSync('WifiBios21_MB_EL.cod'),S,blocks[5]));
}
