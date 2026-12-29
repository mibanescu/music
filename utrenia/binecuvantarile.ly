\version "2.26.0"

\include "localdefines.ly"
\include "preamble.ly"
\include "custom-macros.ily"

\header {
  title = "Binecuvântările Învierii"
  subtitle = "Glasul V (Pa / Ke)"
  composer = "După Utrenierul – Anastasimatarul Uniformizat (BOR 2004)"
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
}

% --- Stih ---
stihMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  c4 b a g a b c->( d) c b {\slashedAfterGrace d4-> e8} d4 c b c8->( [ d] c4) \break
  b a g->( a) b b c2-> a2 r4 \bar "|."
}

stihLyrics = \lyricmode {
  Bi -- ne -- cu -- vân -- tat ești, Doam -- ne,
  în -- va -- ță -- ne pre noi în -- drep -- tă -- ri -- le Ta -- le.
}

\score {
  \header {
    midititle = "Stih"
  }
  \new Staff \with { instrumentName = \markup \small "Stih." } {
    <<
      \new Voice = "melody" { \stihMusic }
      \new Lyrics \lyricsto "melody" { \stihLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

stihulMarkup = \markup {
  \fill-line {
    \line {
      \bold "Stihul:"
      \italic "Binecuvântat ești, Doamne, învață-ne pre noi îndreptările Tale."
    }
  }
}

% --- Tropar I ---
troparIMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  a4 a g a b c->( d) c d e-> c \acciaccatura {d8} c4->( b) a( b) c2 \breathe \break
  c4 b d->( c) b->( a) b b c-> b a2 \breathe \break
  a4 a b-> g a->( b c d) c c c b c-> b a4 b c2 \breathe \break
  b4 c d e->( d) c b c->( d) c2 b4 a g->( a) b b c2-> a2 \breathe \break
  b4 c d2 a4 \acciaccatura { b8 } a4->( g) fis g d'->(c b8[ c16 d16 b8 a8]) a2. r4 \bar "|."
}

troparILyrics = \lyricmode {
  So -- bo -- rul în -- ge -- resc __ s-a mi -- rat vă -- zân -- du -- Te,
  în -- tre cei __ morți __ so -- co -- tit fi -- ind
  și pu -- te -- rea mor -- ții, Mân -- tu -- i -- to -- ru -- le, sur -- pând
  și îm -- pre -- u -- nă cu Ti -- ne pre A -- dam ri -- di -- cân -- du-l
  și din iad pre toți __ slo -- bo -- zin -- du-i.
}

\score {
  \new Staff \with { instrumentName = \markup \small "I." } {
    <<
      \new Voice = "melody" { \troparIMusic }
      \new Lyrics \lyricsto "melody" { \troparILyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

\stihulMarkup

% --- Tropar II ---
troparIIMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  a4-> g4 a( b c d) e-> d d-> c c b c->( d) c \break
  b a b c-> b c2-> g4 \breathe a b b c-> b a2 \breathe \break
  c2 c4 c d-> c c b c8->[ d c b] a4.-> \break c8 b4-> a b b c-> b a2 \breathe
  a4 d-> b c8([ d] c4) b \break a g a c( d) a2 \breathe
  a4 a b c d8->([ c] d4) a4. \break g8 fis4 g d'->( c) b8([ a]) g4 a2. r4 \bar "|."
}

troparIILyrics = \lyricmode {
  Pen -- tru ce __ mi -- ruri, prin mi -- los -- ti -- vi -- re, a -- mes -- te -- cați cu la -- crimi, o u -- ce -- ni -- țe -- lor?
  În -- ge -- rul cel ce a stră -- lu -- cit __ la mor -- mânt, a zis mi -- ro -- no -- si -- țe -- lor:
  Ve -- deți voi groa -- pa și în -- țe -- le -- geți că Mân -- tu -- i -- to -- rul a în -- vi -- at __ din __ mor -- mânt.
}

\score {
  \new Staff \with { instrumentName = \markup \small "II." } {
    <<
      \new Voice = "melody" { \troparIIMusic }
      \new Lyrics \lyricsto "melody" { \troparIILyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

\stihulMarkup

% --- Tropar III ---
troparIIIMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  % Clause 1: Foarte de dimineață
  c4->( b) a a \acciaccatura {b8} a4 g c->( b) a4. \breathe
  % Clause 2: mironosițele femei au alergat la groapa Ta tânguindu-se
  g8 a4 b d-> c8([ b]) a4 b c4. \breathe \break b8 c4 d e-> d c-> b c8->([ d] c4 b a) b b \acciaccatura{d8} c4-> b a2 \breathe \break
  % Clause 3: dar înaintea lor a stat îngerul și a zis
  g4 a b c8->([ d]) b4 c2 c4 d-> c( b) a g a b c2 \breathe \break
  % Clause 4: Vremea tânguirii a încetat, nu mai plângeți
  e4-> d c b c8->([ d] c4) b a g a b2^\markup {\italic "rall."} d4-> c b8->([ c] b4) a2^\markup{\italic "a tempo"} \break
  % Clause 5: ci Apostolilor spuneți Învierea
  b4 c d8->([ e] d4) c b a2 a4-> g fis g^\markup{\italic "rall."} d'->( c b8[ c16 d b8 a]) a2. \bar "|."
}

troparIIILyrics = \lyricmode {
  Foar -- te de di -- mi -- nea -- ță,
  mi -- ro -- no -- si -- țe -- le fe -- mei au a -- ler -- gat la groa -- pa Ta __ tân -- gu -- in -- du -- se;
  dar î -- na -- in -- tea lor a stat în -- ge -- rul și a zis:
  Vre -- mea tân -- gu -- i -- rii a în -- ce -- tat, nu mai plân -- geți,
  ci A -- pos -- to -- li -- lor spu -- neți În -- vi -- e -- rea.
}

\score {
  \new Staff \with { instrumentName = \markup \small "III." } {
    <<
      \new Voice = "melody" { \troparIIIMusic }
      \new Lyrics \lyricsto "melody" { \troparIIILyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

\stihulMarkup

% --- Tropar IV ---
troparIVMusic = \relative c'' {
  \global
  r8 g8 a4 b4 c4-> b4 a4 b4 c4.->
  b8 c4->( d) c
  \break
  a4 g4 a4
  c8->([ d8]) b4 c4
  b4 a4 b4
  c4-> b4 a4
  g4 a2-> \breathe \break
  a4->( g4) c4-> b4
  a2 a4 b4
  c8->( d8) c4 b4 \break
  g4 a4 d4-> b4 c2.
  c4 d4
  e4->( d4) c4 b4
  c8->([ d8] c4) \break
  b a c8->([ d8]) b8[( a8]) g4 a2
  c4 b a b c d4. \break
  b8 a4 g^\markup{\italic "rall."}
  d'4->( c4)
  b8[( a8]) g4
  a2. r4
  \bar "|."
}

troparIVLyrics = \lyricmode {
  Mi -- ro -- no -- si -- țe -- le fe -- mei, cu mi -- ruri ve -- nind la groa -- pa Ta, Mân -- tu -- i -- to -- ru -- le, au plâns;
  iar __ în -- ge -- rul că -- tre dân -- se -- le a gră -- it, zi -- când:
  Pen -- tru ce __ so -- co -- tiți __ pre Cel viu __ cu __ cei morți?
  Căci, ca un Dum -- ne -- zeu a în -- vi -- at __ din __ mor -- mânt.
}

\score {
  \new Staff \with { instrumentName = \markup \small "IV." } {
    <<
      \new Voice = "melody" { \troparIVMusic }
      \new Lyrics \lyricsto "melody" { \troparIVLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

% --- Mărire ---
marireMusic = \relative c'' {
  \global
  \tempo "Mai rar" 4 = 76
  r8 g8 a4 b
  d8->([ c]) b4 c4.
  b8 d4-> c4 b4 a4
  b4->( c) b8[( a]) g4 a2
  \bar "||"
}

marireLyrics = \lyricmode {
  Mă -- ri -- re Ta -- tă -- lui și Fi -- u -- lui și Sfân -- tu -- lui Duh.
}

\score {
  \new Staff \with { instrumentName = \markup \small "Mărire..." } {
    <<
      \new Voice = "melody" { \marireMusic }
      \new Lyrics \lyricsto "melody" { \marireLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

% --- Tropar V ---
troparVMusic = \relative c'' {
  \global
  \tempo "Andante" 4 = 84
  a4 g4 c4->( b4)
  a4 b4 c8->([ d8])
  b4 c4.
  b8 \acciaccatura { e8 } d4-> \break
  d4 c b
  c8->([ d8 c8 b8])
  a4 b4 c2 \breathe \break
  e4->( d8[ e8]) d8[( c8])
  b4 c8->[( d8)] c4 b4
  a4 \slashedAfterGrace b c8 b4(\slashedAfterGrace c) d8 c4. \breathe \break
  g8 a4 b4 c4->( b4) a4 g4 a2 \breathe \break
  a4.->( g8 a4 b4) \breathe c4.->( d8 c4 b) \breathe \textMark \markup{\italic "rall."}
  d4-> c4
  b8([ c16 d b8 a])
  a2. r4
  \bar "|."
}

troparVLyrics = \lyricmode {
  În -- chi -- nă -- mu -- ne Ta -- tă -- lui și Fi -- u -- lui și Sfân -- tu -- lui Duh,
  Sfin -- tei __ Tre -- imi __ în -- tru o fi -- in -- ță,
  cu Se -- ra -- fi -- mii zi -- când:
  Sfânt, __ Sfânt, __ Sfânt ești, Doam -- ne!
}

\score {
  \new Staff \with { instrumentName = \markup \small "V." } {
    <<
      \new Voice = "melody" { \troparVMusic }
      \new Lyrics \lyricsto "melody" { \troparVLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

% --- Altă Slavă (pe larg) după I. Zmeu ---
altaSlavaMusic = \relative c'' {
  \global
  \tempo "Andante" 4 = 84
  c4 c4 d8[( e8] d4) c4( b)
  c4. b8 d4-> c
  \tuplet 3/2 { b8([ c8 d8 }] c8[ b8]) a2 \break
  \tuplet 3/2 { c8([ b a}] b[ c] d4)
  c8.([ d16 c8 b])
  a8([ b16 c] a4) a2
  \bar "||" \break
  a4 a \tuplet 3/2 { g8([ b a }] g8[ fis8]) e4 e
  fis8([ g8] f4) g8([ a] g4) a4. \breathe \break
  a8 d4-> c4 c d e8([ f e d]) c([ b c d]) c8.([ d16 c8]) b \break
  d8->([ c b c]) a4.(b8 c4) d
  c8.([ d16 c8 b]) a([ b16 c] a4) a2 \breathe \break
  a8.([ b16 a8 g]) a4 b8([ c] b4) c2 c4 c b c
  \acciaccatura { e8 } d8([ c b c]) a4 \break
  a b c d8([ e] b4 c b) c8.([ d16 c8 b])
  a8([ b16 c] a4) a2 \breathe \break
  a8.([ b16 a8 g] a4 b) c8.([ d16 c8 b]) d4-> c
  b8([ c16 d] b8[ a]) a2. r4 \bar "||"
}

altaSlavaLyrics = \lyricmode {
  Sla -- vă Ta -- tă -- lui și Fi -- u -- lui __ și Sfân -- tu -- lui __ Duh.
  În -- chi -- nă -- mu -- ne Ta -- tă -- lui și Fi -- u -- lui A -- ces -- tu -- ia
  și Du -- hu -- lui ce -- lui __ Sfânt:
  Sfin -- tei Tre -- imi în -- tru o fi -- in -- ță
  cu Se -- ra -- fi -- mii __ zi -- când: Sfânt, __ Sfânt, __ Sfânt ești Doam -- ne.
}

\markup \column {
  \vspace #1
  \fill-line { \fontsize #3 "Altă Slavă (pe larg)" }
  \fill-line { "glasul V Ke" }
  \fill-line { \null \small "după I. Zmeu" }
}

\score {
  <<
    \new Voice = "melody" { \altaSlavaMusic }
    \new Lyrics \lyricsto "melody" { \altaSlavaLyrics }
  >>
  \layout { }
  \midi { \midiDirectives }
}

% --- Și acum ---
siAcumMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  c4 c c-> b
  \acciaccatura { e8 } d8[( c8]) b4
  c2-> c4 c4 \break
  b4 a c-> b4 a4 g4 a2->
  \bar "||"
}

siAcumLyrics = \lyricmode {
  Și a -- cum și pu -- ru -- rea și în ve -- cii ve -- ci -- lor, a -- min.
}

\score {
  \new Staff \with { instrumentName = \markup \small "Și acum..." } {
    <<
      \new Voice = "melody" { \siAcumMusic }
      \new Lyrics \lyricsto "melody" { \siAcumLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

% --- Tropar VI ---
troparVIMusic = \relative c'' {
  \global
  a4 a a \acciaccatura { b8 } a4-> g a b
  c4->( d) c4 c c4->( b) a \break
  b8[( c]) b4->( \slashedAfterGrace c) d8 c2
  c4 b d->( c) b a c->
  b4 a g a2-> \breathe \break
  g4 a b c-> b c->( d) c d e-> d c b c->( d) c b a b c2-> \breathe \break
  c4 c d-> c \acciaccatura { d8 } c4->( b)
  a4 b8[( c]) b4->( \slashedAfterGrace c) d8 c4 c b a g( a) b \break
  b4 c8->([ b8] c4) a2 \breathe
  c2 c4 c b a b c d8->([ e] d4 c b) a2 \break
  g4 g^\markup{\italic "rall."} d'->( c) b8([ c16 d b8 a]) a2. r4 \bar "|."
}

troparVILyrics = \lyricmode {
  Pre Dă -- tă -- to -- rul de vi -- a -- ță năs -- cân -- du-L, Fe -- cioa -- ră, de pă -- cat __ pre A -- dam l-ai iz -- bă -- vit.
  Și bu -- cu -- ri -- e E -- vei, în lo -- cul în -- tris -- tă -- rii, ai dă -- ru -- it;
  iar pre cei că -- zuți din vi -- a -- ță i-a în -- drep -- tat la a -- cee -- ași,
  Cel ce s-a în -- tru -- pat din ti -- ne, Dum -- ne -- zeu __ și __ om.
}

\score {
  \new Staff \with { instrumentName = \markup \small "VI." } {
    <<
      \new Voice = "melody" { \troparVIMusic }
      \new Lyrics \lyricsto "melody" { \troparVILyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

% --- Aliluia (1–2) ---
aliluiaTwoMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  a4 a c->( b) a g a b c->( d) c c c b d8->([ c8]) b4 c4. \break
  b8 d4-> c b-> a b b c-> b a2
  \bar "||"
  \mark \markup \right-align \small "De două ori"
}

aliluiaOneLyrics = \lyricmode {
  A -- li -- lu -- i -- a, A -- li -- lu -- i -- a, A -- li -- lu -- i -- a,
  mă -- ri -- re Ți -- e, Dum -- ne -- ze -- u -- le.
}

\score {
  \new Staff \with { instrumentName = \markup \small "Aliluia I. II." } {
    <<
      \new Voice = "melody" { \aliluiaTwoMusic }
      \new Lyrics \lyricsto "melody" { \aliluiaOneLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}

% --- Aliluia (a treia oară, rall.) ---
aliluiaThirdMusic = \relative c'' {
  \global
  \tempo "Moderato" 4 = 96
  a4 a c->( b) a g a b c4->( d) c c \break
  c4 c d8([ e d c]) d4( e) e4.
  c8 d4 d c4-> b \break
  a4 g4 d'4->( c4) b4^\markup{\italic "rall."}
  c2( b4 a4 g4 a4 b8[ c8] b4 a2.) r4
  \bar "|."
}

aliluiaThreeLyrics = \lyricmode {
  A -- li -- lu -- i -- a, A -- li -- lu -- i -- a, A -- li -- lu -- i -- a,
  mă -- ri -- re Ți -- e, Dum -- ne -- ze -- u -- le! __
}

\score {
  \new Staff \with { instrumentName = \markup \small "Aliluia III." } {
    <<
      \new Voice = "melody" { \aliluiaThirdMusic }
      \new Lyrics \lyricsto "melody" { \aliluiaThreeLyrics }
    >>
  }
  \layout { }
  \midi { \midiDirectives }
}
