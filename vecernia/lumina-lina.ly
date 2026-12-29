\version "2.26.0"

\include "localdefines.ly"
\include "preamble.ly"
\include "custom-macros.ily"

\header {
  title = "Lumină lină"
  subtitle = "glasul VIII (Ni)"
  composer = "După Vecernierul – Anastasimatarul Uniformizat (BOR 2002)"
  tagline = ##f
}

\layout {
  \context {
    \Score
    \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/8)
  }
  \context {
    \Staff
    \remove Metronome_mark_engraver
    \remove Time_signature_engraver
  }
}


global = {
  \key c \major
  \cadenzaOn
  \autoBeamOn
}

partMusic = \relative c' {
  \global
  % Lu -- mi -- nă li -- nă a sfin -- tei sla -- ve
  c4 d e f->( e8[ d]) c4. d8 e4 f g->( a) g4. \breathe \break 
  % a Ta -- tă -- lui ce -- resc,
  g8 a4-> g a b c2 \breathe
  % Ce -- lui fă -- ră de moar -- te,
  bes4->( a) g4. a8 g4 f e( d) c2 \breathe \break
  % a Sfân -- tu -- lui, Fe -- ri -- ci -- tu -- lui,
  e4 g-> f e2 g4 a8([ b]) c4-> b8([ a]) g2 \breathe 
  % I -- i -- su -- se Hris -- toa -- se.
  g4 g a2-> f4 f a->( g8[ f]) e4. \breathe \break
  % Ve -- nind la a -- pu -- sul soa -- re -- lui,
  c8 e2 e4 e d-> c f-> e d4. \breathe
  % vă -- zând lu -- mi -- na cea de sea -- ră,
  d8 g4-> e a-> g f e d8([ e] d4) c2 \breathe \break
  % lă -- u -- dăm pre Ta -- tăl, pre Fi -- ul
  c4 c8([ d]) e4 f g->( a) g a8([ b]) c4->( g8[ f]) g2 \breathe
  % și pe Sfân -- tul Duh, Dum -- ne -- zeu.
  f4 e a8->([ bes] a4) g( f8[ e]) d([ e] f4) e d c2 \breathe \break
  % Vred -- nic ești în toa -- tă vre -- mea
  c'4.-> b8 c4. g8 a4 b c->( b8[ a]) g4. \breathe
  % a fi lă -- u -- dat de gla -- suri cu -- vi -- oa -- se,
  g8 a4-> g f e4. e8 g4 g f e f8->([ g f e]) d2 \breathe \break
  % Fi -- ul lui Dum -- ne -- zeu,
  e4( f8[ e]) d([ e]) c([ d]) e4 f g2 \breathe
  % Cel de dai vi -- a -- ță;
  a4 b c4.-> b8 d->([ c b a]) g4. \breathe \break
  % pen -- tru a -- ceas -- ta lu -- mea Te mă -- re -- ște.
  e8 f4 g a2 g a4-> g f e8([ d]) f2 e \breathe
  % Te mă -- re -- ște.
  g8([ a]) b([ c]) d2->( c4 b) c2. r4 \bar "|."
}
				
partLyrics = \lyricmode {
  Lu -- mi -- nă li -- nă a sfin -- tei sla -- ve
  a Ta -- tă -- lui ce -- resc,
  Ce -- lui fă -- ră de moar -- te,
  a Sfân -- tu -- lui, Fe -- ri -- ci -- tu -- lui,
  I -- i -- su -- se Hris -- toa -- se.
  Ve -- nind la a -- pu -- sul soa -- re -- lui,
  vă -- zând lu -- mi -- na cea de sea -- ră,
  lă -- u -- dăm pre Ta -- tăl, pre __ Fi -- ul
  și pe Sfân -- tul Duh, Dum -- ne -- zeu.
  Vred -- nic ești în toa -- tă vre -- mea
  a fi lă -- u -- dat de gla -- suri cu -- vi -- oa -- se,
  Fi -- ul lui Dum -- ne -- zeu,
  Cel de dai vi -- a -- ță;
  pen -- tru a -- ceas -- ta lu -- mea
  Te mă -- re -- ște.
  Te mă -- re -- ște.
}

\score {
  \new Staff \with {} {
    <<
      \new Voice = "melody" { \partMusic }
      \new Lyrics \lyricsto "melody" { \partLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}