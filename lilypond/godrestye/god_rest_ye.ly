\version "2.26.0"
%{
Long ago I found a neat littler arrangement for the English Christmas
Carol "God Rest ye Merry Gentleman". Barely readable and a little boring.
Still, the song is nice and the elementary base is, too.

Today I decided to do a proper Lilypond-based guitar tab of this base.

Markus-Hermann Koch, mhk@markuskoch.eu, November 30th, 2026.
%}
% > Macros. ----------------------------------------------------------
% Set minimum fret for a given chord/note.
% @param fretNumber: Minimum fret to be used for the target music.
% @param music: Target music the fret setting should apply to.
% Usage: \withMin Fret 3 { fis cis' }. Enforces second and first string.
withMinFret =
#(define-music-function (fretNumber music) (number? ly:music?)
   #{
     \set TabStaff.restrainOpenStrings = ##t
     \set TabStaff.minimumFret = #fretNumber
     #music
     \unset TabStaff.minimumFret
     \unset TabStaff.restrainOpenStrings
   #})
% < ------------------------------------------------------------------

% > Header. ----------------------------------------------------------
\paper
{
    markup-system-spacing =
    #'((basic-distance . 25)       % The ideal target distance
       (minimum-distance . 30)     % The closest they are allowed to get
       (padding . 5)               % Absolute clear space between them
       (stretchability . 25))      % Allows it to stretch further if needed
  
  % Forces this specific tune to fit perfectly on 2 pages
  %page-count = #3
  
  %ragged-bottom = ##f  % << ##t means true. Consequently, ##f stands for false.
  %ragged-last-bottom = ##f
  
  % Forces the last line on the last page to stop naturally instead of stretching to the paper's right edge.
  ragged-last = ##f
  bottom-margin = 18\mm
  last-bottom-spacing.basic-distance = #8

  % Drops the indentation of the first line in a "paragraph" that is reserved for instrument name.
  indent = #0
}

\header {
  title = "God Rest ye Merry, Gentlemen"
  subtitle = "English Christmas Carol"
  arranger = "Arr.: MHK"
}
% < -----------------------------------------------------------------

% > INTRO. ==========================================================
layout_instructions =
{
  \tempo 4 = 100
  \time 4/4
  
  \partial 4
  
  s4
  
  % "Intro A".
  \repeat volta 2
  {
    s1 * 3  % << "s1 * 3" means an invisible blank space. Three times.
    \alternative
    {
      { s1 } % 1st ending lasts 1 measure
      { s1 } % 2nd ending lasts 1 measure
    }
  }
  
  \break  % << Newline.

  % Main part.
  s1 s s s s \break
  s s s s s s
  \fermata \bar "|."
  
  
}

melody = \relative c
{
  % VoiceOne ensures that note stems point up and pauses are placed topside.
  \voiceOne
  % Intro and two voltas.
  a'4
  a e' e d c b a g a b c d
  e2. a,4
  e'2. e4
  
  % Main part.
  <a, d f> d e f
  g a e d
  <e, a c> a b c
  d2 c4 d
  <g, c e>2 f'4 e
  e d c b
  a2 c8( b) a4

  d2 c4 d e f g a e d c b
  <e, a>1
  %<e a c e>4\arpeggio\f d'8 c b4
}

base = \relative c
{
  % VoiceOne ensures that note stems point down and pauses are placed bottomside.
  \voiceTwo
  
  s4
  % Intro and two voltas.
  a2 e a e a e
  a s
  a2. s4

  % Main part.
  d1 e2 e,
  a e g2 s
  c1 
  e2 e,
  a1
  b2 s
  c e
  a, e
  a1
}
% < End of INTRO. ====================================================

% > Chord letters. ===================================================
primerosNames = \chordmode
{
  % Intro A, repeated.
  s4 a1:m/e a1:m/e a1:m/e a1:m/e a1:m/e a1:m/e
  d:m a:m/e a:m/e g2. c4 c1 e a:m1 b:m c2 a:m/e a1:m/e a:m
}

% --- DOCUMENT LAYOUT ---
% Music content in a variable for feeding both \layout{} for pdf
% generation and \midi{} for creation of a timidity-able preview.
my_music =
{
  << \layout_instructions
    \new Voice { \melody } \new Voice { \base } >>
}

\book
{

\score
{
  <<
    \new ChordNames
    {
      \set chordChanges = ##t
      \primerosNames
    }
    
    \new Staff \with { \omit StringNumber \numericTimeSignature }
    {
      \clef "treble_8"
      \my_music
    }

    \new TabStaff \with { \omit TimeSignature }
    {
      << \layout_instructions
        \new TabVoice { \melody } \new TabVoice { \base } >>
    }
  >>
  \layout { }
} % end of pdf printer score.

\score
{
  \unfoldRepeats
  { \new Staff {\my_music } }
  % timidity -T 100 god_rest_ye.midi 
  \midi {}
}

} % end of book.
