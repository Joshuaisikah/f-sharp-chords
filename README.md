# F# Chords

**▶ Try it: https://joshuaisikah.github.io/f-sharp-chords/** (works on phone and desktop, no install)

An interactive chord cheat sheet and practice app for keyboard players, written around **F# major** (the key it teaches in) with a switcher that moves the whole page to any of the 12 keys.

It's one HTML file: no build step and no dependencies. It works in any browser and is wrapped as a small Android app.

## What's inside

- **The chords of the key:** the 7 seventh chords, maj7 vs 7, ii–V–I, secondary dominants, borrowed chords from the parallel minor, 9ths/11ths/13ths, sus/aug/dim, and all diminished chords. Each chord has a keyboard picture.
- **🔨 How it's built** on every chord: which scale notes it takes and skips, half steps between keys, intervals from the root, and the recipe (e.g. 4 + 3 + 4 = maj7).
- **Inversions** and voice leading, with I–IV–V–I and ii–V–I shapes that barely move.
- **Chord functions** (home / leaving / tension) and common worship and gospel progressions.
- **Sound:** every chord and progression plays in the browser (Web Audio), with pad, seben and gospel styles.
- **Play through a keyboard:** sends chords to a MIDI keyboard over USB (Web MIDI; Chrome, or Firefox on `localhost`).
- **Scale explorer:** major, natural minor, harmonic minor, Mixolydian, major pentatonic and gospel/major blues in any key, with notes and tonic sol-fa.
- **Key switcher:** the whole page, including every note name, chord, picture, sound and text, moves to the chosen key.
- **Daily practice:** a 32-day plan (one new thing per day, with a check you must pass without looking) and drills:
  chord recall, chord-type ear training, chord function, solfa note ear training, progression ear training, a note quiz and a metronome.
- **Keys for later:** notes for C, G, F, D and B♭.

Practice ticks are saved in the browser (`localStorage`), separately for each key.

## Use it

**Browser:** open `index.html`. For Web MIDI in Firefox, serve it locally:

```sh
python3 -m http.server 8765 --bind 127.0.0.1
# then open http://localhost:8765/
```

`chord-app-launcher.sh` does this and opens the page. It expects the file at `~/.local/share/chord-app/index.html`.

**Android:** `build-apk.sh <versionCode>` builds a WebView wrapper (`local.fsharpchords`, minSdk 24) without Gradle. It uses `aapt2`, `javac`, `d8`, `zipalign` and `apksigner` from the Android SDK at `~/Android/Sdk` and writes `~/Documents/FSharpChords.apk`. It signs with your own keystore (not in this repo); adjust the keystore path inside the script.

## Notes on the theory

- Tonic sol-fa uses the Curwen syllables taught in East African choirs (minor is la-based; ma = ♭mi, ta = ♭ti, fe = ♯fa, se = ♯so).
- Note names follow each key's own spelling (E# in F#, B♭ not A♯ in F), and odd notes outside the key are respelled.
