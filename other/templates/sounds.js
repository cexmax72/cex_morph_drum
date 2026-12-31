// sound of a voice: name, min, max, exponent of the knob, unit, [gen~] parameter, factor to its unit, first value of the eight voices
const SNDT = [
	["Pitch", 12, 108, 1, "note", "pit", 1, [33, 54, 45, 76, 88, 98, 60, 29]],
	["Sweep", -48, 48, 1, "st", "swp", 1, [30, 7, 12, 0, -12, 24, 36, 0]],
	["Time", 1, 500, 3, "ms", "tim", 1, [28, 18, 45, 20, 60, 6, 70, 10]],
	["Decay", 5, 5000, 3, "ms", "dec", 1, [260, 170, 240, 200, 110, 28, 190, 900]],
	["FM", 0, 100, 1, "%", "fm", 0.01, [10, 25, 20, 30, 40, 20, 45, 12]],
	["Ratio", 0.25, 8, 2, "x", "rto", 1, [1.41, 1.73, 1.5, 1.31, 1.7, 2.1, 0.51, 1]],
	["Noise", 0, 100, 1, "%", "nzz", 0.01, [3, 60, 8, 5, 0, 30, 0, 0]],
	["Cutoff", 60, 20000, 4, "Hz", "cut", 1, [7000, 9500, 6000, 14000, 13000, 16000, 8000, 900]],
	["Gate", 5, 2000, 3, "gate", "gat", 1, [2000, 140, 2000, 90, 60, 2000, 120, 420]],
	["Drive", 0, 100, 1, "%", "drv", 0.01, [35, 25, 20, 10, 20, 0, 30, 40]],
	["Pan", -50, 50, 1, "pan", "pan", 0.02, [0, 0, -15, 20, -25, 30, 10, 0]],
	["Level", -70, 6, 1, "dB", "lev", 1, [-4, -7, -8, -13, -9, -12, -13, -8]]
];
const SND = SNDT.map(q => q[0]), SNDG = SNDT.map(q => q[5]), SNDK = SNDT.map(q => q[6]), SND0 = NAMES.map((n, t) => SNDT.map(q => q[7][t]));
// controls of the whole device: name -> min, max, first value
const CTL = { Morph: [0, 100, 0], Mutate: [0, 100, 15], Slack: [0, 100, 0], Gate: [0, 100, 100], Room: [0, 100, 30], Width: [0, 100, 30], Bars: [0, 6, 4], Steps: [1, 64, 48],
	Rate: [0, 4, 2], Seed: [1, 999, 217], Motion: [0, 2, 0], Ping: [0, 1, 0], When: [0, 1, 0], Burst: [0, 4, 0], Accel: [0, 1, 1], Edit: [0, 2, 2], Level: [-60, 6, -5], Launchpad: [0, 1, 0], Groups: [0, 9, 0] };   // Groups: index in GROUPS of the model
const BARS = [1, 2, 4, 8, 16, 32, 64];
