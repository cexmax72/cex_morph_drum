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
- **Meter:** metro additivo, un clic per passare al seguente (3+2+2, 2+2+3, 3+2, 2+3, 3+3+2, 3+2+3, 4+3, 4+4+3, 3+3+3+2, off). Mette gli accenti all'inizio di ogni gruppo; se il ciclo ha un'altra lunghezza gli accenti si spostano.
- **Burst:** tieni premuta una voce per una raffica.
- **Snapshots:** Store e poi un numero per salvare. Tengono suoni, mute e controlli, non i pattern.

La patch si riapre come l'hai lasciata: lo stato è in `MorphDrum_last.json`, accanto alla patch.

## Launchpad Mini MK3

Premi il tasto **Launchpad** in alto nella finestra: la patch usa la seconda porta USB del controller (MIDIIN2 / MIDIOUT2). Il primo tasto a destra passa da un layout all'altro. Spegnendo il tasto Launchpad il controller torna al suo modo normale.

![Mappa del Launchpad: layout A, layout B e numero di step](docs/img/launchpad.svg)

**Tasti in alto, uguali nei due layout:** 1 **Play** · 3 **BPM -** · 4 **BPM +** · 5 **Steps -** · 6 **Steps +** (gialli). Gli altri non fanno niente.

**Per cambiare il numero di step** premi **Steps -** o **Steps +**, subito a destra dei BPM: uno step per volta, di continuo se tieni premuto. Per un secondo la griglia mostra la lunghezza in verde, con l'ultimo step bianco; in quel momento, o finché tieni premuto uno dei due tasti gialli, puoi anche premere direttamente il pad dell'ultimo step.

### Layout A: passi

| Riga | Funzione |
|---|---|
| 1–6 | passi della voce scelta, 48 per pagina: premi per accendere o spegnere. In Live si guardano soltanto |
| 7 | sceglie la voce. Con i tasti 4 e 5 a destra diventa la riga dei mute o dei Burst |
| 8 | **Morph** da A a B, in 8 posizioni |

| Tasto a destra | Funzione |
|---|---|
| 1 | passa al layout B |
| 2 | **A / B / Live**: quale pattern vedi e scrivi (viola = A, verde = B, bianco = Live) |
| 3 | **Length** (giallo; bianco mentre lo tieni). Tenuto: la griglia sceglie il numero di step. Tocco breve: altra pagina, solo se gli step sono più di 48 (blu = seconda pagina) |
| 4 | la riga 7 mette in **mute** le voci; premuto di nuovo, torna a sceglierle |
| 5 | la riga 7 suona i **Burst**, finché tieni premuto; premuto di nuovo, torna a scegliere le voci |
| 6 | **Seed** nuovo |
| 7 | **Run** / **Hold** |
| 8 | **Clear**: svuota la voce scelta nel pattern A o B. In Live non fa niente |

**Numero di step, altro modo.** Tieni premuto **Length**, il tasto rotondo giallo nella colonna a destra (il terzo dall'alto, accanto alla riga degli step 17–24; non è uno di quelli in alto): i 64 pad diventano il righello della lunghezza, e quello che premi è l'ultimo step (bianco). Vale per tutte le voci. Se accorci, gli step oltre la fine restano in memoria e tornano quando allunghi.

### Layout B: esecuzione

| Riga | Funzione |
|---|---|
| 1–2 | **Morph** da A a B, in 16 posizioni |
| 3 | **Mutate**, da 0 a 100% |
| 4 | **Slack**, da 0 a 100% |
| 5 | **mute** delle otto voci (rosso scuro = in mute) |
| 6 | **Burst** delle otto voci, finché tieni premuto |
| 7–8 | **snapshot** 1–16: richiama, oppure salva se Store è acceso |

| Tasto a destra | Funzione |
|---|---|
| 1 | passa al layout A |
| 2 | **Hold**: ferma Morph |
| 3 | **Back**: Morph torna verso A |
| 4 | **Bars**: valore successivo fra 1, 2, 4, 8, 16, 32 e 64 |
| 5 | **Accel** dei Burst |
| 6 | **Seed** nuovo |
| 7 | **Run**: Morph va verso B |
| 8 | **Store**: il prossimo snapshot premuto viene salvato |

**Colori:** bianco = posizione attuale (passo che suona, Morph, snapshot in uso, Burst premuto). Nei passi viola = A, verde = B, rosa = cambiato da Mutate: sono diversi dall'arancione e azzurro della finestra.

## Sviluppo

La patch e i `md_*.js` sono generati: si modificano i file in `other/`, poi `node other/genera_patch.js` e `node other/test/scripts_test.js`. Se cambia la mappa del Launchpad, rilancia anche `node other/genera_schema_launchpad.js`. Dettagli in [MorphDrum_PROGETTO.md](MorphDrum_PROGETTO.md).

## Licenza

[GNU GPL v3](LICENSE), Copyright 2026 cexmax72. Puoi usare, modificare e ridistribuire MorphDrum; le versioni modificate che distribuisci devono restare sotto la stessa licenza e con il codice sorgente. La musica che ci fai è tua, senza vincoli.
