\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-30-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { \partial 8 r8 | g,2 fs,2 | e,2 d,4. c,8 | b,2 c,4. d,8 | e,8 c,4 d,8 g,2 | g,2 fs,2 | e,4. g,8 a,2 | fs,2 g,2 | a,2 d,4. }
\repeat volta 2 { \partial 8 r8 | d'4 c'4 b4 g4 | c'8 b8 c'8 a8 b4. a8 | g8 e'8 g8 e'8 a4. as8 % ?
| b4 b,4 e4. d8 | c4 c4 b,4. c16 b,16 | a,4. b,16 c16 d4. c16 d16 | g,8 a,8 b,8 g,8 c4. cs8 | d2 g,4. } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 30" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
