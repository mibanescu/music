\version "2.24.0"

\header {
  title = "Troparul Botezului Domnului"
  subtitle = "Glasul I"
  composer = "după Dimitrie Cunțanu"
  tagline = ##f
}

global = {
  \key g \major
  \time 2/4
  \autoBeamOn
}

troparNotes = \relative c' {
  \global
  \tempo "Allegretto"
  % În Ior -- dan bo -- te -- zân -- du -- Te Tu, Doam -- ne,
  e4 e a2 g4 a b a g fis g( a) a2 \break
  % în -- chi -- na -- rea Tre -- i -- mii s-a a -- ră -- tat.
  g4 a b2 g4 g a( b) a g g fis e2 \break
  % Că gla -- sul Pă -- rin -- te -- lui a măr -- tu -- ri -- sit Ți -- e,
  r4 e a2 g4 fis g a a2 g4 g g g g( fis) g( a) a2 \break
  % Fiu iu -- bit pe Ti -- ne nu -- mi -- du -- Te.
  c4 a b g a( b) a g g fis e2 \break
  % Și Du -- hul în chip de po -- rumb a a -- de -- ve -- rit
  r4 e a2( b4 c) a g g( fis) g a a2 g4 g g a b2 \break
  % în -- tă -- ri -- rea cu -- vân -- tu -- lui.
  g4 g a( b) a g g fis d2
  % Cel ce Te-ai a -- ră -- tat, Hris -- toa -- se Dum -- ne -- ze -- u -- le
  b'8( c d4) c b a g a2 \break r4 e a2 e e4 e fis( g a) g a2
  % și lu -- mea ai lu -- mi -- nat mă -- ri -- re Ți -- e!
  r4 a b( c) a g \break fis g a2 r4 a a( g) fis( g) b( a g fis) e2 \bar "|."
}


lyricsText = \lyricmode {
  În Ior -- dan bo -- te -- zân -- du -- Te Tu, Doam -- ne,
  în -- chi -- na -- rea Tre -- i -- mii s-a a -- ră -- tat.
  Că gla -- sul Pă -- rin -- te -- lui a măr -- tu -- ri -- sit Ți -- e,
  Fiu iu -- bit pe Ti -- ne nu -- mi -- du -- Te.
  Și Du -- hul în chip de po -- rumb a a -- de -- ve -- rit
  în -- tă -- ri -- rea cu -- vân -- tu -- lui.
  Cel ce Te-ai a -- ră -- tat, Hris -- toa -- se Dum -- ne -- ze -- u -- le
  și lu -- mea ai lu -- mi -- nat mă -- ri -- re Ți -- e!
}

\score {
    \new Staff \with {} <<
      \new Voice = "melody" { \troparNotes }
            \new Lyrics \lyricsto "melody" { \lyricsText }
    >>
  \layout { }
  \midi {
    \tempo 4 = 120
  }
}
