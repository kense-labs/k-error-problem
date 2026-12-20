---- MODULE Contract ----
\* sync: 15e0a7c6a2b72a762b3b30ef253a8aed6b6a184a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@15e0a7c
\* anchor accepted: verification/model.k:5@15e0a7c
\* anchor post: verification/model.k:5@15e0a7c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,8,10,12,14}
Observed == {6,8,10,12,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@15e0a7c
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
