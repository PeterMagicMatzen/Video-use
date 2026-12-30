\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-18-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,1 | fs,1 | e,1 | d,2~ d,8 c,4. | b,1 | c,2~ c,8 d,4. | e,4. c,4 d,4. | g,1 | g,1 | fs,1 | e,2~ e,8 fs,4 g,8 | a,1 | fs,1 | g,1 | a,1 | d,1 | }
\repeat volta 2 { r4 d8 e8 fs4 d4 | g4 g,4 g4 a8 b8 | c'4 b4 a4 g8 a8 | b4. a8 g8 fs8 e8 ds8 | e4 e'8 d'8 c'4 b4 | a4 b8 c'8 fs4 g8 a8 | ds4 e8 fs8 b,4 cs8 ds8 | e4 e8 ds8 e4 fs8 g8 | a4 g8 a8 fs4 e8 fs8 | g4 fs4 e4 d4 | c4 b,4 a,4 g4 | fs4 e8 fs8 g4 fs8 g8 | e4 d8 e8 fs4 e8 fs8 | ds4 cs8 ds8 e8 d8 c8 b,8 | c4 a,4 d4 d,4 | g,4 d4 g2 | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 18" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone alla Sesta" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
