\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-12-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2. | fs,2. | e,2. | d,2 c,4 | b,2. | c,2 d,4 | e,4 c,4 d,4 | g,2. | g,2. | fs,2. | e,2 fs,8 g,8 | a,2. | fs,2. | g,2. | a,2. | d,2. | }
\repeat volta 2 { d4 d4 c4 | b,8 c8 b,8 a,8 g,8 a,16 b,16 | c8 b,8 c8 e8 a,8 c8 | b,4 r4 r4 | r8 e8 fs8 g8 a8 b8 | c'16 d' c' b c' b a g a fs g a | b16 c' b a b fs ds fs b, ds cs b, | e16 c b, a, g, b, e ds e8 d8 | c8 c'8 r16 e16 d c d c b, a, | b,8 b8 r16 d16 c b, c b, a, gs, | a,8 a8 r16 b16 a g a g fs e | fs16 e d cs d c b, a, b, a, g, fs, | g,16 a g fs g fs e ds e4~ | e16 d c e d4. a,8 | b,8 r8 r8 e8 c8 d8 | g,4~ g,16 b, d fs g4 | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 12" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone alla Quarta" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
