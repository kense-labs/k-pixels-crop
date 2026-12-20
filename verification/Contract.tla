---- MODULE Contract ----
\* sync: 4f653fc2aed8fb56baefee5d78b7f61d225190b7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4f653fc
\* anchor accepted: verification/model.k:5@4f653fc
\* anchor post: verification/model.k:5@4f653fc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,14,15}
Observed == {6,7,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4f653fc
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
