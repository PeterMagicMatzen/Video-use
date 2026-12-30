\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-21-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2 f,2 | ef,2 d,4. c,8 | bf,2 c,4. d,8 | ef,8 c,4 d,8 g,2 | g,2 f,2 | ef,4. g,8 a,2 | fs,2 g,2 | a,2 d,2 | }
\repeat volta 2 { d8 d'4 c'8 b8 bf4 a!16 g16 |
a8 af4 g8 d8 ef8 f8 bf,8 |
ef8 r8 r8 ef8 af4. g16 f16 |
g4~ g16 f16 ef16 d16 ef16 g,16 af,16 bf,16 ef,16 g,16 a,16 b,16 |
c4 r8 c8 bf,!4 r8 bf,8 |
a,16 g,16 a,16 bf,16 a,16 g,16 fs,16 e,16 d,16 c16 d16 ef!16 d16 c16 bf,16 a,16 |
g,16 f16 g16 af16 g16 f16 ef16 d16 c16 b,16 c16 cs16 d16 ef16 d16 c16 |
bf,!16 a,16 bf,16 b,16 c8 d8 g,16 d16 bf,16 d16 g16 d16 bf,16 g,16 |
} }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 21" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone alla Settima" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
