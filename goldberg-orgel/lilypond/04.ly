\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-04-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,4. | fs,4. | e,4. | d,4 c,8 | b,4. | c,4 d,8 | e,8 c,8 d,8 | g,4. | g,4. | fs,4. | e,4 fs,16 g,16 | a,4. | fs,4. | g,4. | a,4. | \alternative { { d,4. | } { r4. | } } }
\repeat volta 2 { d4 c8 | b,4 g,8 | % ?
 c8 fs,8 a,8 | b,8 ds8 b,8 | e8 g8 e8 | a8 fs8 e8 | % ?
 a8 b8 b,8 | e4 d8 | % ?
 c4. | c8 b,4 | % ?
 b,8 a,8 c8 | fs,8 e,8 fs,8 | g,8 b,8 g,8 | c4. | b,8 a,8 c8 | % ?
 \alternative { { g,8. a,16 b,16 cs16 | } { g,8 r16 d16 e16 fs16 | % ?
 } } } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 4" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
