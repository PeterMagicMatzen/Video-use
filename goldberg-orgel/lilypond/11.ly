\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-11-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2. | fs,2. | e,2. | d,2 c,4 | b,2. | c,2 d,4 | e,4 c,4 d,4 | g,2. | g,2. | fs,2. | e,2 fs,8 g,8 | a,2. | fs,2. | g,2. | a,2. | d,2. | }
\repeat volta 2 { d,2. % ?
| d,4. g,4. % ?
| c2. | b,4.~ b,8. a,8. | g,4.~ g,8. g,8. | a,4.~ a,8. as,8. | b,4.~ b,8. b,8. | e,4.~ e,8. r8. | r8. c,8. d,4.~ | d,8. d,8. d,4.~ | d,8. d,8. d,4.~ | d,8. d,8. d,4.~ | d,8. d,8. d,4.~ | d,8. d,8. d,4.~ | d,8. d,8. d,4. | g,2. | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 11" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
