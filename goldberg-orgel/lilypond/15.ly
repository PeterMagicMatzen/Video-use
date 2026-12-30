\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-15-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2 | f,2 | ef,2 | d,4. c,8 | bf,2 | c,4. d,8 | ef,8 c,4 d,8 | g,2 | g,2 | f,2 | ef,4. g,8 | a,2 | fs,2 | g,2 | a,2 | d,2 | }
\repeat volta 2 {
d16 ef'16 ef'16 d'16 d'16 c'16 c'16 bf16 |
bf16 fs16 fs16 g16 g16 d16 d8 |
d16 c32 bf,32 c16 f,16 f16 bf,16 ef8 |
ef16 d32 c32 d32 c32 bf,16 ef16 g,16 af,16 bf,16 |
c,16 g,16 c16 bf,16 af,16 g,16 af,8 | % ?
a,16 af16 bf16 af16 g16 f16 ef16 f16 |
g16 af16 bf8 bf,8. af16 | % ?
g16 f16 f16 ef16 f16 g16 g16 af16 |
c8 b,8 r16 a,16 b,16 g,16 |
c8 c,8 r8 c8 |
c16 d16 ef16 bf16 a16 bf16 c'16 g16 | % ?
g8 fs16 g16 a16 bf32 c'32 d'32 ef'32 c'16 |
bf32 d'32 c'16 bf32 c'32 a16 g32 a32 f16 ef32 f32 d16 | % ?
c16 ef32 d32 ef16 fs,16 g,8 r16 c16 | % ?
d8 r16 ef16 c8 d8 |
g16 d32 c32 bf,32 c32 a,16 g,4 |
} }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 15" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone alla Quinta" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
