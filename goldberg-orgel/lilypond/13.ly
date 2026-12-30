\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-13-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2. | fs,2. | e,2. | d,2 c,4 | b,2. | c,2 d,4 | e,4 c,4 d,4 | g,2. | g,2. | fs,2. | e,2 fs,8 g,8 | a,2. | fs,2. | g,2. | a,2. | d,2. | }
\repeat volta 2 { d'4. c'16 b c'8 a8 % ?
| b4. d'8 g8 b8 | c'4. b8 c'8 a8 | b4. b,8 cs8 ds8 | e,8 g16 a g8 fs8 e4 % ?
| a,8 a16 g a8 c'8 a8 fs8 | b,8 ds8 e8 g8 b4 | e2 e8 d8 | c4 r8 c'8 b8 as8 | b8 b,8 r8 b8 a8 gs8 | a8 a,8 r4 r4 | r8 a,8 d,8 fs,8 a,8 d8 | g,8 g8 a8 b8 r8 f8 % ?
| c8 e8 f8 fs8 g8 fs16 e16 | d4. fs8 g8 fs8 | g,4 r4 g,4 | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 13" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
