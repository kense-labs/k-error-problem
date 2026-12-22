---- MODULE Contract ----
\* sync: 68212c3f6046eb769ba2ffd8eff58b61916e0d46
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@68212c3
\* anchor accepted: verification/model.k:5@68212c3
\* anchor post: verification/model.k:5@68212c3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,8,10,12,14,17}
Observed == {6,8,10,12,14,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@68212c3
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
