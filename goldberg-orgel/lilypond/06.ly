\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-06-bwv-988-parts.ily"
ground = { \global \clef bass
g,4. | \repeat volta 2 { fs,4. | e,4. | d,4 c,8 | b,4. | c,4 d,8 | e,8 c,8 d,8 | g,4. | g,4. | fs,4. | e,4 fs,16 g,16 | a,4. | fs,4. | g,4. | a,4. | \alternative { { d,4. | g,4. | } { r4. | } } }
d16 cs d e fs d | \repeat volta 2 { g16 fs e fs g e | a g fs g a fs | b a gs a b gs | c' b a b c' b | as8-. as,8-. r8 | b8-. b,8-. r8 | e,8 e16 d c b, | a,16 c e g fs e | fs8-. g,8-. r8 | g8-. a,8-. r8 | a8-. b,8-. r8 | b8-. c8-. r8 | cs8-. cs,8-. cs8-. | d8-. d,8-. d8-. | \alternative { { g,8 g16 fs e g | fs16 e d e fs d | } { g,8-. d8-. g8-. | } } } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 6" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone alla Seconda" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
