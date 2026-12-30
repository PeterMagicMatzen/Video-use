\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-09-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2 fs,2 | e,2 d,4. c,8 | b,2 c,4. d,8 | e,8 c,4 d,8 g,2 | g,2 fs,2 | e,4. g,8 a,2 | fs,2 g,2 | a,2 d,2 | }
\repeat volta 2 { \relative d {
    d8 d'4 c!8  b16 a b c  b a g fs |
    g8 g'4 fs8  e16 ds e fs  e d c! b |
    as16 e' fs g  a!8 a,!  g16 a b g  e fs g e |
    c'8 a b b,  e,4 r8 e'~ |
    e8 c d e  a, a'  e16 d e fs |
    g16 a b g  a fs g a  d, e fs g  fs e d c |
    b g a b  c d e fs  g a b a  g fs e d |
    c b c a  d8 d,  g b16 d  g4 | } } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 9" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone alla Terza" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
