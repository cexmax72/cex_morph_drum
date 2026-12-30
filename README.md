# MorphDrum

Drum machine a sintesi per **Max 9**: due pattern e un passaggio graduale dall'uno all'altro. È la versione per Max, senza Live, del device `cex_instr_MorphDrum` di [cex_m4l_device](https://github.com/cexmax72/cex_m4l_device).

Apri `MorphDrum.maxpat`. I tre file `md_*.js` devono restare accanto alla patch.

![MorphDrum](docs/img/MorphDrum.png)

Otto voci senza campioni e due pattern, **A** e **B**, fino a 64 passi. Arancione = passo di A, azzurro = passo di B, rosa = passo cambiato da Mutate.

## In alto
- **Play** (o barra spaziatrice): accende l'audio e parte dal primo passo. Usa il trasporto globale di Max, comune alle altre patch aperte.
- **BPM**, **steps** e **Seed**: trascina in verticale. Un clic su Seed ne estrae uno nuovo, un clic su `1/16` cambia la durata del passo.
- **Open / Save:** preset in un file `.json`, con pattern, suoni e snapshot. **Export MIDI** scrive quello che suona adesso.
- **MIDI in:** un clic passa alla porta successiva. Le note da C1 a G1 suonano le otto voci. Launchpad e Roto-Control non compaiono.
- **Audio:** accende e spegne; Shift + clic apre le impostazioni audio. Accanto, il livello.

## Rilievo
- **A | B | Live:** scegli quale pattern scrivere, oppure guarda quello che suona. In Live i passi non si modificano.
- Un clic accende o spegne un passo; un clic sul nome sceglie la voce, sul pallino la mette in mute.
- **Rand**, **Clear** e **Rotate** lavorano sulla voce scelta.

**Morph** porta da A a B, un passo alla volta.

**In basso:** i valori di ogni passo della voce scelta (disegnando Vel si accendono anche i passi) e le sue 12 manopole. Doppio clic = valore di partenza; con Shift il trascinamento è più fine.

## A destra
- **Evolution:** Bars (battute per andare da A a B), Mutate, Slack, Gate, Room, Width. **Hold / Run / Back** muovono Morph; **A <> B** lo fa andare avanti e indietro. **Smooth / Cycle:** cambia a ogni passo o solo a inizio ciclo.
- **Burst:** tieni premuta una voce per una raffica.
- **Snapshots:** Store e poi un numero per salvare. Tengono suoni, mute e controlli, non i pattern.

La patch si riapre come l'hai lasciata: lo stato è in `MorphDrum_last.json`, accanto alla patch.

**Launchpad Mini MK3** (tasto Launchpad): la mappa dei due layout è all'inizio di `md_launchpad.js`.

## Sviluppo

La patch e i `md_*.js` sono generati: si modificano i file in `other/`, poi `node other/genera_patch.js` e `node other/test/scripts_test.js`. Dettagli in [MorphDrum_PROGETTO.md](MorphDrum_PROGETTO.md).
