---- MODULE Contract ----
\* sync: cbc9a039c036c7e1963d8c1cfb7e6559db80c050
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@cbc9a03
\* anchor accepted: verification/model.k:5@cbc9a03
\* anchor post: verification/model.k:5@cbc9a03
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {16,17}
Observed == {16,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@cbc9a03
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
