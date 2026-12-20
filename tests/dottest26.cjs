const fs = require('fs');
const vm = require('vm');
const assert = require('assert/strict');
const sym = {};
for (const m of fs.readFileSync('build/dottest26.sym', 'utf8').matchAll(/^(\S+): EQU 0x([0-9A-F]+)/gmi)) {
    sym[m[1]] = parseInt(m[2], 16);
}
const source = fs.readFileSync('tests/z80-directory.js', 'utf8')
    .replace('case 0xcf:', 'case 0xdf:stack.push(pc);pc=0x18;break;case 0xcf:')
    .replace('if(result.ret){pc=stack.pop();return;}', 'if(result.jump!=null){pc=result.jump;return;}if(result.ret){pc=stack.pop();return;}')
    // The test does not model the BASIC error stack; assert its address.
    .replace('if(o===0x4a||', 'if(o===0x7b){if(word()!==0x5c3d)throw Error("ERR_SP");}else if(o===0x4a||');
vm.runInThisContext(source);
const bin = fs.readFileSync('dottest26.dot');
const names = {tap:'DT25T.BAS', sna:'DT25S.BAS', z80:'DT25Z.BAS', basic:'DT25B.BAS', native:'wolf2004level2-KM.sna'};
for (const [type, name] of Object.entries(names)) {
    for (const handle of ['open', 'absent', 'closed']) {
        const ops = [];
        const native = type === 'native';
        let exited = false;
        const cpu = makeCpu([], [], {}, {hook(pc, r) {
            if (pc === 0x18) {
                assert.equal(r.m[r.stack.at(-1)] + 256 * r.m[r.stack.at(-1) + 1], 0x30);
                const stub = native ? 'snap_stub' : 'bas_stub';
                assert.equal(r.bc, sym[stub + '_end'] - sym[stub] + 64);
                r.stack[r.stack.length - 1] += 2;
                return {ret: true, de: 0x8000};
            }
            if (pc === 0x20) {
                assert.equal(r.hl, 0x8000);
                const stub = native ? 'snap_stub' : 'bas_stub';
                assert.deepEqual(Buffer.from(r.m.slice(r.hl, r.ix)), bin.subarray(sym[stub] - 0x2000, sym[stub + '_end'] - 0x2000));
                assert.equal(Buffer.from(r.m.slice(r.ix, r.ix + name.length)).toString(), name);
                assert.equal(r.m[r.ix + name.length], native ? 255 : 0);
                exited = true;
                r.stack.pop();
                return {jump: r.hl};
            }
            if (pc !== 8) return;
            const op = r.m[r.stack[r.stack.length - 1]++];
            ops.push(op);
            if (op === 0x8d) return {ret: true, carry: handle === 'absent', a: 4};
            if (op === 0x9b) {
                assert.equal(r.a, 4);
                return {ret: true, carry: handle === 'closed', a: 13};
            }
            assert(exited, 'Called loader before exiting DOT');
            if (op === 0x90) {
                assert(!native);
                assert.equal(r.a, 42);
                return {ret: true, carry: true, a: 13};
            }
            if (op === 0x94) {
                assert(native);
                assert.equal(r.de, 0xfd);
                assert.equal(r.bc & 255, 7);
                assert.equal(r.alt[4] * 256 + r.alt[5], r.ix);
                return {ret: true, carry: false, a: 0x1d};
            }
            assert.equal(op, 0x93);
            assert.equal(r.bc >> 8, 0);
            if (native) {
                const msg = Buffer.from(r.m.slice(r.ix, r.ix + 20));
                msg[msg.length - 1] &= 127;
                assert.equal(msg.toString(), 'SNAPLOAD returned 1D');
                assert.equal(r.a, 0);
            } else assert.equal(r.a, 13);
            throw Error('BASIC error report');
        }});
        cpu.m.set(bin, 0x2000);
        assert.throws(() => cpu.call(sym['choose_' + type]), /BASIC error report/);
        assert.deepEqual(ops, [0x8d, ...(handle === 'absent' ? [] : [0x9b]), native ? 0x94 : 0x90, 0x93]);
    }
}
console.log('DOTTEST26: relocated stubs, filenames, DOT exit and error reporting verified');
