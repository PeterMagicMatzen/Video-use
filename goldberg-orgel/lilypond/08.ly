\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-08-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2. | fs,2. | e,2. | d,2 c,4 | b,2. | c,2 d,4 | e,4 c,4 d,4 | g,2. | g,2. | fs,2. | e,2 fs,8 g,8 | a,2. | fs,2. | g,2. | a,2. | d,2. | }
\repeat volta 2 { d'8-. a8-. fs8-. d8-. r16 c'16 b a | g8-. d8-. b,8-. g,8-. r16 f16 e d | c8. b,16 a,8. g,16 fs,8. e,16 | ds,8. cs16 b,8. as,16 b,16 a, g, fs, % ?
 | e,8-. g,8-. b,8-. g,8-. e,8 d16 c % ?
 | a,8. d16 c8. b,16 a,16 g, fs, e, % ?
 | ds,8 ds8 e8 c8 a,8 b,8 | e,8-. g,8-. b,8-. e8-. r16 d c b, | c8 r8 r4 r16 c16 b, as, % ?
 | b,8 r8 r4 r16 b,16 a, gs, % ?
 | e,8 r8 r4 r16 fs16 e d % ?
 | b,8 r8 r4 r16 c16 b, a, % ?
 | g,8-. b,8-. d8-. f8-. r16 f16 e d | c8-. e8-. g8-. c'8-. r16 c16 b, c | d,8-. fs,8-. a,8-. c8-. r16 c16 b, c | g,8 b,8 d8 fs8 g4 % ?
 | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 8" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
