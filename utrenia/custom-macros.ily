% custom-macros.ily
\version "2.26.0"

#(define (add-phrasing-slur note dir span-dir)
   (let ((ev (make-music 'PhrasingSlurEvent 'span-direction span-dir)))
     (when dir (set! (ly:music-property ev 'direction) dir))
     (set! (ly:music-property note 'articulations)
           (cons ev (ly:music-property note 'articulations)))
     note))

slashedAfterGrace =
#(define-music-function (mainNote graceNote) (ly:music? ly:music?)
   (let ((m (add-phrasing-slur (ly:music-deep-copy mainNote) DOWN START))
         (g (add-phrasing-slur (ly:music-deep-copy graceNote) #f STOP)))
     #{
       \afterGrace #m {
         \once \set fontSize = #-4
         \once \override Stem.length = #3.5
         \once \override Flag.stroke-style = #"grace"
         #g
       }
     #}))