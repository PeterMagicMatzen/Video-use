"""Erzeugt aus lilypond/*.ly je eine MIDI-Datei (Wiederholungen ausgeschrieben):
Kanal-Spuren: Manual rechts, Manual links, Pedal (Kirchenorgel)."""
import re,subprocess,sys,pathlib,lilypond
H=pathlib.Path(__file__).parent
INC=sys.argv[1] if len(sys.argv)>1 else '/home/claude/ksnortum/bach-goldberg/includes'
OUT=H/'midi'; OUT.mkdir(exist_ok=True)
tmp=H/'_tmp'; tmp.mkdir(exist_ok=True)
for f in sorted((H/'lilypond').glob('*.ly')):
    s=f.read_text().split('\\paper')[0]
    s+=r'''
\score { \unfoldRepeats \keepWithTag midi <<
  \new Staff \with { midiInstrument = "church organ" } { \clef treble \rightHand }
  \new Staff \with { midiInstrument = "church organ" } \leftHand
  \new Staff \with { midiInstrument = "church organ" } \ground >>
  \midi {} }
'''
    t=tmp/f.name; t.write_text(s)
    r=subprocess.run([str(lilypond.executable()),'-I',INC,'-o',str(tmp/f.stem),str(t)],capture_output=True,text=True)
    m=tmp/(f.stem+'.midi')
    if m.exists(): m.replace(OUT/(f.stem+'.mid')); print(f.stem,'ok')
    else: print(f.stem,'FEHLER',r.stderr[-300:])
import shutil; shutil.rmtree(tmp)
