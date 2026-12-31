# MorphDrum per Max: scheda

**Stato (30/12/2026): v1 completa, provata in Max 9.2.2. Provata dall'utente con esito positivo.** UI "Relief", scelta fra tre (`other/mockup`). Senza Roto-Control.

## Com'è fatta
- `other/genera_patch.js` scrive `MorphDrum.maxpat` e i `md_*.js` da `other/templates/`: si modifica lì. Usa `other/patcher.js`.
- I tre `.genexpr` sono **identici** a quelli di `cex_instr_MorphDrum` (cex_m4l_device). Se cambiano là, vanno copiati qui.
- `md_engine.js` tiene lo stato, `md_view.js` disegna (un `v8ui` per zona, così si ridisegna solo ciò che cambia), `md_launchpad.js` parla con la porta MIDIIN2/MIDIOUT2.
- **Numero di step dal Launchpad (31/12/2026):** nel layout A il tasto **Length** (terzo a destra, giallo), tenuto, apre il righello (`ruler`: 1 = tenuto, 2 = lunghezza scelta) e il pad premuto diventa **Steps**. Al rilascio `unrule()` cambia pagina solo se il tocco è stato più breve di 350 ms e nessun pad è stato premuto. Provato con il Launchpad (31/12/2026).
- **Steps - e Steps +** (31/12/2026): tasti 5 e 6 in alto (CC 95 e 96), `nudge()`; tenuti ripetono dopo 400 ms ogni 90 ms; con il tasto tenuto un pad sceglie la lunghezza e ferma lo scorrimento (`held`, corretto il 31/12/2026). Per 1 s la griglia è il righello (`ruling()`). Richiesti dall'utente perché il gesto con Length tenuto non gli riusciva. Provati con il Launchpad (31/12/2026).
- La mappa del Launchpad è nel README. `other/genera_schema_launchpad.js` disegna `docs/img/launchpad.svg` prendendo le luci da `md_launchpad.js`; le etichette invece sono scritte lì a mano.
- `templates/model.js` ripete in JavaScript le scelte di `sequencer.genexpr`: vanno cambiati insieme.
- I buffer hanno nomi fissi (`cex_md_*`): una sola copia della patch aperta alla volta.

## Prove
- `node other/test/scripts_test.js`: 24 controlli su 24.
- In Max, con clic veri: Play, barra spaziatrice, passi, mute, Morph, Burst, corsie, manopole, snapshot, BPM, Open, Save. Nessun errore in console.
- Registrazione: nessun valore anomalo, picco 0,76; mute generale = silenzio; Width 0 = mono esatto.
- Riapertura: pattern, suoni e controlli tornano com'erano.
- CPU dell'intero Max (finestra compresa): circa 50% di un core mentre suona, 35% da fermo con l'audio acceso.
- Prova dell'utente (30/12/2026): funziona tutto.

## Trappole
- `opendialog JSON` mostra solo le patch di Max: si usa `opendialog` senza tipo.
- I valori dei passi si salvano a 7 bit: riaprendo un file possono cambiare di 0,008 al massimo.
- Max ignora i clic inviati in sottofondo con PostMessage: servono quelli veri.

## Metro additivo

Metro additivo **Groups** (v2, 30/12/2026): `ga gb gc gd` nel sequencer, tabella `GROUPS` nel modello. La posizione è il passo assoluto modulo la somma dei gruppi: primo gruppo ×1,25, altri inizi ×1,05, dentro il gruppo ×0,55, con il limite a 1. Con un ciclo di lunghezza diversa gli accenti si spostano. Off = identico alla v1 (simulazione, 1008 colpi). L'idea viene da Hewitt, cap. 7. Tasto accanto a Evolution; si salva nei file, non negli snapshot. I file vecchi si aprono con il metro spento. Provato in Max e dall'utente (31/12/2026).
