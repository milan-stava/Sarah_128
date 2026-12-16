// Execute the experimental wrapper with the NextZXOS ROM endpoint modeled.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const S={};
for(const m of fs.readFileSync('build/next-browser.sym','utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const nex=fs.readFileSync('build/SARA_BROWSER.NEX'),image=Buffer.alloc(0x6000);
nex.copy(image,0x2000,512,512+0x4000);
nex.copy(image,0,512+0x8000,512+0xa000);
// Exercise the real pager as well as the ROM handoff. A logical bank number
// in PAGE128_STATE alone does not tell us which physical RAM the ROM sees.
assert.equal(nex[139],21);
for(const [logical,physical] of [0,17,2,18,19,5,20,21].entries()){
 const writes=[];
 const cpu=makeCpu([],[],S,{image,onOut(port,value){writes.push([port,value]);}});
 cpu.call(S.PAGE128,{a:logical});
 if([2,6,7].includes(logical))assert.equal(nex[18+physical],1);
 assert.equal(cpu.m[S.PAGE128_STATE],16+logical);
 assert.deepStrictEqual(writes,[[0x243b,0x56],[0x253b,physical*2],
                                [0x243b,0x57],[0x253b,physical*2+1]]);
}
for(const success of [true,false]){
 const paging=[],pages=[];let calls=0,errors=0,drive=0,redraw=0;
 let highBank=nex[139]>>3,border=7;
 const u=makeCpu([],[],S,{image,onOut(port,a){
   if((port&255)===0xfe){border=a;return;}
   if(port===0xdffd){highBank=a&15;return;}
   assert.equal(port,0x7ffd);
   assert.equal(highBank,0);
   paging.push(a);
 },
  hook(pc,r){
   if(r.m[pc]===0xed&&r.m[pc+1]===0x91){
    assert.equal(r.m[pc+2],0x53);
    pages.push(r.m[pc+3]);
    r.m.fill(0,pc,pc+4);
   }
   if(r.m[pc]===0xed&&r.m[pc+1]===0x56)r.m[pc]=r.m[pc+1]=0;
   if(pc===0x1ba){
    calls++;
    assert.deepStrictEqual(paging,[7]);assert.deepStrictEqual(pages,[11]);assert.equal(r.m[0x5b5c],7);
    assert.equal(r.iy,0x5c3a);assert.equal(r.a,0);
    assert.deepStrictEqual([...r.m.slice(r.hl,r.hl+4)],[2,42,58,255]);
    assert.equal(r.de,S['next_browser_directory.help']);
    return {ret:true,carry:success,a:3,ix:0};
   }
   if(pc===S.PAGE128){assert.equal(r.a,19);assert.deepStrictEqual(paging,[7,16]);assert.deepStrictEqual(pages,[11,32]);return {ret:true};}
   if(pc===S.GetSetDrive){drive++;assert.equal(r.ix,S.flag1);return {ret:true};}
   if(pc===S['resume_directory_screen.cached']){redraw++;return {ret:true};}
   if(pc===S.display_error){errors++;assert.equal(r.m[S.esx_last_error],3);return {ret:true};}
   if([S.print_ez2,S.set_3_5mhz,S.cls_4000,S.print_screen_layout,S.print_title,S.menu_bank_call].includes(pc))return {ret:true};
  }
 });
 u.m[S.PAGE128_STATE]=19;u.m[S.flag_dir]=1;
 assert.equal(u.call(S.next_browser_directory).a,0);
 assert.equal(border,0);
 assert.equal(calls,1);assert.equal(drive,1);assert.equal(redraw,1);assert.equal(errors,success?0:1);
}
console.log('Direct Browser wrapper: success and error paths passed');
for(const failAttach of [true,false]){
 const services=[],ports=[];
 const cpu=makeCpu([],[],S,{image,onOut(port,a){ports.push([port,a]);},hook(pc,r){
  if(pc===S.set_3_5mhz)return {ret:true};
  if(r.m[pc]===0xed&&r.m[pc+1]===0x56)r.m.fill(0,pc,pc+2);
  if(pc===8){
   const address=r.stack[r.stack.length-1]++;
   assert(address>=0x6000&&address<0x8000);
   if(!services.length){
    assert.equal(r.ix,S.exp_name);
    assert.deepStrictEqual(ports,[]);
   }else{
    assert.deepStrictEqual(ports,[[0x7ffd,16]]);
    assert.equal(r.m[0x5b5c],16);
   }
   services.push(r.m[address]);
   return {ret:true,carry:failAttach,a:5};
  }
  if(pc===S.esx_launch_error)return {ret:true};
 }});
 cpu.call(S.next_load_tap);
 assert.deepStrictEqual(services,failAttach?[0x8b]:[0x8b,0x90]);
}
console.log('Original TAP handoff and error returns passed');
