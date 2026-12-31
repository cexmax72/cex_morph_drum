{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 0,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			60,
			60,
			1280,
			720
		],
		"default_fontsize": 12,
		"default_fontname": "Arial",
		"gridsize": [
			15,
			15
		],
		"boxes": [
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 md_engine.js",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						500,
						400,
						117,
						22
					],
					"varname": "engine",
					"id": "obj-1"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 md_launchpad.js",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1300,
						460,
						138,
						22
					],
					"varname": "launchpad",
					"id": "obj-2"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Start: names of the buffers, then everything else",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						500,
						0,
						300,
						20
					],
					"id": "obj-3"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ cex_md_dat @samps 16384",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20,
						620,
						229,
						22
					],
					"id": "obj-4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ cex_md_par @samps 32",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						240,
						620,
						208,
						22
					],
					"id": "obj-5"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ cex_md_st @samps 128",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						460,
						620,
						208,
						22
					],
					"id": "obj-6"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						20,
						68,
						22
					],
					"id": "obj-7"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b b b",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						500,
						50,
						61,
						22
					],
					"id": "obj-8"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "delay 200",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						80,
						75,
						22
					],
					"id": "obj-9"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "init",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						110,
						42,
						22
					],
					"id": "obj-10"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "bufs cex_md_dat cex_md_par cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						640,
						80,
						266,
						22
					],
					"id": "obj-11"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "closebang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						20,
						75,
						22
					],
					"id": "obj-12"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400,
						50,
						47,
						22
					],
					"id": "obj-13"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "release",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						420,
						63,
						22
					],
					"id": "obj-14"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "closing",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						80,
						63,
						22
					],
					"id": "obj-15"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Global transport of Max: position, state and tempo every 10 ms",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						80,
						300,
						20
					],
					"id": "obj-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 10,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						"signal"
					],
					"patching_rect": [
						20,
						470,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// sequencer.genexpr - cex_instr_MorphDrum: 8 voices, two patterns (A, B) and the way from one to the other.\n// in1 = beat phase 0..1 ([phasor~ 4n @lock 1]); bt = song position in beats from the host (a few ms old).\n// One voice per sample in turn (8 samples). Every choice comes from hsh(): same seed and same place = same result.\n// dat: ((ab*8 + voice)*64 + step)*16 + field: 0 on, 1 vel, 2 prob, 3 ratchet, then the values of the step as\n//      distance from the voice: 4 pitch (semitones), 5 decay, 6 fm, 7 noise, 8 cutoff, 9 gate (-1..1)\n// par: voice: mute | 8 + voice: burst held\n// st:  0 step, 1 cycle, 2 morph, 3 running, 4 beats per second, 5 direction, 6 morph in use, 8-15 hits counted per voice,\n//      16 + voice*8: pitch decay fm noise cutoff gate of the last hit\n// outputs: 1-8 triggers (velocity, one sample), 9 position in beats, 10 beats per second\nhsh(a, b, c, d) {\n\tx = sin(a * 12.9898 + b * 78.233 + c * 37.719 + d * 4.581) * 43758.5453;\n\treturn x - floor(x);\n}\nBuffer dat(\"cex_md_dat\");\nBuffer par(\"cex_md_par\");\nBuffer st(\"cex_md_st\");\nParam bt(0);\nParam play(0);\nParam bar(4);       // beats in a bar\nParam spb(4);       // steps in a beat\nParam len(48);      // steps in the cycle\nParam mset(0);      // Morph moved by hand: 2*counter + value\nParam run(0);       // Morph by itself: 1 to B, -1 to A, 0 hold\nParam bars(16);     // bars from A to B\nParam ping(0);      // at the end: 0 stop, 1 come back\nParam mmd(0);       // 0 = changes at every step, 1 = only when the cycle starts\nParam mut(0);\nParam mev(8);       // every how many cycles a step draws its mutation again (0 = never)\nParam slk(0);\nParam seed(1);\nParam bra(0.25);    // burst: first and last distance in beats, beats to get there (0 = no acceleration)\nParam brb(0.0625);\nParam bac(2);\nParam ga(0);        // additive meter: groups of steps like 3+2+2, up to four, from step 1 of the song; 0 = no more groups\nParam gb(0);\nParam gc(0);\nParam gd(0);\nParam lon(0);\nParam ls(0);\nParam ll(4);\nData lastp(8);\nData rleft(8);\nData rnext(8);\nData rdiv(8);\nData rvel(8);\nData bon(8);\nData bti(8);\nData bnx(8);\nData hc(8);\nData lte(8);        // place of the last step played\nHistory ct(0);\nHistory phz(0);\nHistory bps(2);\nHistory mp(0);\nHistory msz(0);\nHistory mu(0);\nHistory mcy(-1);\nHistory dir(1);\nHistory rnz(0);\nHistory age(0);     // samples since Play\nHistory boot(0);    // the first 8 samples count as stopped, or audio and Play starting together would lose step 1\n\nph = in1;\ndph = ph - phz;\nphz = ph;\nif (dph > 0 && dph < 0.01) { bps = dph * samplerate; }\nif (dph < -0.5) { dph = dph + 1; }\nbeats = floor(bt - ph + 0.5) + ph;\n// Live's loop: the host position arrives late, so the jump back is anticipated here\nif (lon > 0.5 && beats >= ls + ll - 0.0000001 && bt < ls + ll) { beats = beats - ll; }\np = beats * spb;\nL = clamp(floor(len), 1, 64);\n\n// Morph: the hand wins, Run goes on from there\nif (mset != msz) { mp = mset - 2 * floor(mset * 0.5); msz = mset; }\nif (run != rnz) { dir = 1; rnz = run; }\nif (play > 0.5 && dph > 0 && dph < 0.01) {\n\tmp = mp + run * dir * dph / max(0.25, bars * bar);\n\tif (mp > 1 || mp < 0) {\n\t\tmp = clamp(mp, 0, 1);\n\t\tif (ping > 0.5) { dir = -dir; }\n\t}\n}\ngcy = floor(p / L);\nif (mmd < 0.5 || gcy != mcy || play < 0.5) { mu = mp; }\nmcy = gcy;\n\nboot = min(9, boot + 1);\ngoing = play > 0.5 && boot > 8.5;\nage = age + 1;\nif (going < 0.5) { age = 0; }\nt = ct;\nct = ct + 1;\nif (ct > 7) { ct = 0; }\nmute = peek(par, t, 0);\nheld = peek(par, 8 + t, 0);\ntr = 0;\n\n// burst: its own clock, so it works with Live stopped too\nwason = peek(bon, t, 0);\nif (held > 0.5) {\n\tbb = peek(bti, t, 0);\n\tnx = peek(bnx, t, 0);\n\tif (wason < 0.5) {\n\t\tbb = 0;\n\t\tnx = 0;\n\t\tpoke(bon, 1, t, 0);\n\t\tpoke(rleft, 0, t, 0);\n\t\tfor (j = 0; j < 6; j += 1) { poke(st, 0, 16 + t * 8 + j, 0); }\n\t}\n\tif (bb >= nx) {\n\t\tac = 0;\n\t\tif (bac > 0) { ac = min(1, bb / bac); }\n\t\ttr = 0.65 + 0.3 * ac;\n\t\tnx = nx + max(0.01, bra * pow(max(0.01, brb / max(0.001, bra)), ac));\n\t\tpoke(bnx, nx, t, 0);\n\t}\n\tpoke(bti, bb + 8 * bps / samplerate, t, 0);\n} else if (wason > 0.5) { poke(bon, 0, t, 0); }\n\nif (going < 0.5) {\n\tpoke(lastp, -1000000000, t, 0);\n\tpoke(rleft, 0, t, 0);\n\tpoke(lte, -1000000000, t, 0);\n} else {\n\tpl = peek(lastp, t, 0);\n\tdp = p - pl;\n\tfirst = 0;\n\tlb = ls * spb;\n\tle = (ls + ll) * spb;\n\tif (pl < -100000000) {\n\t\tpl = p - 0.03 * spb * bps;\n\t\tfirst = 1;\n\t} else if (dp < 0 || dp > 0.5) {\n\t\t// just after Play the true position can arrive some ms late: the step under it still counts, once\n\t\tback = 0.003;\n\t\tif (age < 0.1 * samplerate) { back = 0.03; }\n\t\tpl = p - back * spb * bps;\n\t\tif (lon > 0.5 && dp < 0 && abs(dp + le - lb) < 0.1) {\n\t\t\tpl = max(pl, lb - 0.000001);\n\t\t\trq = peek(rnext, t, 0);\n\t\t\tpoke(rnext, rq - le + lb, t, 0);\n\t\t} else { poke(rleft, 0, t, 0); }\n\t}\n\tpoke(lastp, p, t, 0);\n\t// ratchets of the last hit\n\trl = peek(rleft, t, 0);\n\tif (rl > 0.5 && held < 0.5) {\n\t\trn = peek(rnext, t, 0);\n\t\tif (p >= rn) {\n\t\t\ttr = peek(rvel, t, 0);\n\t\t\trd = peek(rdiv, t, 0);\n\t\t\tpoke(rvel, tr * 0.88, t, 0);\n\t\t\tpoke(rleft, rl - 1, t, 0);\n\t\t\tpoke(rnext, rn + rd, t, 0);\n\t\t}\n\t}\n\t// the step under the playhead (on time or late) and the next one (early)\n\tfor (c = 0; c < 2; c += 1) {\n\t\tkt = floor(p) + c;\n\t\tk = kt;\n\t\tif (c > 0.5 && lon > 0.5 && p < le && abs(kt - le) < 0.001) { k = floor(lb + 0.5); }\n\t\tcyc = floor(k / L);\n\t\ti = k - L * cyc;\n\t\to = 0;\n\t\tif (slk > 0) { o = (hsh(t + 1, i, 3 + 16 * cyc, seed) * 2 - 1) * 0.45 * slk; }\n\t\tte = kt + o;\n\t\tlate = first * (c < 0.5) * (o < 0) * (p - kt < clamp(0.06 * spb * bps, 0.25, 0.5));\n\t\twas = peek(lte, t, 0);\n\t\tif ((te > pl || late > 0.5) && te <= p && mute < 0.5 && held < 0.5 && (age > 0.1 * samplerate || abs(te - was) > 0.001)) {\n\t\t\tpoke(lte, te, t, 0);\n\t\t\tba = (t * 64 + i) * 16;\n\t\t\tbb2 = ba + 8192;\n\t\t\toa = peek(dat, ba, 0) > 0.5;\n\t\t\tob = peek(dat, bb2, 0) > 0.5;\n\t\t\t// each step has its own point of the way where it leaves A for B\n\t\t\tw = mu > 0.001 + 0.998 * hsh(t + 1, i, 1, seed);\n\t\t\ton = oa * (1 - w) + ob * w;\n\t\t\tif (oa * ob > 0.5) { w = mu; }\n\t\t\tva = peek(dat, ba + 1, 0);\n\t\t\tvb = peek(dat, bb2 + 1, 0);\n\t\t\tvel = va + (vb - va) * w;\n\t\t\tva = peek(dat, ba + 2, 0);\n\t\t\tvb = peek(dat, bb2 + 2, 0);\n\t\t\tprb = va + (vb - va) * w;\n\t\t\tva = peek(dat, ba + 3, 0);\n\t\t\tvb = peek(dat, bb2 + 3, 0);\n\t\t\trat = floor(va + (vb - va) * w + 0.5);\n\t\t\t// mutation: takes away, adds, repeats or bends a hit\n\t\t\tep = 0;\n\t\t\tif (mev > 0.5) { ep = floor(cyc / mev + hsh(t + 1, i, 2, seed)); }\n\t\t\thm = hsh(t + 1, i, 4 + 16 * ep, seed);\n\t\t\thk = hsh(t + 1, i, 5 + 16 * ep, seed);\n\t\t\tbend = 0;\n\t\t\tif (on > 0.5) {\n\t\t\t\tif (hm < mut * 0.6) {\n\t\t\t\t\tif (hk < 0.3) { on = 0; }\n\t\t\t\t\telse if (hk < 0.5) { rat = 2 + floor((hk - 0.3) * 14.99); }\n\t\t\t\t\telse { bend = 1; }\n\t\t\t\t}\n\t\t\t} else if (hm < mut * 0.12) {\n\t\t\t\ton = 1;\n\t\t\t\tvel = 0.35 + 0.35 * hk;\n\t\t\t\tprb = 1;\n\t\t\t\trat = 1;\n\t\t\t\tbend = 1;\n\t\t\t\tw = 0;\n\t\t\t}\n\t\t\t// additive meter: strong at the start of every group (most at the first), light inside. It runs over the cycle, so with\n\t\t\t// a cycle of another length the accents move\n\t\t\tif (ga > 0.5) {\n\t\t\t\tgs = ga + gb + gc + gd;\n\t\t\t\tgp = kt - gs * floor(kt / gs);\n\t\t\t\tac = 0.55;\n\t\t\t\tif (gp < 0.5) { ac = 1.25; }\n\t\t\t\telse if (gb > 0.5 && gp == ga) { ac = 1.05; }\n\t\t\t\telse if (gc > 0.5 && gp == ga + gb) { ac = 1.05; }\n\t\t\t\telse if (gd > 0.5 && gp == ga + gb + gc) { ac = 1.05; }\n\t\t\t\tvel = vel * ac;\n\t\t\t}\n\t\t\tif (on > 0.5 && prb < 0.995) {\n\t\t\t\tif (hsh(t + 1, i, 6 + 16 * cyc, seed) >= prb) { on = 0; }\n\t\t\t}\n\t\t\tif (on > 0.5) {\n\t\t\t\ttr = clamp(vel, 0.001, 1);\n\t\t\t\tn = clamp(rat, 1, 8);\n\t\t\t\tpoke(rleft, n - 1, t, 0);\n\t\t\t\tpoke(rdiv, 1 / n, t, 0);\n\t\t\t\tpoke(rnext, te + 1 / n, t, 0);\n\t\t\t\tpoke(rvel, tr * 0.88, t, 0);\n\t\t\t\tfor (j = 0; j < 6; j += 1) {\n\t\t\t\t\tva = peek(dat, ba + 4 + j, 0);\n\t\t\t\t\tvb = peek(dat, bb2 + 4 + j, 0);\n\t\t\t\t\tlk = va + (vb - va) * w;\n\t\t\t\t\tif (bend > 0.5) {\n\t\t\t\t\t\tam = 0.25 + 0.35 * mut;\n\t\t\t\t\t\tif (j < 0.5) { am = 3 + 9 * mut; }\n\t\t\t\t\t\tlk = lk + (hsh(t + 1, i, 7 + j + 16 * ep, seed) * 2 - 1) * am;\n\t\t\t\t\t}\n\t\t\t\t\tpoke(st, lk, 16 + t * 8 + j, 0);\n\t\t\t\t}\n\t\t\t}\n\t\t}\n\t}\n}\nif (tr > 0) {\n\tnh = peek(hc, t, 0) + 1;\n\tpoke(hc, nh, t, 0);\n\tpoke(st, nh, 8 + t, 0);\n}\nif (t < 0.5) {\n\tpoke(st, floor(p) - L * gcy, 0, 0);\n\tpoke(st, gcy, 1, 0);\n\tpoke(st, mp, 2, 0);\n\tpoke(st, play, 3, 0);\n\tpoke(st, bps, 4, 0);\n\tpoke(st, run * dir, 5, 0);\n\tpoke(st, mu, 6, 0);\n}\nout1 = (t == 0) * tr;\nout2 = (t == 1) * tr;\nout3 = (t == 2) * tr;\nout4 = (t == 3) * tr;\nout5 = (t == 4) * tr;\nout6 = (t == 5) * tr;\nout7 = (t == 6) * tr;\nout8 = (t == 7) * tr;\nout9 = beats;\nout10 = bps;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 10,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 3",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										180,
										580,
										47,
										22
									],
									"id": "obj-5"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 4",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										260,
										580,
										47,
										22
									],
									"id": "obj-6"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 5",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										340,
										580,
										47,
										22
									],
									"id": "obj-7"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 6",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										420,
										580,
										47,
										22
									],
									"id": "obj-8"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 7",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										500,
										580,
										47,
										22
									],
									"id": "obj-9"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 8",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										580,
										580,
										47,
										22
									],
									"id": "obj-10"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 9",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										660,
										580,
										47,
										22
									],
									"id": "obj-11"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 10",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										740,
										580,
										54,
										22
									],
									"id": "obj-12"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										2
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										3
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										4
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										5
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										6
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										7
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										8
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										9
									],
									"destination": [
										"obj-12",
										0
									]
								}
							}
						]
					},
					"id": "obj-17"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "phasor~ 4n @lock 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						260,
						430,
						138,
						22
					],
					"id": "obj-18"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 10 @active 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						110,
						138,
						22
					],
					"id": "obj-19"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "transport",
					"numinlets": 2,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						200,
						75,
						22
					],
					"id": "obj-20"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "/ 480.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						260,
						240,
						54,
						22
					],
					"id": "obj-21"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend bt",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						270,
						82,
						22
					],
					"id": "obj-22"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend play",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						140,
						300,
						96,
						22
					],
					"id": "obj-23"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "change",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						140,
						240,
						54,
						22
					],
					"id": "obj-24"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "change 0.",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						240,
						75,
						22
					],
					"id": "obj-25"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend running",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						140,
						340,
						117,
						22
					],
					"id": "obj-26"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend settempo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						340,
						124,
						22
					],
					"id": "obj-27"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route play ticks tempo audio setup open save export midilist port midion",
					"numinlets": 2,
					"numoutlets": 12,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						700,
						460,
						516,
						22
					],
					"id": "obj-28"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tempo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						700,
						500,
						103,
						22
					],
					"id": "obj-29"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "sel 1 0",
					"numinlets": 3,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						860,
						500,
						61,
						22
					],
					"id": "obj-30"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "; dsp start",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						530,
						91,
						22
					],
					"id": "obj-31"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "; dsp stop",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						960,
						530,
						84,
						22
					],
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "; dsp open",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1060,
						530,
						84,
						22
					],
					"id": "obj-33"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "dspstate~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						860,
						570,
						75,
						22
					],
					"id": "obj-34"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dspon",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						600,
						103,
						22
					],
					"id": "obj-35"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "opendialog",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						700,
						660,
						82,
						22
					],
					"id": "obj-36"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						700,
						630,
						40,
						22
					],
					"id": "obj-37"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend readfile",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						700,
						690,
						124,
						22
					],
					"id": "obj-38"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "savedialog JSON",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						860,
						660,
						117,
						22
					],
					"id": "obj-39"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						630,
						40,
						22
					],
					"id": "obj-40"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend writefile",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						690,
						131,
						22
					],
					"id": "obj-41"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "savedialog Midi",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						1020,
						660,
						117,
						22
					],
					"id": "obj-42"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1020,
						630,
						40,
						22
					],
					"id": "obj-43"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend midifile",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1020,
						690,
						124,
						22
					],
					"id": "obj-44"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "-1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						630,
						30,
						22
					],
					"id": "obj-45"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiinfo",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						660,
						68,
						22
					],
					"id": "obj-46"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						630,
						54,
						22
					],
					"id": "obj-47"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gate 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						660,
						54,
						22
					],
					"id": "obj-48"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiparse",
					"numinlets": 1,
					"numoutlets": 8,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1300,
						690,
						75,
						22
					],
					"id": "obj-49"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend port",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						600,
						96,
						22
					],
					"id": "obj-50"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						720,
						96,
						22
					],
					"id": "obj-51"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "key",
					"numinlets": 0,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1460,
						20,
						40,
						22
					],
					"id": "obj-52"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gate 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						80,
						54,
						22
					],
					"id": "obj-53"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "active",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						50,
						54,
						22
					],
					"id": "obj-54"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "sel 32",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1460,
						110,
						54,
						22
					],
					"id": "obj-55"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "play",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						140,
						42,
						22
					],
					"id": "obj-56"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin @name MIDIIN2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1480,
						420,
						152,
						22
					],
					"id": "obj-57"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiout @name MIDIOUT2",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1480,
						500,
						166,
						22
					],
					"id": "obj-58"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route rebind",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						480,
						740,
						96,
						22
					],
					"id": "obj-59"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 0 1 2 3 4 5 6 7",
					"numinlets": 2,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						740,
						159,
						22
					],
					"id": "obj-60"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						20,
						880,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// space.genexpr - cex_instr_MorphDrum: a small room that a gate cuts short, stereo width and a soft ceiling.\n// in1-2 = the voices. rom = level of the room, siz = size, rgt = ms the room stays open after a hit (over 1500 = no gate)\n// wid: width of the room (the voices have their own), 0 = mono. Everything low stays out of the room.\nParam rom(0.3);\nParam siz(0.4);\nParam rgt(180);\nParam wid(0.1);\nParam olv(0);        // dB\nDelay a1(4000);\nDelay a2(4000);\nDelay r1(12000);\nDelay r2(12000);\nDelay r3(12000);\nDelay r4(12000);\nHistory hl(0);\nHistory f1(0);\nHistory f2(0);\nHistory f3(0);\nHistory f4(0);\nHistory ef(0);\nHistory es(0);\nHistory hd(0);\nHistory gn(0);\nHistory sm(0.3);\nHistory sz(0.4);\nHistory sw(0.1);\nHistory og(1);\nHistory qt(0);\n\nms = samplerate * 0.001;\nsm = sm + (rom - sm) * 0.001;\nsz = sz + (siz - sz) * 0.0005;\nsw = sw + (wid - sw) * 0.001;\nog = og + (dbtoa(olv) - og) * 0.002;\nm = (in1 + in2) * 0.5;\nwl = 0;\nwr = 0;\nif (abs(m) > 0.000001) { qt = 0; }\nif (qt < 200000 && sm > 0.0001) {\n\tqt = qt + 1;\n\thl = fixdenorm(hl + (m - hl) * (1 - exp(-TWOPI * 180 / samplerate)));\n\tx = m - hl;\n\t// a hit = the fast follower jumps over the slow one\n\tax = abs(x);\n\tef = max(ax, ef * exp(-1 / (3 * ms)));\n\tes = es + (ef - es) * (1 - exp(-1 / (25 * ms)));\n\tif (ef > es * 1.6 + 0.002) { hd = rgt * ms; }\n\thd = max(0, hd - 1);\n\ttg = 0;\n\tif (hd > 0 || rgt > 1500) { tg = 1; }\n\tif (tg > gn) { gn = min(1, gn + 1 / (1.5 * ms)); }\n\telse { gn = max(0, gn - 1 / (6 * ms)); }\n\td1 = a1.read(3.1 * ms, interp=\"linear\");\n\tq1 = x - 0.6 * d1;\n\ta1.write(q1);\n\tq1 = d1 + 0.6 * q1;\n\td2 = a2.read(7.7 * ms, interp=\"linear\");\n\tq2 = q1 - 0.6 * d2;\n\ta2.write(q2);\n\tq2 = d2 + 0.6 * q2;\n\tzz = 0.3 + 1.4 * sz;\n\trt = 0.12 + 1.6 * sz * sz;\n\tt1 = 17.3 * zz;\n\tt2 = 22.9 * zz;\n\tt3 = 29.3 * zz;\n\tt4 = 34.7 * zz;\n\tf1 = fixdenorm(f1 + (r1.read(t1 * ms, interp=\"linear\") - f1) * 0.6);\n\tf2 = fixdenorm(f2 + (r2.read(t2 * ms, interp=\"linear\") - f2) * 0.55);\n\tf3 = fixdenorm(f3 + (r3.read(t3 * ms, interp=\"linear\") - f3) * 0.6);\n\tf4 = fixdenorm(f4 + (r4.read(t4 * ms, interp=\"linear\") - f4) * 0.55);\n\tg1 = f1 * pow(10, -0.003 * t1 / rt);\n\tg2 = f2 * pow(10, -0.003 * t2 / rt);\n\tg3 = f3 * pow(10, -0.003 * t3 / rt);\n\tg4 = f4 * pow(10, -0.003 * t4 / rt);\n\thh = (g1 + g2 + g3 + g4) * 0.5;\n\tr1.write(q2 + g1 - hh);\n\tr2.write(q2 + g2 - hh);\n\tr3.write(q2 + g3 - hh);\n\tr4.write(q2 + g4 - hh);\n\twl = (f1 + f3) * 0.6 * gn * sm;\n\twr = (f2 + f4) * 0.6 * gn * sm;\n}\nmi = (wl + wr) * 0.5;\nsd = (wl - wr) * 0.5 * sw;\nl = (in1 + mi + sd) * og;\nr = (in2 + mi - sd) * og;\n// soft ceiling: untouched up to 0.7, never over 1\nal = abs(l);\nar = abs(r);\nif (al > 0.7) { l = sign(l) * (0.7 + 0.3 * tanh((al - 0.7) / 0.3)); }\nif (ar > 0.7) { r = sign(r) * (0.7 + 0.3 * tanh((ar - 0.7) / 0.3)); }\nout1 = l;\nout2 = r;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 2",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100,
										20,
										40,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-5"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-1",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							}
						]
					},
					"id": "obj-61",
					"varname": "room"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "dac~ 1 2",
					"numinlets": 2,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						960,
						68,
						22
					],
					"id": "obj-62"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "dat cex_md_dat",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						480,
						770,
						112,
						22
					],
					"id": "obj-63"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "par cex_md_par",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						770,
						112,
						22
					],
					"id": "obj-64"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						720,
						770,
						98,
						22
					],
					"id": "obj-65"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "peakamp~ 50",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						920,
						89,
						22
					],
					"id": "obj-66"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "peakamp~ 50",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						920,
						89,
						22
					],
					"id": "obj-67"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						20,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-68"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						800,
						98,
						22
					],
					"id": "obj-69"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						115,
						800,
						49,
						22
					],
					"id": "obj-70"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						160,
						800,
						49,
						22
					],
					"id": "obj-71"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						210,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-72"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						210,
						800,
						98,
						22
					],
					"id": "obj-73"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						305,
						800,
						49,
						22
					],
					"id": "obj-74"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						350,
						800,
						49,
						22
					],
					"id": "obj-75"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						400,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-76"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						800,
						98,
						22
					],
					"id": "obj-77"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						495,
						800,
						49,
						22
					],
					"id": "obj-78"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						540,
						800,
						49,
						22
					],
					"id": "obj-79"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						590,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-80"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						590,
						800,
						98,
						22
					],
					"id": "obj-81"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 3",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						685,
						800,
						49,
						22
					],
					"id": "obj-82"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 3",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						730,
						800,
						49,
						22
					],
					"id": "obj-83"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						780,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-84"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						780,
						800,
						98,
						22
					],
					"id": "obj-85"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						875,
						800,
						49,
						22
					],
					"id": "obj-86"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						800,
						49,
						22
					],
					"id": "obj-87"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						970,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-88"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						970,
						800,
						98,
						22
					],
					"id": "obj-89"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1065,
						800,
						49,
						22
					],
					"id": "obj-90"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1110,
						800,
						49,
						22
					],
					"id": "obj-91"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1160,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-92"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						800,
						98,
						22
					],
					"id": "obj-93"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 6",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1255,
						800,
						49,
						22
					],
					"id": "obj-94"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 6",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						800,
						49,
						22
					],
					"id": "obj-95"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1350,
						840,
						40,
						22
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							760,
							640
						],
						"default_fontsize": 12,
						"default_fontname": "Arial",
						"gridsize": [
							15,
							15
						],
						"boxes": [
							{
								"box": {
									"maxclass": "codebox",
									"code": "// voice.genexpr - cex_instr_MorphDrum: one synthetic drum voice, no samples.\n// in1 = trigger (velocity, one sample, with the step values in st); hit = trigger from MIDI (2*counter + velocity)\n// typ: 0 kick, 1 snare, 2 tom, 3 metal, 4 noise, 5 click, 6 zap, 7 bass\n// Path: body (sine, FM, partials) + noise > envelope and gate > drive > low-pass > pan and level. out1-2 = left, right\nBuffer st(\"cex_md_st\");\nParam trk(0);\nParam typ(0);\nParam pit(36);      // MIDI note\nParam swp(24);      // semitones above (or below) the note at the start of the hit\nParam tim(35);      // ms of the pitch fall\nParam dec(200);     // ms to -60 dB\nParam fm(0);\nParam rto(1.41);\nParam nzz(0);\nParam cut(12000);\nParam gat(2000);    // ms, then the sound is cut; 2000 = never\nParam drv(0);\nParam pan(0);\nParam wid(1);       // Width: 0 = every voice in the middle, at the same level\nParam lev(0);       // dB\nParam mgat(1);      // Gate of layout B: 1 = as written, less = shorter\nParam hit(0);\nHistory hz(0);\nHistory vv(0);\nHistory ee(0);\nHistory pe(0);\nHistory age(1000000000);\nHistory p1(0);\nHistory p2(0);\nHistory p3(0);\nHistory p4(0);\nHistory p5(0);\nHistory pm(0);\nHistory fb(0);\nHistory shp(0);\nHistory shv(0);\nHistory kp(0);\nHistory kd(0);\nHistory kf(0);\nHistory kn(0);\nHistory kc(0);\nHistory kg(0);\nHistory rs(0);\nHistory xz(0);\nHistory a1(0);\nHistory a2(0);\nHistory n1(0);\nHistory n2(0);\nHistory cs(12000);\nHistory sl(0);\nHistory sr(0);\nHistory gs(1);\n\nv = in1;\nlk = 1;\nif (hit != hz) {\n\tif (hit > 0) { v = hit - 2 * floor(hit * 0.5); lk = 0; }\n\thz = hit;\n}\nif (v > 0) {\n\tb = 16 + trk * 8;\n\tkp = lk * peek(st, b, 0);\n\tkd = lk * peek(st, b + 1, 0);\n\tkf = lk * peek(st, b + 2, 0);\n\tkn = lk * peek(st, b + 3, 0);\n\tkc = lk * peek(st, b + 4, 0);\n\tkg = lk * peek(st, b + 5, 0);\n\t// the old hit does not click: what was sounding fades in about 1 ms\n\trs = rs + xz;\n\tvv = min(1, v);\n\tee = 1;\n\tpe = 1;\n\tage = 0;\n\tp1 = 0;\n\tp2 = 0;\n\tp3 = 0;\n\tp4 = 0;\n\tp5 = 0;\n\tpm = 0;\n\tfb = 0;\n\tgs = 1;\n\tcs = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n}\ny0 = 0;\ny1 = 0;\npp = clamp(pan * wid, -1, 1);\ngg = dbtoa(lev);\nsl = sl + (gg * min(1, 1 - pp) - sl) * 0.005;\nsr = sr + (gg * min(1, 1 + pp) - sr) * 0.005;\nif (ee * gs > 0.00001 || abs(rs) > 0.00001 || max(abs(a1), abs(a2)) > 0.000001) {\n\tms = 1000 / samplerate;\n\tx = 0;\n\tif (ee * gs > 0.00001) {\n\t\tnote = pit + kp + swp * pe;\n\t\tf = clamp(440 * pow(2, (note - 69) / 12), 8, samplerate * 0.3);\n\t\tw = f / samplerate;\n\t\t// FM: the depth falls with the hit and never throws the side bands over the top\n\t\tfa = clamp(fm + kf, 0, 1);\n\t\tix = fa * fa * 9 * (0.25 + 0.75 * pe) * (0.4 + 0.6 * ee);\n\t\twm = min(0.45, w * rto);\n\t\tix = min(ix, max(0, 0.45 / max(0.0001, w + wm) - 1) * 1.5);\n\t\tmd = ix * sin(TWOPI * pm);\n\t\tpm = pm + wm;\n\t\tpm = pm - floor(pm);\n\t\twn = noise();\n\t\tnm = clamp(nzz + kn, 0, 1);\n\t\tbd = 0;\n\t\tif (typ < 0.5) {\n\t\t\tbd = sin(TWOPI * p1 + md);\n\t\t} else if (typ < 1.5) {\n\t\t\tbd = 0.65 * sin(TWOPI * p1 + md) + 0.4 * sin(TWOPI * p2 + md) * ee;\n\t\t\tp2 = p2 + w * 1.593;\n\t\t} else if (typ < 2.5) {\n\t\t\tbd = 0.85 * sin(TWOPI * p1 + md) + 0.25 * sin(TWOPI * p2) * ee;\n\t\t\tp2 = p2 + w * 1.504;\n\t\t} else if (typ < 3.5) {\n\t\t\t// partials that never line up; the high ones die first; none over 0.45 of the sample rate\n\t\t\tbd = 0.34 * sin(TWOPI * p1 + md);\n\t\t\tbd = bd + 0.28 * sin(TWOPI * p2 + md) * (w * 1.483 < 0.45);\n\t\t\tbd = bd + 0.24 * sin(TWOPI * p3) * ee * (w * 2.137 < 0.45);\n\t\t\tbd = bd + 0.2 * sin(TWOPI * p4) * ee * (w * 2.951 < 0.45);\n\t\t\tbd = bd + 0.18 * sin(TWOPI * p5) * ee * ee * (w * 4.176 < 0.45);\n\t\t\tp2 = p2 + w * 1.483;\n\t\t\tp3 = p3 + w * 2.137;\n\t\t\tp4 = p4 + w * 2.951;\n\t\t\tp5 = p5 + w * 4.176;\n\t\t} else if (typ < 4.5) {\n\t\t\t// noise held at the speed of the pitch (FM = how much), then a resonant band on the pitch\n\t\t\tshp = shp + min(1, w * 6 * rto);\n\t\t\tif (shp >= 1) { shp = shp - 1; shv = wn; }\n\t\t\tq = wn + (shv - wn) * fa;\n\t\t\tg = tan(PI * min(0.45, w));\n\t\t\th1 = 1 / (1 + g * (g + 0.35));\n\t\t\tu3 = q - n2;\n\t\t\tu1 = h1 * n1 + g * h1 * u3;\n\t\t\tu2 = n2 + g * h1 * n1 + g * g * h1 * u3;\n\t\t\tn1 = fixdenorm(2 * u1 - n1);\n\t\t\tn2 = fixdenorm(2 * u2 - n2);\n\t\t\tbd = clamp(u1 * 1.1, -1.5, 1.5);\n\t\t} else if (typ < 5.5) {\n\t\t\tbd = tanh(4 * sin(TWOPI * p1 + md));\n\t\t} else if (typ < 6.5) {\n\t\t\tbd = sin(TWOPI * p1 + md + 0.9 * fb);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t} else {\n\t\t\tbd = 0.6 * sin(TWOPI * p1 + md + 0.7 * fb) + 0.45 * sin(TWOPI * p2);\n\t\t\tfb = 0.5 * (fb + bd);\n\t\t\tp2 = p2 + w * 0.5;\n\t\t}\n\t\tp1 = p1 + w;\n\t\tp1 = p1 - floor(p1);\n\t\tx = bd * (1 - 0.8 * nm) + wn * nm * 0.6;\n\t\t// envelope: 0.3 ms up, exponential fall, then the gate cuts in 2 ms\n\t\tup = min(1, age * ms / 0.3);\n\t\tx = x * ee * up * vv;\n\t\tdm = clamp(dec * pow(16, kd), 2, 20000);\n\t\tee = ee * exp(-6.9078 * ms / dm);\n\t\tpe = pe * exp(-3 * ms / max(0.5, tim));\n\t\tage = age + 1;\n\t\tgm = clamp(gat * pow(16, kg) * pow(32, clamp(mgat, 0, 1) - 1), 3, 100000);\n\t\tif ((gat < 1999 || kg < -0.001 || mgat < 0.999) && age * ms > gm) { gs = max(0, gs - ms / 2); }\n\t\tx = x * gs;\n\t} else {\n\t\tee = 0;\n\t}\n\t// drive\n\tdv = clamp(drv, 0, 1);\n\td = 1 + dv * dv * 24;\n\tx = x + (tanh(x * d) / tanh(d) - x) * min(1, dv * 5);\n\trs = fixdenorm(rs * exp(-ms / 0.4));\n\txz = x + rs;\n\t// low-pass, trapezoidal state-variable (Simper)\n\tfc = clamp(cut * pow(2, 6 * kc), 30, min(20000, samplerate * 0.45));\n\tcs = cs + (fc - cs) * 0.01;\n\tg = tan(PI * cs / samplerate);\n\tc1 = 1 / (1 + g * (g + 1.2));\n\tc2 = g * c1;\n\tc3 = g * c2;\n\tu3 = xz - a2;\n\tu1 = c1 * a1 + c2 * u3;\n\tu2 = a2 + c2 * a1 + c3 * u3;\n\ta1 = fixdenorm(2 * u1 - a1);\n\ta2 = fixdenorm(2 * u2 - a2);\n\ty0 = u2 * sl;\n\ty1 = u2 * sr;\n} else {\n\tee = 0;\n\trs = 0;\n\txz = 0;\n\ta1 = 0;\n\ta2 = 0;\n\tn1 = 0;\n\tn2 = 0;\n}\nout1 = y0;\nout2 = y1;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										60,
										700,
										500
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "in 1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20,
										40,
										22
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										20,
										580,
										47,
										22
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										100,
										580,
										47,
										22
									],
									"id": "obj-4"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-4",
										0
									]
								}
							}
						]
					},
					"id": "obj-96"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "st cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1350,
						800,
						98,
						22
					],
					"id": "obj-97"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "trk 7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1445,
						800,
						49,
						22
					],
					"id": "obj-98"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "typ 7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1490,
						800,
						49,
						22
					],
					"id": "obj-99"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "bufs cex_md_dat cex_md_par cex_md_st",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						60,
						266,
						22
					],
					"id": "obj-100"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "md_view.js",
					"varname": "top",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"border": 0,
					"patching_rect": [
						1700,
						160,
						180,
						120
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						0,
						1280,
						46
					],
					"textfile": {
						"filename": "md_view.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-101"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view top",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						110,
						70,
						22
					],
					"id": "obj-102"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						950,
						117,
						22
					],
					"id": "obj-103"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						950,
						117,
						22
					],
					"id": "obj-104"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "md_view.js",
					"varname": "hero",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"border": 0,
					"patching_rect": [
						1900,
						160,
						180,
						120
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						46,
						970,
						334
					],
					"textfile": {
						"filename": "md_view.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-105"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view hero",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1790,
						110,
						77,
						22
					],
					"id": "obj-106"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "md_view.js",
					"varname": "morph",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"border": 0,
					"patching_rect": [
						2100,
						160,
						180,
						120
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						380,
						970,
						52
					],
					"textfile": {
						"filename": "md_view.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-107"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view morph",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						110,
						84,
						22
					],
					"id": "obj-108"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "md_view.js",
					"varname": "lane",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"border": 0,
					"patching_rect": [
						1700,
						320,
						180,
						120
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						432,
						550,
						288
					],
					"textfile": {
						"filename": "md_view.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-109"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view lane",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1970,
						110,
						77,
						22
					],
					"id": "obj-110"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "md_view.js",
					"varname": "voice",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"border": 0,
					"patching_rect": [
						1900,
						320,
						180,
						120
					],
					"presentation": 1,
					"presentation_rect": [
						550,
						432,
						420,
						288
					],
					"textfile": {
						"filename": "md_view.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-111"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view voice",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						110,
						84,
						22
					],
					"id": "obj-112"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "md_view.js",
					"varname": "side",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"border": 0,
					"patching_rect": [
						2100,
						320,
						180,
						120
					],
					"presentation": 1,
					"presentation_rect": [
						970,
						46,
						310,
						674
					],
					"textfile": {
						"filename": "md_view.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-113"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view side",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2150,
						110,
						77,
						22
					],
					"id": "obj-114"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-2",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-7",
						0
					],
					"destination": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						1
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						2
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						0
					],
					"destination": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-20",
						7
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						0
					],
					"destination": [
						"obj-22",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-22",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-20",
						6
					],
					"destination": [
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-20",
						4
					],
					"destination": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
						0
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						0
					],
					"destination": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						1
					],
					"destination": [
						"obj-20",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						2
					],
					"destination": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						0
					],
					"destination": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						3
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						0
					],
					"destination": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						1
					],
					"destination": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						4
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						2
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						5
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						6
					],
					"destination": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-40",
						0
					],
					"destination": [
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						7
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						8
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-46",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						9
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						10
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
						0
					],
					"destination": [
						"obj-48",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-49",
						0
					],
					"destination": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-51",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-54",
						0
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-53",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						0
					],
					"destination": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-57",
						0
					],
					"destination": [
						"obj-2",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-2",
						1
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						1
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						3
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-63",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-64",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-65",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-66",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						1
					],
					"destination": [
						"obj-62",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						1
					],
					"destination": [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-69",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-71",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						1
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-72",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-72",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						0
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-74",
						0
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						0
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						2
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						2
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						0
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
						0
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						0
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						3
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						3
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-80",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-80",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						0
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-82",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-82",
						0
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						0
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						4
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						4
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-86",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-87",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						5
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						5
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						0
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-90",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						0
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						6
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						6
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						7
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						7
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						1
					],
					"destination": [
						"obj-61",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-97",
						0
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-98",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-98",
						0
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-99",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-99",
						0
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-100",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-102",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-102",
						0
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-101",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-66",
						0
					],
					"destination": [
						"obj-103",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-103",
						0
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-67",
						0
					],
					"destination": [
						"obj-104",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-104",
						0
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-106",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-106",
						0
					],
					"destination": [
						"obj-105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-105",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-108",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						0
					],
					"destination": [
						"obj-107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-107",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-110",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-110",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-109",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-112",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-112",
						0
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-111",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						1
					],
					"destination": [
						"obj-114",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-114",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						4
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-113",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			}
		],
		"openrect": [
			0,
			0,
			1280,
			720
		],
		"openinpresentation": 1,
		"toolbarvisible": 0,
		"enablehscroll": 0,
		"enablevscroll": 0,
		"title": "MorphDrum",
		"editing_bgcolor": [
			0.2,
			0.2,
			0.2,
			1
		],
		"locked_bgcolor": [
			0.043,
			0.102,
			0.118,
			1
		]
	}
}