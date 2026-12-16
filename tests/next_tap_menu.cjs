// Verify the paired NextBASIC/NEX build up to the NextZXOS ROM boundary.
const fs = require('fs');
const vm = require('vm');
const assert = require('assert/strict');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js', 'utf8'));
const single = process.argv.includes('--single');
const nex = fs.readFileSync(single ? 'build/SARA128.NEX' : 'build/SARAMENU.NEX');
const symbols = {};
for (const match of fs.readFileSync(single ? 'build/single.sym' : 'build/tapmenu.sym', 'utf8').matchAll(/^vnext\.(\S+): EQU 0x([0-9A-F]+)/gmi)) {
    symbols[match[1]] = parseInt(match[2], 16);
}
if (single) {
    assert.equal(nex.readUInt16LE(14),0xbfc0);
    assert.equal(nex.readUInt16LE(12),0xbfc0);
} else {
    const basic = fs.readFileSync('build/SARA128.BAS');
    assert.equal(basic.readUInt32LE(11), basic.length);
    assert.equal(basic.readUInt16LE(18), 10);
    assert.equal(basic.subarray(0,127).reduce((a,b) => a+b, 0) & 255, basic[127]);
    assert(basic.includes('.nexload SARAMENU.NEX:'));
    assert.equal(nex.readUInt16LE(14), 0);
    assert.equal(nex.readUInt16LE(12), 0x7ff0);
}
assert.equal(nex[0x41c0], 0xc3);
assert.equal(nex.readUInt16LE(0x41c1), symbols.next_basic_start);
const image = Buffer.alloc(0x6000);
nex.copy(image, 0x2000, 512, 512+0x4000);
nex.copy(image, 0, 512+0x8000, 512+0xa000);
for (const name of ['AMAUR128.TAP', '00001_Game name.tap', 'x'.repeat(251)+'.TAP']) {
    const stop = {};
    const pages = [];
    let loaded=false;
    const privatePage=Buffer.alloc(8192);
    const cpu = makeCpu([], [], symbols, {image, stackBase:65536, onOut(){}, hook(pc,r) {
        if (pc === symbols.set_3_5mhz) return {ret:true};
        if (r.m[pc]===0xed && r.m[pc+1]===0x91) {
            pages.push([r.m[pc+2], r.m[pc+3]]);
            if(single && r.m[pc+2]===0x56 && loaded){
                if(r.m[pc+3]===46) r.m.set(privatePage,0xc000);
                else r.m.fill(0,0xc000,0xe000);
            }
            r.m.fill(0,pc,pc+4);
        }
        if (r.m[pc]===0xed && r.m[pc+1]===0x56) r.m.fill(0,pc,pc+2);
        if (pc === (single ? 0x1c0 : 8)) {
            assert.equal(65536-2*r.stack.length,single ? 0xff4c : 0xdffe);
            if (single) {
                assert.equal(r.m[0x5b5c],0);
                assert.equal(r.m[0x5b67],4);
                assert.equal(r.m[0x5c3d]+256*r.m[0x5c3e],0xff4e);
                assert.equal(r.m[0x5cb2]+256*r.m[0x5cb3],65367);
                assert.equal(r.stack.at(-2),symbols['next_load_tap.report']);
            } else {
                assert.equal(r.m[r.stack[r.stack.length-1]++],0x94);
                assert.equal(r.de,0x1c0);
                assert.equal(r.bc&255,0);
            }
            const address = single ? r.hl : r.alt[4]*256+r.alt[5];
            const load=Buffer.from('\xef"c:/nextzxos/tapload.bas"','latin1');
            if(single && !loaded){
                assert.equal(address,0x4000);
                assert.deepEqual(Buffer.from(r.m.slice(address,address+load.length)),load);
                assert.equal(r.m[address+load.length],13);
                privatePage.set(r.m.slice(0xc000,0xe000));
                r.m.fill(0,0xc000,0xe000);
                r.m.fill(0,0x4000,0x5800);
                r.m.fill(0,symbols.next_tap_command,symbols.dir_list_start);
                r.m[0x5c3a]=0xff;
                loaded=true;
                return {ret:true};
            }
            assert.equal(address,single ? 0x4000 : symbols.next_tap_command);
            if (single) assert(r.m.slice(0x5800,0x5b00).every(byte=>byte===0));
            else assert(r.m.slice(0x4000,0x5b00).every(byte=>byte===0xa5));
            assert.deepEqual(pages,single ? [[0x56,46],[0x53,11],[0x56,46],[0x56,0]] : [[0x56,46],[0x53,11]]);
            const cmd = Buffer.from((single ? '' : '\xef"c:/nextzxos/tapload.bas":')+'\xf1f$="'+name+
                '":\xf1adj=1\x0e\0\0\x01\0\0:\xec1\x0e\0\0\x01\0\0\r','latin1');
            assert(symbols.next_tap_command+cmd.length<=symbols.dir_list_start);
            assert.deepEqual(Buffer.from(r.m.slice(address,address+cmd.length)),cmd);
            if (!single) throw stop;
            r.m[0x5c3a]=0x0b;
            r.m[0x5c45]=210;
            return {ret:true};
        }
        if (single && pc===symbols['next_load_tap.stop']) {
            assert.equal(r.m[0x5800],0x47);
            assert.equal(r.m[0x4011],48);
            assert.equal(r.m[0x4012],66);
            assert.equal(r.m[0x4000],82);
            assert.deepEqual([...r.m.slice(0x4014,0x4018)],[48,48,68,50]);
            throw stop;
        }
    }});
    cpu.m.fill(0xa5,0x4000,0x5b00);
    for(let i=32;i<128;i++) cpu.m[0x3c00+8*i]=i;
    cpu.m.set(Buffer.from(name+'\0'),symbols.exp_name);
    if (single) cpu.m.set([0,0xe1],0xc1b2); // RAMTOP in saved workspace
    else cpu.m[symbols['next_load_tap.basic_sp']+2]=0xe0;
    assert.throws(()=>cpu.call(symbols.next_load_tap),err=>err===stop);
}
for (const name of ['SARA128.NEX','00001_New build.NeX','x'.repeat(123)+'.nex','x'.repeat(124)+'.nex','game.nex.txt','game.tap']) {
    const cpu=makeCpu([],[],symbols,{image,hook(pc){
        if(pc===symbols.PAGE128)return {ret:true};
    }});
    cpu.m.set(Buffer.from(name),0xc000);
    const type=cpu.call(symbols.get_extension,{hl:0xc000,bc:name.length}).a;
    if (!/\.nex$/i.test(name)) {
        assert.notEqual(type,symbols.extension_nex);
        continue;
    }
    assert.equal(type,symbols.extension_nex);
    for (const error of [null,0,5]) {
        const failed=error!==null;
        const pages=[];
        let called=false,returned=false;
        const launch=makeCpu([],[],symbols,{image,onOut(){},hook(pc,r){
            if(pc===symbols.set_3_5mhz)return {ret:true};
            if(pc===symbols.esx_launch_error && name.length>127) return {ret:true};
            if(r.m[pc]===0xed && r.m[pc+1]===0x91){
                assert.equal(r.m[pc+2],0x53);
                pages.push(r.m[pc+3]);
                r.m.fill(0,pc,pc+4);
            }
            if(pc===8){
                if(called){
                    assert.equal(r.m[r.stack[r.stack.length-1]++],0x93);
                    assert.equal(r.ix,0x2345);
                    assert.equal(r.a,error);
                    assert.equal(r.bc>>8,1);
                    r.m.set(error ? [65,66,0] : [65,194],r.de);
                    return {ret:true,carry:false};
                }
                assert.equal(r.m[r.stack[r.stack.length-1]++],0x8f);
                const cmd=Buffer.from('nexload '+name+'\0','latin1');
                assert.deepEqual(Buffer.from(r.m.slice(r.ix,r.ix+cmd.length)),cmd);
                assert(r.ix+cmd.length<=symbols.dir_list_start);
                called=true;
                return {ret:true,carry:failed,a:error,hl:0x2345};
            }
            if(pc===(failed?symbols['next_load_nex.failed']:symbols.next_launch_return)){
                assert.equal(r.ix,symbols.flag1);
                if(failed) assert.deepEqual([...r.m.slice(symbols.next_tap_command,symbols.next_tap_command+3)],[65,66,0]);
                returned=true;
                return {ret:true};
            }
        }});
        launch.m.set(nex.subarray(0x4200,0x8200),0xc000);
        launch.m.set(Buffer.from(name+'\0'),symbols.exp_name);
        launch.call(symbols.esx_launch_bank,{a:type});
        if(name.length>127){assert(!called);continue;}
        assert(called && returned);
        assert.deepEqual(pages,[11,32]);
    }
}
console.log('NEX entry, TAP menu, NEX classification and .nexload handoff passed');
