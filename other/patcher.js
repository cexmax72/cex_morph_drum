// patcher.js - writes Max 9 patches from Node (shared by the generators of cex_max_device)
'use strict';
class Patcher {
	constructor(opts = {}) { this.opts = opts; this.boxes = []; this.lines = []; }
	add(box) { box.id = 'obj-' + (this.boxes.length + 1); this.boxes.push({ box }); return box.id; }
	get(id) { return this.boxes.find(b => b.box.id === id).box; }
	// types: number of outlets, or the list of their types ('signal' or '')
	obj(text, x, y, ni = 1, types = 1, extra = {}) {
		const t = Array.isArray(types) ? types : new Array(types).fill('');
		return this.add(Object.assign({ maxclass: 'newobj', text, numinlets: ni, numoutlets: t.length, outlettype: t, patching_rect: [x, y, Math.max(40, text.length * 7 + 12), 22] }, extra));
	}
	msg(text, x, y) { return this.add({ maxclass: 'message', text, numinlets: 2, numoutlets: 1, outlettype: [''], patching_rect: [x, y, Math.max(30, text.length * 7 + 14), 22] }); }
	comment(text, x, y, w = 300) { return this.add({ maxclass: 'comment', text, numinlets: 1, numoutlets: 0, patching_rect: [x, y, w, 20] }); }
	v8ui(file, x, y, w, h, rect, name) {
		return this.add({ maxclass: 'v8ui', filename: file, varname: name, numinlets: 1, numoutlets: 1, outlettype: [''], parameter_enable: 0, border: 0,
			patching_rect: [x, y, w, h], presentation: 1, presentation_rect: rect, textfile: { filename: file, flags: 0, embed: 0, autowatch: 1 } });
	}
	gen(code, ni, no, x, y) {
		const g = new Patcher({ classnamespace: 'dsp.gen', rect: [100, 100, 760, 640] });
		const cb = g.add({ maxclass: 'codebox', code, fontface: 0, fontname: '<Monospaced>', fontsize: 12, numinlets: ni, numoutlets: no, outlettype: new Array(no).fill(''), patching_rect: [20, 60, 700, 500] });
		for (let i = 0; i < ni; i++) g.link(g.obj('in ' + (i + 1), 20 + i * 80, 20, 0, 1), 0, cb, i);
		for (let i = 0; i < no; i++) g.link(cb, i, g.obj('out ' + (i + 1), 20 + i * 80, 580, 1, 0), 0);
		return this.obj('gen~', x, y, ni, new Array(no).fill('signal'), { patcher: g.toJSON().patcher });
	}
	link(a, ao, b, bi = 0) { this.lines.push({ patchline: { source: [a, ao], destination: [b, bi] } }); }
	// a, outlet -> text -> b
	via(a, ao, text, b, bi, x, y) { const o = this.obj(text, x, y); this.link(a, ao, o); this.link(o, 0, b, bi); return o; }
	toJSON() {
		return { patcher: Object.assign({ fileversion: 1, appversion: { major: 9, minor: 0, revision: 0, architecture: 'x64', modernui: 1 }, classnamespace: 'box',
			rect: [60, 60, 1280, 720], default_fontsize: 12, default_fontname: 'Arial', gridsize: [15, 15], boxes: this.boxes, lines: this.lines }, this.opts) };
	}
}
module.exports = { Patcher };
