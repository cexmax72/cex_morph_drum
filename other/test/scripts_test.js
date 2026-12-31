// scripts_test.js - checks the scripts of MorphDrum without Max, with false objects. Usage: node scripts_test.js
const fs = require('fs'), vm = require('vm'), path = require('path'), DIR = path.resolve(__dirname, '../..');
let bad = 0;
const ok = (c, n, d = '') => { console.log((c ? 'ok  ' : 'NO  ') + n + ' ' + d); if (!c) bad++; };
const bufs = { d: new Float32Array(16384), p: new Float32Array(32), s: new Float32Array(128) }, files = {};
class FFile {
	constructor(p, m) { this.p = p; this.isopen = m === 'write' || p in files; if (m === 'write') files[p] = []; this.position = 0; }
	get eof() { return files[this.p].length; } set eof(v) { }
	readstring(n) { const s = files[this.p].slice(this.position, this.position + n).join(''); this.position += n; return s; }
	writestring(s) { files[this.p].push(...s); } writebytes(b) { files[this.p].push(...b); } close() { }
}
function load(file, inl = 0) {
	const out = [], w = { post: console.log, Math, JSON, File: FFile, outlet: (...a) => out.push(a.flat()), arrayfromargs: a => Array.from(a), inlet: inl, messagename: '', q: [], patcher: { filepath: 'C:/t/MorphDrum.maxpat' },
		Buffer: function (n) { const b = bufs[n]; return { peek: (c, i, k) => (k === 1 ? b[i] : Array.from(b.subarray(i, i + k))), poke: (c, i, v) => [].concat(v).forEach((x, j) => { b[i + j] = x; }), send() { } }; },
		Task: function (f) { this.schedule = () => w.q.push(f); this.cancel = () => { w.q = w.q.filter(g => g !== f); }; this.repeat = () => { w.tick = f; }; },
		mgraphics: new Proxy({}, { get: (t, k) => k === 'text_measure' ? s => [s.length * 6, 12] : k === 'pattern_create_linear' ? () => ({ add_color_stop_rgba() { } }) : (...a) => { if (a.some(x => typeof x === 'number' && !isFinite(x))) throw new Error('not a number in ' + String(k)); }, set: () => true }) };
	const c = vm.createContext(w); vm.runInContext(fs.readFileSync(path.join(DIR, file), 'utf8'), c);
	return { c, out, run: s => vm.runInContext(s, c), msg(n, ...a) { c.__a = a; c.messagename = n; return vm.runInContext(`(typeof ${n}==='function'&&'${n}'!=='anything')?${n}(...__a):anything(...__a)`, c); }, flush() { c.q.splice(0).forEach(f => f()); } };
}
const start = () => { const e = load('md_engine.js'); e.msg('bufs', 'd', 'p', 's'); e.msg('init'); return e; };
const e = start(), base = e.run('JSON.stringify(pack())');
ok(bufs.d[0] === 1 && e.out.some(o => o[0] === 1 && o[2] === 'pit') && e.out.some(o => o[0] === 3 && o[1] === 'olv'), 'start: pattern, sounds and level sent');
e.msg('control', 'Edit', 0); e.msg('edit', 2, 10, 1, 0.7); e.msg('edit', 2, 10, 4, -7); e.msg('select', 2); e.msg('dial', 'Pitch', 40); e.msg('setmute', 3); e.msg('control', 'Mutate', 55); e.msg('arming', 1); e.msg('snap', 4); e.msg('dial', 'Pitch', 50); e.msg('control', 'Mutate', 5);
e.flush(); ok('C:/t/MorphDrum_last.json' in files, 'state written by itself');
e.msg('writefile', 'C:/t/a b.json'); const g = start(); ok(g.run('S[2][0]') === 50 && g.run('mute[3]') === 1 && g.run('C.Mutate') === 5, 'reopened as it was');
g.msg('snap', 4); ok(g.run('S[2][0]') === 40 && g.run('C.Mutate') === 55, 'snapshot recalled');
// values are kept in 7 bits: from -1 to 1 the error is at most half of 2/126
const d1 = e.run('Array.from(D)'), d2 = g.run('Array.from(D)'), worst = d1.reduce((m, x, i) => Math.max(m, Math.abs(x - d2[i])), 0);
ok(d1.length === d2.length && worst <= 1 / 126 + 1e-9, 'patterns the same after the file', 'worst error ' + worst.toFixed(4));
files['C:/t/bad.json'] = [...'{"app":"MorphDrum","version":1,"mute":[1]}']; const s0 = g.run('JSON.stringify(pack())'); g.msg('readfile', 'C:/t/bad.json'); ok(g.run('JSON.stringify(pack())') === s0, 'broken file refused');
const nf = files['C:/t/a b.json'].length; e.msg('control', 'Room', 99); e.msg('writefile', 'C:/t/a b'); ok(files['C:/t/a b.json'].length === nf && !files['C:/t/a b.json'].join('').includes('"Room":99'), 'no silent overwriting');
g.msg('control', 'Seed', 1e9); ok(g.run('C.Seed') === 999, 'limits of the controls');
e.msg('midifile', 'C:/t/x'); const m = files['C:/t/x.mid']; let p = 22, on = 0, off = 0, t = 0, end = 0;
const len = m[18] << 24 | m[19] << 16 | m[20] << 8 | m[21]; ok(len === m.length - 22, 'MIDI file: length', m.length + ' bytes');
while (p < m.length) { let d = 0, b; do { b = m[p++]; d = d << 7 | b & 127; } while (b & 128); t += d; if (m[p] === 0xff) { if (m[p + 1] === 0x2f) end = 1; p += 3 + m[p + 2]; } else { if ((m[p] & 0xf0) === 0x90) on++; else off++; p += 3; } }
ok(end && t === 12 * 480 && off === on + 1, 'MIDI file: 3 bars', on + ' notes');
e.out.length = 0; e.msg('play'); ok(e.out.map(o => o[1]).join(' ') === 'audio ticks play', 'Play: audio on, position 0, start');
e.msg('clear'); e.msg('append', 'Roto-Control'); e.msg('append', 'Keys', 'One'); e.msg('append', 'MIDIIN2', '(LPMiniMK3', 'MIDI)'); e.run('nextport()'); e.flush(); ok(e.run('port') === 'Keys One', 'MIDI input: next port, no Launchpad or Roto-Control');

const say = (o, from) => o.filter(a => a[0] === 0 && e.run(`typeof ${a[1]}`) !== 'function').map(a => from + ':' + a[1]);
const l = load('md_launchpad.js'); l.msg('bufs', 'd', 'p', 's'); l.msg('init'); l.msg('ctl', 'Launchpad', 1);
const sx = l.out.filter(o => o[0] === 1); ok(sx.length === 2 && sx.every(o => o[1] === 0xf0 && o[o.length - 1] === 0xf7 && o.slice(2, -1).every(b => Number.isInteger(b) && b >= 0 && b < 128)), 'Launchpad: programmer mode and lights', sx[1].length + ' bytes');
l.c.inlet = 1; l.out.length = 0;
for (const lay of [0, 1]) { for (let y = 1; y < 9; y++) for (let x = 1; x < 9; x++) [0x90, y * 10 + x, 100, 0x90, y * 10 + x, 0].forEach(b => l.run(`msg_int(${b})`)); for (let y = 2; y < 9; y++) [0xb0, y * 10 + 9, 127, 0xb0, y * 10 + 9, 0].forEach(b => l.run(`msg_int(${b})`)); }   // the last button changes the layout
[0xb0, 91, 127, 94, 127].forEach(b => l.run(`msg_int(${b})`));
ok(!say(l.out, 'lp').length && l.out.length > 100, 'Launchpad: every message exists', say(l.out, 'lp').join(' ') + l.out.length);
const h = l.out.filter(o => o[1] === 'hold'); ok(h.length && h.filter(o => o[3]).length === h.filter(o => !o[3]).length, 'Launchpad: every burst is released', h.length + ' messages');
l.run('layoutNow=1'); l.out.length = 0; [0x90, 33, 100].forEach(b => l.run(`msg_int(${b})`)); l.c.inlet = 0; l.msg('burst', 2, 1); l.c.inlet = 1; [0xb0, 89, 127].forEach(b => l.run(`msg_int(${b})`));
ok(l.out.filter(o => o[1] === 'hold').map(o => o.slice(2).join(':')).join(' ') === '2:1 2:0', 'Launchpad: a burst held while the layout changes is released');

{const q=load('md_launchpad.js');q.msg('bufs','d','p','s');q.msg('init');q.msg('ctl','Launchpad',1);q.c.inlet=1;
 const steps=()=>q.out.filter(o=>o.includes('Steps')).map(o=>o[o.length-1]);let er=0;
 for(let i=0;i<64;i++){q.out.length=0;[0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));{const k=(8-(i>>3))*10+i%8+1;[0x90,k,100,0x90,k,0].forEach(b=>q.run(`msg_int(${b})`));}[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));if(steps().join()!==String(i+1)||q.out.filter(o=>o[0]!==0||!o.includes('Steps')).length||q.run('ruler')||q.run('page'))er++}
 ok(!er,'Length: 64 pads = 1 to 64 steps, nothing else sent');
 er=0;for(const n of[1,28,48,64]){q.run('C.Steps='+n);[0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));const p=q.run('colours()[0]');[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));if(p.filter(c=>c===21).length!==n-1||p.indexOf(3)!==n-1||p.filter(c=>c).length!==n)er++}ok(!er,'Length: lights');
 q.run('page=0;C.Steps=64');[0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));const a=q.run('page');[0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));const b=q.run('page');q.run('C.Steps=48');[0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));const c=q.run('page');q.run('C.Steps=64');[0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));q.run('since-=1000');[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));ok(a===1&&b===0&&c===0&&q.run('page')===0,'Length: a short press still changes the page, a long one does not');
 [0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));q.run('row=2');q.out.length=0;q.run('press(3,6,true);press(3,6,false)');ok(steps().join()==='52'&&!q.out.some(o=>o[1]==='hold'&&o[3]===1),'Length: no burst from row 7');[0xb0,69,0].forEach(b=>q.run(`msg_int(${b})`));
 [0xb0,69,127].forEach(b=>q.run(`msg_int(${b})`));[0xb0,89,127].forEach(b=>q.run(`msg_int(${b})`));ok(q.run('ruler')===0,'Length: ends when the layout changes')}

{ const q = load('md_launchpad.js'); q.msg('bufs', 'd', 'p', 's'); q.msg('init'); q.msg('ctl', 'Launchpad', 1); q.c.inlet = 1;
 const cc = (n, v) => [0xb0, n, v].forEach(b => q.run(`msg_int(${b})`)), sent = () => q.out.filter(o => o[1] === 'control').map(o => o.slice(2).join(' ')).join(', ');
 q.run('C.Steps=48'); q.out.length = 0; cc(96, 127); cc(96, 0); cc(95, 127); cc(95, 0); cc(95, 127); cc(95, 0); ok(sent() === 'Steps 49, Steps 48, Steps 47', 'Steps - and +', sent());
 q.run('C.Steps=64'); cc(96, 127); cc(96, 0); const a = q.run('C.Steps'); q.run('C.Steps=1'); cc(95, 127); cc(95, 0); ok(a === 64 && q.run('C.Steps') === 1, 'Steps - and +: stop at 1 and 64');
 q.run('layoutNow=0;C.Steps=48'); cc(96, 127); q.out.length = 0; [0x90, 65, 100, 0x90, 65, 0].forEach(b => q.run(`msg_int(${b})`)); q.run('show=0'); const still = q.run('ruling()'); cc(96, 0); ok(sent() === 'Steps 21' && still && !q.run('ruling()'), 'Steps + held and a pad: the pad stops the count', sent() + ' ' + still);
 for (const lay of [0, 1]) { q.run('layoutNow=' + lay + ';C.Steps=20'); cc(96, 127); cc(96, 0); const p = q.run('colours()[0]'); q.out.length = 0; [0x90, 88, 100, 0x90, 88, 0].forEach(b => q.run(`msg_int(${b})`)); const s = sent(); q.run('show=0'); const r = q.run('colours()[0]'); ok(p.indexOf(3) === 20 && p.filter(c => c).length === 21 && s === 'Steps 8' && r.join() !== p.join(), 'Steps - and +: the grid shows the length, layout ' + 'AB'[lay]); } }

let nz = 0;
for (const part of ['top', 'hero', 'morph', 'lane', 'voice', 'side']) {
	const v = load('md_view.js'), er = [];
	try {
		v.msg('bufs', 'd', 'p', 's'); v.msg('rebind'); v.msg('view', part);
		for (const ed of [2, 0, 1]) for (const run of [0, 1]) for (let k = 0; k < 9; k++) { bufs.s[0] = 7; bufs.s[3] = run; bufs.s[2] = bufs.s[6] = 0.4; bufs.s[8] = k; v.msg('ctl', 'Edit', ed); v.msg('lane', k); v.msg('voice', ...e.run(`S[${k % 8}]`)); v.msg('sel', k % 8); v.msg('ctl', 'Steps', [48, 64, 1][k % 3]); if (v.c.tick) v.c.tick(); v.run('paint()'); }
		const z = v.run('hits.map(h=>[h.x-ox,h.y-oy,h.w,h.h])'); nz += z.length;
		for (const q of z) for (const [fx, fy] of [[0.5, 0.5], [0.1, 0.1], [0.95, 0.9]]) { v.run('paint()'); const x = q[0] + q[2] * fx, y = q[1] + q[3] * fy; v.msg('onclick', x, y, 1, 0, 0); v.msg('ondrag', x + 5, y - 12, 1, 0, 0); v.msg('ondrag', x + 5, y - 12, 0, 0, 0); v.msg('ondblclick', x, y); }
	} catch (x) { er.push(x.stack.slice(0, 250)); }
	ok(!er.length && !say(v.out, part).length, 'window: ' + part, er.join() + say(v.out, part).join(' ') + v.out.length + ' messages');
	v.out.filter(o => o[0] === 0).forEach(o => e.msg(o[1], ...o.slice(2)));
}
ok(e.run('Array.from(D).every(isFinite)&&S.flat().every(isFinite)&&Object.values(C).every(isFinite)'), 'engine sound after every click', nz + ' places');
ok(bufs.p.slice(8, 16).every(x => !x), 'no burst left on');
process.exit(bad ? 1 : 0);
