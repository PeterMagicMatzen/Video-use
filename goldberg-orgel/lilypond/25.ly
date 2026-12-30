\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-25-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2. | f,2. | ef,2. | d,2 c,4 | bf,2. | c,2 d,4 | ef,4 c,4 d,4 | g,2. | g,2. | f,2. | ef,2 fs,8 g,8 | a,2. | fs,2. | g,2. | a,2. | \alternative { { d,2. | } { r2. | } } }
\repeat volta 2 { d'4 r8 c'8 c'8 bf8 |
bf8 g16 a16 bf8 b8 b8 c'8 |
c'4 r8 g8 af8 a8 |
bf4 r8 cf'8 bf8 af8 |
gf4 r8 g8 g8 af8 |
af4 r8 a8 a8 bf8 |
bf4 r8 bf8 d'8 bf8 |
ef'4 r8 f'8 ef'8 d'8 |
c'4 r8 c'8 c'8 c'8 |
c'8 b8 r8 bf8 bf8 bf8 |
bf8 a!8 r8 af8 af8 g8 |
g8 fs8 r8 fs8 g8 c8 |
bf,4 r8 bf,8 bf,8 b,8 |
b,16 d16 c8 r8 c8 c8 cs8 |
cs16 e16 d8 r8 d8 d8 d8 |
\alternative { { g4~ g8 d8 g,16 a16 bf16 c'16 |
} { g4~ g16 fs16 g16 d16 g,4 |
} } } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 25" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
