// Execute the assembled resident bootstrap against a model of documented
// NextZXOS calls and independent 8K RAM pages. This is not a ROM emulator.
const fs=require('fs'), vm=require('vm'), assert=require('assert/strict');
const a2=process.argv.includes('--a2');
const sym={};
for(const m of fs.readFileSync(a2?'build/dot-a2.sym':'build/dot.sym','utf8').matchAll(/^(\S+): EQU 0x([0-9A-F]+)/gmi))
    sym[m[1]]=parseInt(m[2],16);
const bin=fs.readFileSync('build/sarah');
assert.equal(bin.length,49152);
assert.deepEqual(bin.subarray(8192,32768),fs.readFileSync('build/dot-main.bin'));
assert.deepEqual(bin.subarray(32768),fs.readFileSync('build/dot-bank6.bin'));
// Extend the existing CPU model locally with the instructions needed by the
// resident bootstrap and actual stack switching between address spaces.
let src=fs.readFileSync('tests/z80-directory.js','utf8');
src=src.replace('300000000','1000000')
    .replace('port===0x253b))','port===0x253b||port===0x123b))')
    .replace('throw Error("step limit")','throw Error("step limit at "+pc.toString(16))')
    .replace('let rx=[],','const savedStacks=new Map(); let rx=[],')
    .replace('if(result.ret){pc=stack.pop();return;}','if(result.jump!=null){pc=result.jump;return;}if(result.ret){pc=stack.pop();return;}')
    .replace('case 0xed:{','case 0xed:{')
    .replace('case 0xcf:', 'case 0xdf:stack.push(pc);pc=0x18;break;case 0xcf:')
    .replace('case 0xf9:', 'case 0xe3:{const n=stack.pop();stack.push(hl());h=n>>8;l=n&255;break;}case 0xf9:')
    .replace('case 0x31:', 'case 0x33:if(m[pc++]!==0x33)throw Error("Unpaired INC SP");stack.pop();break;case 0x31:')
    .replace('if(o===0x4a||', 'if(o===0x57){a=0;z=true;pv=true;}else if(o===0x7b){const addr=word();stack=addr===0x5c3d?[65535]:savedStacks.get(addr).slice();}else if(o===0x4a||')
    .replace('m[addr]=sp&255;m[addr+1]=sp>>8;', 'm[addr]=sp&255;m[addr+1]=sp>>8;savedStacks.set(addr,stack.slice());');
vm.runInThisContext(src);
function line(n,body){
    const bytes=Buffer.from(body,'latin1');
    const head=Buffer.from([0,n,0,0]);
    head.writeUInt16LE(bytes.length,2);
    return Buffer.concat([head,bytes]);
}
function verifyTapBasic(file,name,helper){
    const expected=Buffer.concat([line(5,'\xd2"'+helper+'"\r'),line(10,'.tapein "'+name+'"\r'),line(20,'\xa3\xef\r')]);
    assert.equal(file.subarray(0,8).toString(),'PLUS3DOS');
    assert.equal(file.readUInt32LE(11),file.length);
    assert.equal(file[15],0);
    assert.equal(file.readUInt16LE(16),expected.length);
    assert.equal(file.readUInt16LE(18),5);
    assert.equal(file.readUInt16LE(20),expected.length);
    assert.equal(file[127],file.subarray(0,127).reduce((a,b)=>a+b,0)&255);
    assert.deepEqual(file.subarray(128),expected);
}
for(const fail of [-1,0,9,16,19,21,22,23,24,...(a2?[25,26,27,28]:[])]){
    const orig=[11,4,5,0,1], mmu=orig.slice(), allocated=[],freed=[];
    const pages=new Map(),screen=Buffer.alloc(6912,0x71);
    for(let i=0;i<5;i++)pages.set(orig[i],Buffer.alloc(8192,0x30+i));
    const pageIDs=Array.from({length:16},(_,i)=>200-i*3);
    let reg=0,reads=0,entered=false,api=0,installed=false,exited=false,commandClosed=false;
    const launch=fail>=25;
    const type=fail===27?0:fail===28?10:2;
    const name=type===0?'AMAUR128.TAP':type===10?'NEW GAME.NEX':'00001_Game name.SNA';
    const stub=type===0?'launch_bas_stub':type===10?'launch_nex_stub':'launch_snap_stub';
    const arg=type===0?'SARA00.BAS':type===10?'nexload '+name:name;
    const progAddr=0x5d20;
    const cpu=makeCpu([],[],{bios_start:0xe000},{stackBase:65536,
        onIn(port){if(port===0x123b)return 0;assert.equal(port,0x253b);return reg===0x52?10:reg===7?2:reg===0x69?0:mmu[reg-0x53];},
        onOut(port,value){if(port===0x243b)reg=value;else if(port===0x253b && reg>=0x53 && reg<=0x57)map(reg,value);},
        hook(pc,r){
            if(r.m[pc]===0xed && r.m[pc+1]===0x92){
                const nr=r.m[pc+2];
                if(nr>=0x53&&nr<=0x57)map(nr,r.a);
                return {jump:pc+3};
            }
            if(pc===0x18){
                assert(launch);
                assert.equal(r.stack.length,2); // BASIC error stack, RST
                assert.deepEqual(mmu,orig);
                assert.deepEqual(freed,allocated);
                assert(commandClosed);
                assert.equal(r.iy,0x5c3a);
                assert.equal(r.bc,sym[stub+'_end']-sym[stub]+264);
                assert.equal(r.m[r.stack.at(-1)]+256*r.m[r.stack.at(-1)+1],0x30);
                r.stack[r.stack.length-1]+=2;
                installed=true;
                if(fail===26)throw new Error('simulated BC_SPACES error after cleanup');
                return {ret:true,de:progAddr};
            }
            if(a2 && pc===sym.dot_handoff){
                assert.equal(r.stack.length,1); // exact DOT entry stack
            }
            if(pc===0x20){
                assert(launch&&commandClosed);
                assert.equal(r.hl,progAddr);
                assert.deepEqual(Buffer.from(r.m.slice(r.hl,r.ix)),bin.subarray(sym[stub]-0x2000,sym[stub+'_end']-0x2000));
                assert.equal(Buffer.from(r.m.slice(r.ix,r.ix+arg.length)).toString(),arg);
                assert.equal(r.m[r.ix+arg.length],type===2?255:0);
                exited=true;
                r.stack.pop();
                return {jump:r.hl};
            }
            if(pc===8){
                const op=r.m[r.stack[r.stack.length-1]++];
                if(op===0x88)return {ret:true,a:0,bc:0x4e58,carry:false};
                if(op===0x89){
                    assert(launch);
                    return {ret:true,carry:false,a:0x10};
                }
                if(op===0xac){
                    assert(launch);
                    assert.equal(Buffer.from(r.m.slice(r.hl,r.hl+256)).toString().split('\0')[0],name);
                    return {ret:true,carry:false};
                }
                if(exited){
                    assert.equal(op,type===0?0x90:type===10?0x8f:0x94);
                    if(type===2){
                        assert.equal(r.de,0xfd);
                        assert.equal(r.bc&255,7);
                        assert.equal(r.alt[4]*256+r.alt[5],r.ix);
                    }else if(type===0)assert.equal(r.a,42);
                    throw Error('native launcher took control');
                }
            if(op===0x94){
                    if(r.de===0x1ba){
                        assert.deepEqual(mmu,orig);
                        assert.equal(r.bc&255,7);
                        assert.equal(r.iy,0x5c3a);
                        assert.equal(r.alt[4]*256+r.alt[5],0x4000);
                        r.m.fill(0x15,0x4000,0x5b00);
                        return {ret:true,carry:true};
                    }
                    assert.equal(r.de,0x1bd);
                    assert.equal(r.bc&255,7);
                    assert.deepEqual(mmu,orig);
                    if(r.alt[5]===1){
                        if(api++===fail)return {ret:true,carry:false};
                        const id=pageIDs[allocated.length];allocated.push(id);
                        return {ret:true,carry:true,de:id};
                    }
                    assert.equal(r.alt[5],3);
                    freed.push(r.alt[3]);
                    return {ret:true,carry:true};
                }
                if(op===0x8d){
                    assert.equal(allocated.length,0);
                    assert.equal(r.carry,false);
                    return {ret:true,a:6,carry:fail===16||fail===23||fail===24};
                }
                if(op===0x9a){
                    if(launch&&entered){
                        assert.equal(type,0);
                        assert.equal(r.bc>>8,6);
                        assert.equal(Buffer.from(r.m.slice(r.hl,r.hl+11)).toString(),'SARA00.BAS\0');
                        return {ret:true,a:4,carry:false};
                    }
                    assert.equal(r.hl,0x4000);
                    assert.equal(r.ix,0x4000);
                    assert.equal(Buffer.from(r.m.slice(r.hl,r.hl+16)).toString().split("\0")[0],
                        bin.includes(Buffer.from("C:/DOT/sarahd5\0"))?"C:/DOT/sarahd5":"C:/DOT/sarah");
                    assert.equal(r.bc>>8,1);
                    return {ret:true,a:6,carry:fail===16};
                }
                if(op===0x9f){
                    assert.equal(r.a,6);
                    assert.equal(r.bc,0);
                    assert.equal(r.de,8192);
                    assert.equal(r.hl&255,0);
                    return {ret:true,carry:fail===24,bc:0,de:8192};
                }
                if(op===0x9b){
                    if(launch&&entered&&r.a===4)return {ret:true,carry:false};
                    assert.equal(r.a,6);
                    if(launch){
                        assert.deepEqual(mmu,orig);
                        assert.deepEqual(freed,allocated);
                        commandClosed=true;
                    }
                    return {ret:true,carry:false};
                }
                if(op===0x9e){
                    assert.equal(type,0);
                    assert.equal(r.a,4);
                    verifyTapBasic(Buffer.from(r.m.slice(r.hl,r.hl+r.bc)),name,'SARA00.BAS');
                    return {ret:true,carry:false};
                }
                if(op===0x9d){
                    assert.equal(r.a,6);assert.equal(r.hl,0xc000);assert.equal(r.bc,8192);
                    const n=reads++;
                    if(fail===17+n)return {ret:true,carry:true};
                    if(fail===22&&n===4)return {ret:true,carry:false,bc:100};
                    r.m.set(bin.subarray(8192+n*8192,16384+n*8192),0xc000);
                    return {ret:true,carry:false,bc:8192};
                }
                throw Error('Unexpected DOS call '+op);
            }
            if(pc===sym['vdot.start_ldir'] && !entered){
                entered=true;
                assert.deepEqual(mmu.slice(0,3),pageIDs.slice(0,3));
                assert.deepEqual(Buffer.from(r.m.slice(0x6000,0xc000)),bin.subarray(8192,32768));
                assert.deepEqual([...r.m.slice(0x2010,0x2014)],pageIDs.slice(5,9));
                assert.deepEqual([...r.m.slice(0x201c,0x201e)],pageIDs.slice(3,5));
                r.m.fill(0x42,0x4000,0x5b00);
                if(launch){
                    r.m[sym['vdot.DefaultDrive']]=0x10;
                    r.m.set(Buffer.from(name+'\0'),sym['vdot.exp_name']);
                    r.m.set([0x3e,type,0xcd,0x3e,0x20,0xc3,0x41,0x20],0x6000);
                    return {jump:0x6000};
                }
                r.m.set([0xcd,0x26,0x20,0xc3,0x03,0x20],0x6000);
                return {jump:0x6000};
            }
        }});
    function map(nr,id){
        const index=nr-0x53,addr=0x6000+index*8192;
        pages.set(mmu[index],Buffer.from(cpu.m.slice(addr,addr+8192)));
        cpu.m.set(pages.get(id)||Buffer.alloc(8192),addr);
        mmu[index]=id;
    }
    cpu.m.set(bin.subarray(0,8192),0x2000);
    for(let i=0;i<5;i++)cpu.m.set(pages.get(orig[i]),0x6000+i*8192);
    cpu.m.set(screen,0x4000);
    cpu.m.set(Buffer.from('sarahd3\0'),0x5d00);
    if(launch){
        cpu.m.set([progAddr&255,progAddr>>8],0x5c53);
        cpu.m.set([(progAddr+8)&255,progAddr>>8],0x5c4b); // existing BASIC allowed
    }
    if(fail===26){
        assert.throws(()=>cpu.call(0x2000,{bc:0x5d00}),/simulated BC_SPACES error after cleanup/);
        assert.equal(cpu.m[0x5c42],0);
    }else if(launch){
        assert.throws(()=>cpu.call(0x2000,{bc:0x5d00}),/native launcher took control/);
    }else{
        const result=cpu.call(0x2000,{bc:0x5d00});
        assert.equal(result.carry,fail!==-1&&fail!==23);
    }
    assert.equal(entered,fail===-1||fail===23||launch);
    assert.equal(installed,launch);
    assert.equal(exited,launch&&fail!==26);
    assert.deepEqual(freed,allocated);
    assert.deepEqual(mmu,orig);
    assert.deepEqual(Buffer.from(cpu.m.slice(0x4000,0x5b00)),screen);
    for(let i=0;i<5;i++) assert(cpu.m.slice(0x6000+i*8192,0x8000+i*8192).every(v=>v===0x30+i));
}
// Exercise the actual resident file-open/close entry points. The caller's
// live DOS handle (not in Sarah's table) must never be closed.
{
    const calls=[];
    const cpu=makeCpu([],[],{bios_start:0xe000},{hook(pc,r){
        if(pc!==8)return;
        const op=r.m[r.stack[r.stack.length-1]++];
        calls.push(op);
        if(op===0x9a){assert.equal(r.hl,0x6100);return {ret:true,a:4,carry:false};}
        assert.equal(op,0x9b);assert.equal(r.a,4);
        return {ret:true,carry:false};
    }});
    cpu.m.set(bin.subarray(0,8192),0x2000);
    cpu.m.set([0xdd,0x21,0,0x61,0xcd,0x20,0x20,0xc9],0x6000);
    assert.equal(cpu.call(0x6000).a,4);
    assert.equal(cpu.m[sym.handles+4],1);
    assert(cpu.call(0x2023,{a:7}).carry);
    assert(!cpu.call(0x2023,{a:4}).carry);
    assert.equal(cpu.m[sym.handles+4],0);
    assert(cpu.call(0x2023,{a:4}).carry);
    assert.deepEqual(calls,[0x9a,0x9b]);
}
if(a2){
    // Both terminal paths obey the configured KeepWifi flag. Only the
    // disconnecting path may send QUIT and CIPCLOSE.
    for(const launch of [false,true]){
        for(const keepWifi of [false,true]){
            for(const connected of [false,true]){
                const calls=[];
                const cpu=makeCpu([],[],{bios_start:0xe000},{hook(pc,r){
                    if(pc===sym['vdot.set_3_5mhz']){
                        calls.push('speed');
                        return {ret:true};
                    }
                    if(pc===sym['vdot.ftp_control_ready']){
                        calls.push('status');
                        return {ret:true,z:!connected};
                    }
                    if(pc===sym['vdot.send_ftp_command']){
                        calls.push('QUIT');
                        assert.equal(r.hl,sym['vdot.ftp_quit']);
                        assert.equal(r.de,221);
                        assert.equal(r.a,0);
                        return {ret:true,carry:false};
                    }
                    if(pc===sym['vdot.at_send_ok']){
                        calls.push('CIPCLOSE');
                        assert.equal(r.hl,sym['vdot.at_cipclose5']);
                        return {ret:true,carry:false};
                    }
                    if(pc===0x2003||pc===0x2041){
                        assert.equal(pc,launch?0x2041:0x2003);
                        calls.push('exit');
                        return {ret:true};
                    }
                }});
                cpu.m.set(bin.subarray(8192,32768),0x6000);
                cpu.m[sym['vdot.flag1']]=keepWifi?8:0;
                cpu.call(sym[launch?'vdot.next_exit_launch':'vdot.next_exit']);
                const expected=keepWifi?['exit']:connected?['speed','status','QUIT','CIPCLOSE','exit']:['speed','status','exit'];
                assert.deepEqual(calls,expected);
            }
        }
    }
    console.log('DOT A2 Q and launch respect KeepWifi');
    const cases=[
        {type:0,name:'AMAUR128.TAP'},
        {type:0,name:'00001_Game name.TAP',collisions:12},
        {type:0,name:'test.TAP',collisions:100,err:true},
        {type:0,name:'test.TAP',short:true,err:true},
        {type:0,name:'test.TAP',writeError:true,err:true},
        {type:0,name:'test.TAP',closeError:true,err:true},
        {type:0,name:'test.TAP',openError:true,err:true},
        {type:2,name:'00001_Game name.SNA'},
        {type:1,name:'GIHERO.z80'},
        {type:10,name:'00001_New build.NEX'},
        {type:0,name:'x'.repeat(251)+'.TAP'},
        {type:0,name:'x'.repeat(252)+'.TAP',err:true},
        {type:10,name:'x'.repeat(123)+'.NEX'},
        {type:10,name:'x'.repeat(124)+'.NEX',err:true},
        {type:10,name:'test.NEX',currentDrive:0x18,err:true},
        {type:0,name:'a"b.TAP',err:true},
        {type:1,name:'a?b.Z80',err:true},
        {type:2,name:'a/b.SNA',err:true},
        {type:2,name:'a\x01b.SNA',err:true},
        {type:2,name:'missing.SNA',missing:true,err:true},
        {type:2,name:'test.SNA',nonempty:true},
        {type:5,name:'test.TRD',err:true}
    ];
    for(const t of cases){
        const ops=[];
        let opened=0,helper;
        const cpu=makeCpu([],[],{bios_start:0xe000},{hook(pc,r){
            if(pc!==8)return;
            const op=r.m[r.stack[r.stack.length-1]++];
            ops.push(op);
            if(op===0xac){
                assert.equal(Buffer.from(r.m.slice(r.hl,r.hl+256)).toString().split('\0')[0],t.name);
                return {ret:true,carry:!!t.missing};
            }
            if(op===0x89)return {ret:true,carry:false,a:t.currentDrive||0x10};
            if(op===0x9a){
                assert.equal(r.bc>>8,6);
                helper=`SARA${String(opened).padStart(2,'0')}.BAS`;
                assert.equal(Buffer.from(r.m.slice(r.hl,r.hl+11)).toString(),helper+'\0');
                if(t.openError)return {ret:true,carry:true,a:8};
                if(opened++<(t.collisions||0))return {ret:true,carry:true,a:18};
                return {ret:true,carry:false,a:4};
            }
            if(op===0x9e){
                assert.equal(r.a,4);
                verifyTapBasic(Buffer.from(r.m.slice(r.hl,r.hl+r.bc)),t.name,helper);
                return {ret:true,carry:!!t.writeError,bc:r.bc-(t.short?1:0)};
            }
            if(op===0x9b){
                assert.equal(r.a,4);
                return {ret:true,carry:!!t.closeError};
            }
            if(op===0xad){
                assert(t.short||t.writeError);
                assert.equal(Buffer.from(r.m.slice(r.hl,r.hl+11)).toString(),helper+'\0');
                return {ret:true,carry:false};
            }
            throw Error('unexpected launch API '+op);
        }});
        cpu.m.set(bin.subarray(0,8192),0x2000);
        cpu.m.set(bin.subarray(8192,32768),0x6000);
        cpu.m.set(Buffer.from(t.name+'\0','latin1'),sym['vdot.exp_name']);
        cpu.m[sym['vdot.DefaultDrive']]=0x10;
        cpu.m.set([0,0x5d],0x5c53);
        cpu.m.set([t.nonempty?4:0,0x5d],0x5c4b);
        const basic=Buffer.from(cpu.m.slice(0x5c00,0x5e00));
        const res=cpu.call(0x203e,{a:t.type});
        assert.deepEqual(Buffer.from(cpu.m.slice(0x5c00,0x5e00)),basic);
        assert.equal(res.carry,!!t.err,JSON.stringify(t));
        if(!t.err){
            const arg=cpu.m[sym.launch_arg]+256*cpu.m[sym.launch_arg+1];
            const expected=t.type===0?helper:t.type===10?'nexload '+t.name:t.name;
            assert.equal(Buffer.from(cpu.m.slice(arg,arg+expected.length)).toString(),expected);
            assert.equal(cpu.m[arg+expected.length],t.type===1||t.type===2?255:0);
        }
        if(t.short||t.writeError)assert.equal(ops.at(-1),0xad);
        if(t.closeError)assert.equal(ops.at(-1),0x9b);
        if(t.collisions===100)assert.equal(opened,100);
    }
    console.log('DOT A2 TAP BASIC, native SNAP/NEX, filenames, collisions and error cleanup passed');
}
console.log('DOT A1 payload, non-contiguous banks, return and partial failure rollback passed');
