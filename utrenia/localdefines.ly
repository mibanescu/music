\include "defines.ly"


midiTempo =
  \midi {
    \tempo 4 = 256
    }

\paper {
  #(set-paper-size "letter")
  indent = 0\mm
  left-margin=.75\in
  right-margin=.75\in
  ragged-last = ##f
}