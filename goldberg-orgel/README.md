# Goldberg-Variationen für Orgel (Manual + Pedal)

Aria, Variation 1–30 und Aria da capo, je auf drei Systemen: rechte Hand (Violinschlüssel), linke Hand (Bassschlüssel), Pedal (Bassschlüssel).

## Inhalt
- `Goldberg-Aria-Variationen-Orgel.pdf` – die gesetzten Noten (A4 quer)
- `lilypond/` – LilyPond-Quellen (`aria.ly`, `01.ly` … `30.ly`)
- `midi/` – MIDI-Dateien (Kirchenorgel, Wiederholungen ausgeschrieben, 60 bpm), drei Spuren: rechte Hand, linke Hand, Pedal
- `make_midi.py` – erzeugt `midi/` aus `lilypond/`
- `full3.py`, `base.py`, `final2.py` – Skripte, mit denen die Pedalstimme gesetzt und die PDF zusammengefügt wurde
- Masterpiece – Orgel-Sample-Player: https://github.com/bonninr/masterpiece

## Pedalstimme
- **Erster Teil** (bis zum ersten Wiederholungszeichen): Pedalstimme von Christoph Keil (eigene Basslinie, jede Note unter dem tiefen C eine Oktave höher).
- **Zweiter Teil**: Pedal aus der Middelschulte-Orgelbearbeitung (B-Note 16760), nach Scan abgeschrieben, Oktavlage wie im Scan. Einige Takte waren im Scan unscharf oder am Falz abgeschnitten und sind im LilyPond-Text mit `% ?` markiert. Variation 28 hat bei Middelschulte kein Pedal und behält das eigene Pedal; Variation 19 ist im zweiten Teil „senza Pedale“. Die Variante zu Variation 8 aus dem Scan fehlt.
- Die Abschrift ist nicht Ton für Ton gegengelesen.

## Mit Masterpiece abspielen
Masterpiece (https://github.com/bonninr/masterpiece, fertige Downloads auf der Release-Seite) installieren, ein Orgel-Sample-Set laden und die MIDI-Datei über den Score-Player abspielen. Spur 1 = rechte Hand, Spur 2 = linke Hand, Spur 3 = Pedal; die Zuordnung zu Manual I, II und Pedal erfolgt im Player.

## Quellen und Lizenzen
- Manualstimmen und Notensatz: Knute Snortum, https://github.com/ksnortum/bach-goldberg, CC BY-SA 4.0. Diese Ableitungen stehen daher ebenfalls unter CC BY-SA 4.0.
- Orgel-Pedal: nach Wilhelm Middelschulte, Bach, Aria mit 30 Veränderungen (B-Note 16760).
- Masterpiece: GPL-3.0-only (siehe https://github.com/bonninr/masterpiece).
