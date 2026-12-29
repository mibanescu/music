\version "2.24.0"

\header {
  title = "Troparul Iordanului"
  tagline = ##f
}

global = {
  \key c \major
  \time 2/4
  \autoBeamOn
}

soprano = \relative c' {
  \global
  % În Ior -- dan bo -- te -- zân -- du -- Te Tu, Doam -- ne,
  d4 d g2 f4 g a g f e f( g) g2 \break
  % în -- chi -- na -- rea Tre -- i -- mii s-a a -- ră -- tat.
  f4 g a8([ b] a4) g f f8([ g] a4) g f f e d2 \break
  % Că gla -- sul Pă -- rin -- te -- lui a măr -- tu -- ri -- sit Ți -- e,
  d4 a' g a b a g g f e f g a( b) g2 \break
  % Fiu iu -- bit pe Ti -- ne nu -- mi -- du -- Te.
  a4 g f e f( g) g f f e d2 \break
  % Și Du -- hul în chip de po -- rum -- bel a a -- de -- ve -- rit
  r4 d4 a'8([ b] a4) g4. f8 g4( f) e f g g f e f g a8([ b] a4) \break
  % în -- tă -- ri -- rea cu -- vân -- tu -- lui.
  g4 g f( e) f g f f8([ e]) d2
  % Cel ce Te-ai a -- ră -- tat, Hris -- toa -- se Dum -- ne -- ze -- u -- le  și
  g4( a) a f g a b a g f f e f g g4. g8
  % lu -- mea ai lu -- mi -- nat mă -- ri -- re Ți -- e!
  a4( g) f f e f g f e d e( f) d2 \bar ":|."
}

alto = \relative c' {
  \global
  d4 d d2 d4 d f d d cis d2 d
  d4 d f2 d4 d d f d d d cis d2
  d4 f d f f f d d d cis d d f2 d2
  f4 d d cis d2 d4 d e cis d2
  r4 d4 f2 e4. d8 d2 cis4 d d d d cis d d f2
  d4 d d cis d d d d d2
  d4( f) f f e f f f d d d cis d d d4. d8
  f4 d d d cis d d d cis d cis2 d2 \bar ":|."
}

tenor = \relative c' {
  \global
  a4 a b2 a4 b c b a a a2 b
  a4 b c2 b4 a a c b a a a d2
  a4 d b c d d b b a a a b d2 b2
  c4 b a a a( b) b a a g f2
  r4 f a2 c4. a8 b4 a a a b b a a a b c2
  b4 b a2 a4 b a g f2
  b4 c c c c c d c b a a a a b b4. b8
  c4 b a a a a b a a a g2 f
  \bar ":|."
}

bass = \relative c {
  \global
  d4 d g2 d4 g f g d a d2 g
  d4 g f2 g4 d d f g a a a, d2
  d4 d g e b d g g d a d g d( b) g'2
  f4 g a a, d( g) g a a, a d2
  r4 d d2 c4. d8 g4 a a, d g g d a d g f2
  g4 g a a, d g d d d2
  g4 f f f c f b, f' g a d, a d g g4. g8
  f4 g a a a, d a d a a a2 d
  \bar ":|."
}

lyricsText = \lyricmode {
  În Ior -- dan bo -- te -- zân -- du -- Te Tu, Doam -- ne,
  în -- chi -- na -- rea Tre -- i -- mii s-a a -- ră -- tat.
  Că gla -- sul Pă -- rin -- te -- lui a măr -- tu -- ri -- sit Ți -- e,
  Fiu iu -- bit pe Ti -- ne nu -- mi -- du -- Te.
  Și Du -- hul în chip de po -- rum -- bel a a -- de -- ve -- rit
  în -- tă -- ri -- rea cu -- vân -- tu -- lui.
  Cel ce Te-ai a -- ră -- tat, Hris -- toa -- se Dum -- ne -- ze -- u -- le
  și lu -- mea ai lu -- mi -- nat mă -- ri -- re Ți -- e!
}

\score {
  \new ChoirStaff <<
    \new Staff = "SA" \with {
      instrumentName = \markup \center-column { "S" "A" }
    } <<
      \new Voice = "soprano" { \voiceOne \soprano }
      \new Voice = "alto" { \voiceTwo \alto }
    >>
    \new Lyrics \lyricsto "soprano" \lyricsText
    \new Staff = "TB" \with {
      instrumentName = \markup \center-column { "T" "B" }
    } <<
      \clef bass
      \new Voice = "tenor" { \voiceOne \tenor }
      \new Voice = "bass" { \voiceTwo \bass }
    >>
  >>
  \layout { }
  \midi {
    \tempo 4 = 120
  }
}
