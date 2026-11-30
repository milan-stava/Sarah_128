// Verify actual tape payloads and isolation of the BIOS-only integration.
const fs=require('fs'), cp=require('child_process'), assert=require('assert');
let checks=0;
const ok=(v,m)=>{assert(v,m);checks++;};
function tape(bytes){const out=[];for(let p=0;p<bytes.length;){ok(p+2<=bytes.length,'TAP length');const n=bytes.readUInt16LE(p);p+=2;ok(n>=2&&p+n<=bytes.length,'TAP block range');const b=bytes.subarray(p,p+n);p+=n;ok(b.reduce((a,x)=>a^x,0)===0,'TAP checksum');out.push(b);}return out;}
const bios=fs.readFileSync('WifiBios21_MB_EL.cod');ok(bios.length===566,'BIOS 2.1 size');
for(const [file,symbols] of [['SARA_LOADER.tap','directory-test.sym'],['SARA_ESX_LOADER.tap','directory-esx-test.sym']]){
 const s={};for(const m of fs.readFileSync(symbols,'utf8').matchAll(/^v[01]\.(\S+): EQU 0x([0-9a-f]+)/gmi))s[m[1]]=parseInt(m[2],16);
 const bytes=fs.readFileSync(file),b=tape(bytes);ok(b.length===6,'BASIC and two CODE pairs');ok(b[0][1]===0&&b[0].readUInt16LE(14)===10,'BASIC autostart');ok(b[2][1]===3&&b[2].readUInt16LE(14)===0x6000,'main CODE address');ok(b[4][1]===3&&b[4].readUInt16LE(14)===0xc000,'bank6 CODE address');
 const main=b[3].subarray(1,-1),bank=b[5].subarray(1,-1),offset=s.bios_start-0x6000;
 ok(main.length===0x6000,'fixed main tape span');ok(s.bios_len===566,'BIOS assembled length');ok(main.subarray(offset,offset+bios.length).equals(bios),'embedded BIOS 2.1 exact bytes');ok(bank.length===s.program_page_len&&bank.length<=16384,'bank6 size');ok(s.bios_start+bios.length<=0xbfe0,'BIOS does not overlap paging entry');
 // Isolation against HEAD was a one-off BIOS-only migration check. Later app
 // changes legitimately modify main/bank6; retain that check as an explicit mode.
 if(process.argv.includes('--bios-only')){
  const old=tape(cp.execFileSync('git',['show','HEAD:'+file]));
  ok(main.subarray(0,offset).equals(old[3].subarray(1,offset+1)),'application bytes before BIOS unchanged');ok(main.subarray(offset+bios.length).equals(old[3].subarray(1+offset+bios.length,-1)),'application bytes after BIOS region unchanged');ok(bank.equals(old[5].subarray(1,-1)),'bank6 unchanged');ok(b[1].equals(old[1]),'loader unchanged');
 }
 console.log(file+': '+bytes.length+' B, BIOS 566 B, free before BFE0 '+(0xbfe0-s.bios_start-bios.length)+' B');
}
for(const file of ['SARAH12BSD.tap','SARAH12ESX.tap']){const b=tape(fs.readFileSync(file));ok(b.length===2,'CODE-only tape pair');ok(Buffer.from(b[1]).includes(bios),'CODE-only tape embeds BIOS 2.1');}
console.log({checks});
