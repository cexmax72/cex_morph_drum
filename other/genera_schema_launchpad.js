// genera_schema_launchpad.js - draws the two Launchpad layouts and the length page in docs/img/launchpad.svg. Usage: node other/genera_schema_launchpad.js
// The lights come from md_launchpad.js itself, fed by md_engine.js, so the drawing cannot differ from the device.
const fs = require('fs'), vm = require('vm'), path = require('path'), DIR = path.resolve(__dirname, '..');
const bufs = { d: new Float32Array(16384), p: new Float32Array(32), s: new Float32Array(128) };
function load(file) {
	const w = { post() { }, outlet() { }, inlet: 0, messagename: '', patcher: { filepath: 'C:/x/x.maxpat' }, arrayfromargs: a => Array.from(a),
		File: function () { this.isopen = false; }, Task: function () { this.schedule = this.cancel = this.repeat = () => { }; },
		Buffer: function (n) { const b = bufs[n]; this.peek = (c, i, k) => (k === 1 ? b[i] : Array.from(b.subarray(i, i + k))); this.poke = (c, i, v) => [].concat(v).forEach((x, j) => { b[i + j] = x; }); this.send = () => { }; } };
	const c = vm.createContext(w); vm.runInContext(fs.readFileSync(path.join(DIR, file), 'utf8'), c);
	return s => vm.runInContext(s, c);
}
const eng = load('md_engine.js'); eng('bufs("d","p","s"); init()');
const lp = load('md_launchpad.js'); lp('bufs("d","p","s")');
// example state: playing, 40% of Morph, Metal muted, Snare burst held, snapshots 1-3 stored, 2 in use
lp('Object.assign(C,{Morph:40,Mutate:30,Slack:45,Steps:48,Seed:217,Edit:2,Motion:1,Accel:1}); mute[3]=1; burst[1]=1; snaps[0]=snaps[1]=snaps[2]=1; cur=1; playing=1;');
bufs.s[0] = 13; bufs.s[2] = bufs.s[6] = 0.4; bufs.s[3] = 1;

const HEX = { 0: '#232326', 1: '#55555b', 3: '#f4f4f4', 5: '#ff4c4c', 7: '#7a2020', 9: '#ff9a3c', 11: '#7a4a1c', 13: '#ffe14a', 21: '#3fd45a', 37: '#35c3e8', 45: '#4b7dff', 47: '#24397a', 49: '#8f6bff', 57: '#ff5fae' };
const NAMES = lp('NAMES'), P = 44, G = 6, S = P + G, esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');
const LIGHT = [3, 9, 13, 21, 37, 57];
const cell = (x, y, c, t, round) => {
	if (!(c in HEX)) throw new Error('colour ' + c + ' without a hex value');
	const lines = t ? t.split('\n') : [], dk = LIGHT.includes(c) ? ' k' : '';
	return `<rect x="${x}" y="${y}" width="${P}" height="${P}" rx="${round ? P / 2 : 6}" fill="${HEX[c]}"/>` +
		lines.map((s, i) => `<text x="${x + P / 2}" y="${y + P / 2 + 3.5 + (i - (lines.length - 1) / 2) * 11}" class="b${dk}">${esc(s)}</text>`).join('');
};
const LAY = [{
	title: 'Layout A', sub: 'steps of the selected voice',
	rows: [['Steps', '1-8'], ['', '9-16'], ['', '17-24'], ['', '25-32'], ['', '33-40'], ['', '41-48'], ['Voices', 'or Mute, Burst'], ['Morph', 'A to B']],
	text: (x, y) => y < 6 ? String(y * 8 + x + 1) : y === 6 ? NAMES[x] : x ? x === 7 ? 'B' : '' : 'A',
	side: ['Layout', 'A / B\nLive', 'Length\nPage', 'Row 7\nMute', 'Row 7\nBurst', 'New\nseed', 'Run\nHold', 'Clear']
}, {
	title: 'Layout B', sub: 'performance',
	rows: [['Morph', '1st half'], ['', '2nd half'], ['Mutate', '0-100%'], ['Slack', '0-100%'], ['Mute', ''], ['Burst', 'hold'], ['Snapshots', '1-8'], ['', '9-16']],
	text: (x, y) => y < 2 ? (y || x ? y && x === 7 ? 'B' : '' : 'A') : y === 4 || y === 5 ? NAMES[x] : y > 5 ? String((y - 6) * 8 + x + 1) : '',
	side: ['Layout', 'Hold', 'Back', 'Bars', 'Accel', 'New\nseed', 'Run', 'Store']
}];
LAY.push({ title: 'Layout A, hold Length', sub: 'yellow button', hold: 2, set: 'layoutNow=0;C.Steps=28;ruler=1', rows: [['Length', '1-8'], ...[9, 17, 25, 33, 41, 49, 57].map(n => ['', n + '-' + (n + 7)])], text: (x, y) => String(y * 8 + x + 1), side: LAY[0].side });
const LX = 104, PANE = LX + 9 * S + 34, W = PANE * LAY.length + 10, H = 76 + 9 * S + 24;
let svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" font-family="Segoe UI, Helvetica, Arial, sans-serif">
<style>.b{font-size:10px;fill:#f2f2f2;text-anchor:middle}.k{fill:#111}.l{font-size:13px;fill:#eee;text-anchor:end}.n{font-size:11px;fill:#a5a5ab;text-anchor:end}.t{font-size:18px;fill:#fff;font-weight:600}.s{font-size:13px;fill:#a5a5ab}</style>
<rect width="${W}" height="${H}" rx="14" fill="#18181a"/>
`;
LAY.forEach((L, k) => {
	lp(L.set || 'layoutNow=' + k);
	const [pads, side] = lp('colours()'), x0 = 14 + k * PANE + LX, y0 = 66;
	svg += `<text x="${x0}" y="32" class="t">${L.title}</text><text x="${x0 + L.title.length * 9 + 12}" y="32" class="s">${L.sub}</text><rect x="${x0 - 8}" y="${y0 - 8}" width="${9 * S + 10}" height="${9 * S + 10}" rx="12" fill="#0d0d0f"/>\n`;
	['Play', '', 'BPM\n-', 'BPM\n+', 'Steps\n-', 'Steps\n+', '', ''].forEach((t, x) => { svg += cell(x0 + x * S, y0, t ? x > 3 ? 13 : x ? 1 : 21 : 0, t, true); });
	pads.forEach((c, i) => { svg += cell(x0 + i % 8 * S, y0 + ((i >> 3) + 1) * S, c, L.text(i % 8, i >> 3)); });
	side.forEach((c, i) => { svg += cell(x0 + 8 * S, y0 + (i + 1) * S, c, L.hold === i ? 'HOLD' : L.side[i], true); if (L.hold === i) svg += `<circle cx="${x0 + 8 * S + P / 2}" cy="${y0 + (i + 1) * S + P / 2}" r="${P / 2 + 4}" fill="none" stroke="#ffe14a" stroke-width="4"/>`; });
	L.rows.forEach(([a, b], i) => { const y = y0 + (i + 1) * S + P / 2; if (a) svg += `<text x="${x0 - 16}" y="${y + (b ? -2 : 4)}" class="l">${a}</text>`; if (b) svg += `<text x="${x0 - 16}" y="${y + (a ? 13 : 4)}" class="n">${b}</text>`; });
	svg += '\n';
});
fs.writeFileSync(path.join(DIR, 'docs/img/launchpad.svg'), svg + '</svg>\n');
console.log('docs/img/launchpad.svg', W + 'x' + H);
