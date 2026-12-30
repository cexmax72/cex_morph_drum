// genera_patch.js - MorphDrum for Max. Usage: node genera_patch.js
// Writes MorphDrum.maxpat and the md_*.js scripts from templates/ and the .genexpr files.
// WARNING: it overwrites them. If you edit the patch by hand in Max, do not run it again.
'use strict';
const fs = require('fs');
const path = require('path');
const { Patcher } = require('./patcher.js');
const DIR = path.resolve(__dirname, '..'), src = f => fs.readFileSync(path.join(__dirname, f), 'utf8').replace(/\r\n/g, '\n');
const P = new Patcher({ rect: [60, 60, 1280, 720], openrect: [0, 0, 1280, 720], openinpresentation: 1, toolbarvisible: 0, enablehscroll: 0, enablevscroll: 0, title: 'MorphDrum', editing_bgcolor: [0.2, 0.2, 0.2, 1], locked_bgcolor: [0.043, 0.102, 0.118, 1] });
const SIG = 'signal', BUFS = 'cex_md_dat cex_md_par cex_md_st';

const eng = P.obj('v8 md_engine.js', 500, 400, 1, 5, { varname: 'engine' }), lp = P.obj('v8 md_launchpad.js', 1300, 460, 2, 2, { varname: 'launchpad' });
P.link(eng, 4, lp); P.link(lp, 0, eng);

// ---------- buffers and start ----------
P.comment('Start: names of the buffers, then everything else', 500, 0);
[['cex_md_dat', 16384], ['cex_md_par', 32], ['cex_md_st', 128]].forEach(([n, s], i) => P.obj('buffer~ ' + n + ' @samps ' + s, 20 + i * 220, 620, 1, 2));
const lb = P.obj('loadbang', 500, 20, 1, 1), tb = P.obj('t b b b', 500, 50, 1, 3), dl = P.obj('delay 200', 500, 80, 2, 1), ini = P.msg('init', 500, 110), mb = P.msg('bufs ' + BUFS, 640, 80);
P.link(lb, 0, tb); P.link(tb, 1, mb); P.link(mb, 0, eng); P.link(mb, 0, lp); P.link(tb, 0, dl); P.link(dl, 0, ini); P.link(ini, 0, eng); P.link(ini, 0, lp);
const cb = P.obj('closebang', 400, 20, 1, 1), tc = P.obj('t b b', 400, 50, 1, 2), rel = P.msg('release', 1300, 420), clo = P.msg('closing', 400, 80);
P.link(cb, 0, tc); P.link(tc, 1, rel); P.link(rel, 0, lp); P.link(tc, 0, clo); P.link(clo, 0, eng);

// ---------- transport of Max, shared with the other patches ----------
P.comment('Global transport of Max: position, state and tempo every 10 ms', 20, 80);
const seq = P.gen(src('sequencer.genexpr'), 1, 10, 20, 470), ph = P.obj('phasor~ 4n @lock 1', 260, 430, 2, [SIG]);
P.link(ph, 0, seq); P.link(eng, 2, seq);
const mt = P.obj('metro 10 @active 1', 20, 110, 2, 1), tr = P.obj('transport', 20, 200, 2, 9), dv = P.obj('/ 480.', 260, 240, 2, [ 'float' ]), hb = P.obj('prepend bt', 260, 270), hp = P.obj('prepend play', 140, 300), cs = P.obj('change', 140, 240, 1, 3), ct = P.obj('change 0.', 20, 240, 1, 3);
P.link(mt, 0, tr); P.link(tr, 7, dv); P.link(dv, 0, hb); P.link(hb, 0, seq); P.link(tr, 6, cs); P.link(cs, 0, hp); P.link(hp, 0, seq);
P.via(cs, 0, 'prepend running', eng, 0, 140, 340); P.link(tr, 4, ct); P.via(ct, 0, 'prepend settempo', eng, 0, 20, 340);

// ---------- what the engine asks to Max ----------
const WORDS = ['play', 'ticks', 'tempo', 'audio', 'setup', 'open', 'save', 'export', 'midilist', 'port', 'midion'], sy = P.obj('route ' + WORDS.join(' '), 700, 460, 2, WORDS.length + 1), w = n => WORDS.indexOf(n);
P.link(eng, 0, sy);
P.link(sy, w('play'), tr, 0); P.link(sy, w('ticks'), tr, 1); P.via(sy, w('tempo'), 'prepend tempo', tr, 0, 700, 500);
const au = P.obj('sel 1 0', 860, 500, 3, 3), on = P.msg('; dsp start', 860, 530), off = P.msg('; dsp stop', 960, 530), su = P.msg('; dsp open', 1060, 530);
P.link(sy, w('audio'), au); P.link(au, 0, on); P.link(au, 1, off); P.link(sy, w('setup'), su);
const ds = P.obj('dspstate~', 860, 570, 1, 4); P.via(ds, 0, 'prepend dspon', eng, 0, 860, 600); P.link(tb, 2, ds);
const dlg = (n, text, no, m, x) => { const o = P.obj(text, x, 660, 1, no), b = P.obj('t b', x, 630); P.link(sy, w(n), b); P.link(b, 0, o); P.via(o, 0, 'prepend ' + m, eng, 0, x, 690); };
dlg('open', 'opendialog', 2, 'readfile', 700); dlg('save', 'savedialog JSON', 3, 'writefile', 860); dlg('export', 'savedialog Midi', 3, 'midifile', 1020);
const m1 = P.msg('-1', 1180, 630), mf = P.obj('midiinfo', 1180, 660, 2, 1); P.link(sy, w('midilist'), m1); P.link(m1, 0, mf, 1); P.link(mf, 0, eng);
const mi = P.obj('midiin', 1300, 630, 1, 1), mg = P.obj('gate 1', 1300, 660, 2, 1), mp = P.obj('midiparse', 1300, 690, 1, 8);
P.via(sy, w('port'), 'prepend port', mi, 0, 1300, 600); P.link(sy, w('midion'), mg, 0); P.link(mi, 0, mg, 1); P.link(mg, 0, mp); P.via(mp, 0, 'prepend note', eng, 0, 1300, 720);
const ky = P.obj('key', 1460, 20, 0, 4), kg = P.obj('gate 1', 1460, 80, 2, 1), ac = P.obj('active', 1400, 50, 0, 1), ks = P.obj('sel 32', 1460, 110, 2, 2), km = P.msg('play', 1460, 140);
P.link(ac, 0, kg, 0); P.link(ky, 0, kg, 1); P.link(kg, 0, ks); P.link(ks, 0, km); P.link(km, 0, eng);

// ---------- Launchpad ----------
const li = P.obj('midiin @name MIDIIN2', 1480, 420), lo = P.obj('midiout @name MIDIOUT2', 1480, 500, 1, 0);
P.link(li, 0, lp, 1); P.link(lp, 1, lo);

// ---------- voices, room, output ----------
const rb = P.obj('route rebind', 480, 740, 2, 2), rv = P.obj('route 0 1 2 3 4 5 6 7', 20, 740, 2, 9), room = P.gen(src('space.genexpr'), 2, 2, 20, 880), dac = P.obj('dac~ 1 2', 20, 960, 2, 0);
P.link(eng, 4, rb); P.link(eng, 1, rv); P.link(eng, 3, room);
['dat cex_md_dat', 'par cex_md_par', 'st cex_md_st'].forEach((m, i) => { const q = P.msg(m, 480 + i * 120, 770); P.link(rb, 0, q); P.link(q, 0, seq); });
P.get(room).varname = 'room';
[0, 1].forEach(i => { P.link(room, i, dac, i); const pk = P.obj('peakamp~ 50', 200 + i * 120, 920, 2, 1); P.link(room, i, pk); });
const vcode = src('voice.genexpr');
for (let t = 0; t < 8; t++) {
	const x = 20 + t * 190, g = P.gen(vcode, 1, 2, x, 840);
	P.link(seq, t, g); P.link(rv, t, g); P.link(g, 0, room, 0); P.link(g, 1, room, 1);
	['st cex_md_st', 'trk ' + t, 'typ ' + t].forEach((m, i) => { const q = P.msg(m, x + [0, 95, 140][i], 800); P.link(rb, 0, q); P.link(q, 0, g); });
}

// ---------- window ----------
const vb = P.msg('bufs ' + BUFS, 1700, 60); P.link(tb, 1, vb);
[['top', [0, 0, 1280, 46]], ['hero', [0, 46, 970, 334]], ['morph', [0, 380, 970, 52]], ['lane', [0, 432, 550, 288]], ['voice', [550, 432, 420, 288]], ['side', [970, 46, 310, 674]]].forEach(([n, r], i) => {
	const id = P.v8ui('md_view.js', 1700 + (i % 3) * 200, 160 + (i / 3 | 0) * 160, 180, 120, r, n), vm = P.msg('view ' + n, 1700 + i * 90, 110);
	P.link(tb, 1, vm); P.link(vm, 0, id); P.link(vb, 0, id); P.link(eng, 4, id); P.link(id, 0, eng);
	if (n === 'top') P.boxes.filter(b => /^peakamp~/.test(b.box.text || '')).forEach((b, k) => P.via(b.box.id, 0, 'prepend meter ' + k, id, 0, 200 + k * 120, 950));
});

fs.writeFileSync(path.join(DIR, 'MorphDrum.maxpat'), JSON.stringify(P.toJSON(), null, '\t'), 'utf8');
const put = (s, tag, body) => s.replace(new RegExp('// <' + tag + '>[\\s\\S]*// </' + tag + '>'), () => '// <' + tag + '>\n' + body + '\n// </' + tag + '>');
for (const f of ['engine', 'view', 'launchpad']) fs.writeFileSync(path.join(DIR, 'md_' + f + '.js'), put(put(src('templates/' + f + '.js'), 'MODEL', src('templates/model.js').trimEnd()), 'SOUNDS', src('templates/sounds.js').trimEnd()), 'utf8');
console.log('MorphDrum.maxpat: ' + P.boxes.length + ' boxes, ' + P.lines.length + ' lines');
