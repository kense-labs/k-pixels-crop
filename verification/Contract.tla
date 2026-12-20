---- MODULE Contract ----
\* sync: 956c57cc16091421c9d255c9cc895b13bf8001b2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@956c57c
\* anchor accepted: verification/model.k:5@956c57c
\* anchor post: verification/model.k:5@956c57c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,14,15}
Observed == {6,7,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@956c57c
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
