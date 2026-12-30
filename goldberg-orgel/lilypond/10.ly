\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-10-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,1 | fs,1 | e,1 | d,2~ d,8 c,4. | b,1 | c,2~ c,8 d,4. | e,4. c,4 d,4. | g,1 | g,1 | fs,1 | e,2~ e,8 fs,4 g,8 | a,1 | fs,1 | g,1 | a,1 | d,1 | }
\repeat volta 2 { d8 e fs g a4 c4 | b,8 d e fs g-. a-. b4~ | b4 a8 gs a2~ | a4 fs b a | g8 a b a g fs g e | a8 b c' b a g a fs | b8 a g a b a b b, | e8 b, a, b, g, fs, g, e, | cs32 b, cs8. cs4 cs16 b, cs b, cs b, a, b, % ?
 | d4 b,4 g,4-. b,4-. | c4 e a,4 g4-. | fs32 g fs8. e8 fs d e fs d | g4 a b g-. | c2 r4 a,4-. | d2 r4 d4-. | g2 g,2 | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 10" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
