\version "2.24.0"
\language "english"
#(set-global-staff-size 15)
\include "variation-03-bwv-988-parts.ily"
ground = { \global \clef bass
\repeat volta 2 { g,2. fs,2. | e,2. d,2 c,4 | b,2. c,2 d,4 | e,4 c,4 d,4 g,2. | g,2. fs,2. | e,2 fs,8 g,8 a,2. | fs,2. g,2. | a,2. d,2. | }
\repeat volta 2 { d8 fs8 a8 d'8 c'16 b16 a16 g16 fs8 a8 d8 g8 a8 b8 | c'16 d'16 c'16 b16 a16 g16 fs16 e16 fs16 g16 a16 fs16 b8 fs8 g8 a16 c'16 b16 a16 g16 fs16 | g16 a16 g16 fs16 e16 d16 c16 b,16 a,16 b,16 c16 a,16 b,8 fs8 b8 b8 a8 fs8 | c'16 d'16 c'16 b16 a16 g16 fs16 e16 fs16 b16 a16 b16 e8 g8 b8 e'8 e8 d8 | c8 c'8 b8 a4. a8 c'8 a8 fs8 d8 d'8 | b16 c'16 b16 a16 g16 fs16 e8 g8 d8 g,16 a,16 b,16 g,16 a,16 b,16 d8 d,8 fs8 % ?
 | g16 a16 b16 g16 a16 b16 a8 c'8 fs8 b16 a16 g16 b16 a16 g16 a16 g16 fs16 e16 d16 c16 % ?
 | g16 fs16 e16 d16 c16 b,16 c8 a,8 d8 g,16 b,16 d16 g16 d16 b,16 g,4. | } }
\paper { #(set-paper-size "a4landscape") indent = 16\mm short-indent = 10\mm
  top-margin = 12\mm bottom-margin = 9\mm left-margin = 14\mm right-margin = 14\mm
  print-page-number = ##f
  bookTitleMarkup = \markup \fill-line { \fontsize #5 \fromproperty #'header:title }
  oddFooterMarkup = \markup \fill-line { \fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }
  evenFooterMarkup = \oddFooterMarkup }
\header { title = "Variation No. 3" tagline = ##f }
\score { \keepWithTag layout <<
  \new PianoStaff \with { instrumentName = "Man." shortInstrumentName = "Man." } <<
    \new Staff = "upper" { \tempo "Canone all' Unisono" \clef treble \rightHand }
    \new Staff = "lower" \leftHand >>
  \new Staff \with { instrumentName = "Ped." shortInstrumentName = "Ped." } \ground >>
  \layout {} }
