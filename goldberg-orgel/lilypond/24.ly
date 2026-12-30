\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-24-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,1~ g,8 | fs,1~ fs,8 | e,1~ e,8 | d,2. c,4. | b,1~ b,8 | c,2. d,4. | e,4. c,4. d,4. | g,1~ g,8 | g,1~ g,8 | fs,1~ fs,8 | e,2. fs,8. g,8. | a,1~ a,8 | fs,1~ fs,8 | g,1~ g,8 | a,1~ a,8 | d,1~ d,8 | }
\repeat volta 2 { d8 fs8 a8 d'8 e'16 d'16 c'16 b16 c'8 d'16 c'16 b16 a16 |
b4.~ b8 c'8 d'8 g8 a8 b8 |
c'8 r8 r8 a8 r8 r8 fs8 r8 r8 |
ds4 fs8 b4.~ b8 g8 a8 |
g8 r8 r8 e8 r8 r8 c8 r8 r8 |
a,4 as,8 b,8 c'16 b16 a!16 g16 a8 b16 a16 g16 fs16 |
g8 a16 g16 fs16 e16 c'8 ds8 e8 b,8 e8 ds8 |
e4.~ e8 g8 b8 e'4 d'8 |
c'4.~ c'8 b8 c'8 fs8 g8 a8 |
b8 d8 fs8 b,8 c8 d8 g,8 a,8 b,8 |
c4. c4. c4.~ |
c8 d16 c16 b,16 a,16 b,8 c8 d8 g,8 a,8 b,8 |
e,8 r8 r8 e8 r8 r8 a,8 r8 r8 |
g,8 a,8 b,8 c8 b,8 a,8 b,8 g,8 a,8 |
b,4.~ b,8 a,8 g,8 d4 d,8 | % ?
g,4 g8 g4 g,8 g,4. | % ?
} }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 24" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone all' Ottava" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
