\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-16-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,1 | fs,1 | e,1 | d,2~ d,8 c,4. | b,1 | c,2~ c,8 d,4. | e,4. c,4 d,4. | g,1 | g,1 | fs,1 | e,2~ e,8 fs,4 g,8 | a,1 | fs,1 | g,1 | a,1 | \alternative { { d,1 | } { \time 3/8 r4. | } } }
\repeat volta 2 { R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | R4. | d,4.~ | d,4.~ | d,4.~ | d,4.~ | d,4.~ | d,4 d16 c | b,16 d c e d fs | e8( c) d | \alternative { { g,16 fs, g, a, b, c | d8 d,8 r8 | } { \time 2/2 r1 | } } } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 16" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
