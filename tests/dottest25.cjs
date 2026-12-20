// Check the actual assembled DOT and +3DOS contents, without emulating ROM.
const fs = require('fs');
const vm = require('vm');
const assert = require('assert/strict');
const cleanExit = process.argv.includes('--27');
const version = cleanExit ? '27' : '25';
const sym = {};
for (const m of fs.readFileSync(`build/dottest${version}.sym`, 'utf8').matchAll(/^(\S+): EQU 0x([0-9A-F]+)/gmi)) {
    sym[m[1]] = parseInt(m[2], 16);
}
const bin = fs.readFileSync(`dottest${version}.dot`);
const source = fs.readFileSync('tests/z80-directory.js', 'utf8')
    .replace('case 0xcf:', 'case 0xd7:stack.push(pc);pc=0x10;break;case 0xdf:stack.push(pc);pc=0x18;break;case 0xcf:')
    .replace('if(result.ret){pc=stack.pop();return;}', 'if(result.jump!=null){pc=result.jump;return;}if(result.ret){pc=stack.pop();return;}')
    .replace('if(o===0x4a||', 'if(o===0x7b){if(word()!==0x5c3d)throw Error("ERR_SP");}else if(o===0x4a||');
vm.runInThisContext(source);

const cases = [
    ['tap', 'T', '.tapein "AMAUR128.TAP"\r', true],
    ['sna', 'S', '\xa3"wolf2004level2-KM.sna"\r'],
    ['z80', 'Z', '\xa3"GIHERO.Z80"\r'],
    ['basic', 'B', '\xf5"DOT25 AUTOSTART OK"\r']
];
function line(number, body) {
    const data = Buffer.from(body, 'latin1');
    return Buffer.concat([Buffer.from([0, number, data.length, 0]), data]);
}
for (const [type, key, body, tap] of cases) {
    for (const fail of ['none', 'open', 'write', 'short', 'close', 'load']) {
        const ops = [];
        let output = '';
        let exitedDot = false;
        const cpu = makeCpu([], [], {}, {hook(pc, r) {
            if (pc === 0x10) {
                output += String.fromCharCode(r.a);
                return {ret: true};
            }
            if (cleanExit && pc === 0x18) {
                assert.equal(r.m[r.stack.at(-1)] + 256 * r.m[r.stack.at(-1) + 1], 0x30);
                assert.equal(r.bc, sym.bas_stub_end - sym.bas_stub + 64);
                r.stack[r.stack.length - 1] += 2;
                return {ret: true, de: 0x8000};
            }
            if (cleanExit && pc === 0x20) {
                assert.equal(r.hl, 0x8000);
                assert.deepEqual(Buffer.from(r.m.slice(r.hl, r.ix)), bin.subarray(sym.bas_stub - 0x2000, sym.bas_stub_end - 0x2000));
                exitedDot = true;
                r.stack.pop();
                return {jump: r.hl};
            }
            if (pc !== 8) return;
            const op = r.m[r.stack[r.stack.length - 1]++];
            ops.push(op);
            const checkName = () => {
                assert.equal(r.a, 42);
                const ptr = exitedDot ? r.ix : r.hl;
                assert.equal(Buffer.from(r.m.slice(ptr, ptr + 10)).toString().split('\0')[0], `DT${version}${key}.BAS`);
            };
            if (op === 0x9a) {
                checkName();
                assert.equal(r.bc >> 8, 6);
                return {ret: true, carry: fail === 'open', a: 4};
            }
            if (op === 0x9e) {
                assert.equal(r.a, 4);
                const file = Buffer.from(r.m.slice(r.hl, r.hl + r.bc));
                const program = Buffer.concat([line(10, body), ...(tap ? [line(20, '\xa3\xef\r')] : [])]);
                assert.equal(file.subarray(0, 8).toString(), 'PLUS3DOS');
                assert.equal(file.readUInt32LE(11), file.length);
                assert.equal(file[15], 0);
                assert.equal(file.readUInt16LE(16), program.length);
                assert.equal(file.readUInt16LE(18), 10);
                assert.equal(file.readUInt16LE(20), program.length);
                assert.equal(file[127], file.subarray(0, 127).reduce((a, b) => a + b, 0) & 255);
                assert.deepEqual(file.subarray(128), program);
                return {ret: true, carry: fail === 'write', bc: r.bc - (fail === 'short' ? 1 : 0), a: 7};
            }
            if (op === 0x9b) {
                assert.equal(r.a, 4);
                return {ret: true, carry: fail === 'close', a: 8};
            }
            if (op === 0xad) {
                checkName();
                return {ret: true, carry: false};
            }
            if (op === 0x90) {
                checkName();
                assert.equal(r.iy, 0x5c3a);
                assert.equal(r.stack.length, 2);
                assert.equal(exitedDot, cleanExit);
                if (fail === 'none') throw Error('M_AUTOLOAD took control');
                return {ret: true, carry: true, a: 9};
            }
            if (cleanExit && op === 0x8d) return {ret: true, carry: true}; // small DOT, no live handle
            if (cleanExit && op === 0x93) {
                assert(exitedDot);
                assert.equal(r.a, 9);
                throw Error('BASIC error report');
            }
            throw Error(`Unexpected DOS call ${op}`);
        }});
        cpu.m.set(bin, 0x2000);
        if (fail === 'none') assert.throws(() => cpu.call(sym[`choose_${type}`]), /M_AUTOLOAD took control/);
        else if (cleanExit && fail === 'load') assert.throws(() => cpu.call(sym[`choose_${type}`]), /BASIC error report/);
        else assert.equal(cpu.call(sym[`choose_${type}`]).carry, false);
        assert.deepEqual(ops, fail === 'open' ? [0x9a] :
            fail === 'write' || fail === 'short' ? [0x9a, 0x9e, 0x9b, 0xad] :
            fail === 'close' ? [0x9a, 0x9e, 0x9b] : [0x9a, 0x9e, 0x9b, ...(cleanExit ? [0x8d] : []), 0x90, ...(cleanExit && fail === 'load' ? [0x93] : [])]);
        if (fail !== 'none' && !(cleanExit && fail === 'load')) assert.match(output, /error|returned/);
    }
}
if (cleanExit) {
    const ops = [];
    let exited = false;
    const cpu = makeCpu([], [], {}, {hook(pc, r) {
        if (pc === 0x18) {
            assert.equal(r.bc, sym.direct_stub_end - sym.direct_stub + 64);
            r.stack[r.stack.length - 1] += 2;
            return {ret: true, de: 0x8000};
        }
        if (pc === 0x20) {
            assert.deepEqual(Buffer.from(r.m.slice(r.hl, r.ix)), bin.subarray(sym.direct_stub - 0x2000, sym.direct_stub_end - 0x2000));
            exited = true;
            r.stack.pop();
            return {jump: r.hl};
        }
        if (pc !== 8) return;
        const op = r.m[r.stack[r.stack.length - 1]++];
        ops.push(op);
        if (op === 0x8d) return {ret: true, carry: true};
        assert(exited);
        if (op === 0x8b) {
            assert.equal(r.a, 42);
            assert.equal(r.bc >> 8, 0);
            assert.equal(Buffer.from(r.m.slice(r.ix, r.ix + 13)).toString(), 'AMAUR128.TAP\0');
            return {ret: true, carry: false};
        }
        assert.equal(op, 0x90);
        assert.equal(r.a, 0);
        throw Error('M_AUTOLOAD took control');
    }});
    cpu.m.set(bin, 0x2000);
    assert.throws(() => cpu.call(sym.choose_direct), /M_AUTOLOAD took control/);
    assert.deepEqual(ops, [0x8d, 0x8b, 0x90]);
}
console.log(`DOTTEST${version}: four +3DOS autostart programs and DOS success/error sequences verified`);
