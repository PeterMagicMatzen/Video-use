\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-02-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2 | fs,2 | e,2 | d,4. c,8 | b,2 | c,4. d,8 | e,8 c,4 d,8 | g,2 | g,2 | fs,2 | e,4. g,8 | a,2 | fs,2 | g,2 | a,2 | \alternative { { d,2 | } { r2 | } } }
\repeat volta 2 { d'8 cs'8 d'8 a8 | b8 a8 b8 fs8 | c'16 c16 b,16 d16 c16 b,16 a,16 c16 | b,16 b16 a16 c'16 b16 a16 g16 fs16 | g8 fs8 g8 e8 | a8 g8 a8 fs8 | b8 as8 b8 b,8 | e,16 e16 ds16 fs16 e16 d16 c16 b,16 | c8 b,8 c8 a8 | b,8 a,8 b,8 g8 | a,8 g,8 a,8 fs8 | fs16 d16 c16 e16 d16 c16 b,16 a,16 | g,16 g16 f16 a16 g16 fs16 e16 d16 | c16 c'16 b16 d'16 c'16 b16 a16 g16 | fs16 g16 fs16 a16 b,8 d8 |
 \alternative { { g,8 g16 fs16 g16 a16 b16 c'16 | } { g8 d8 g,4 | } } } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 2" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
