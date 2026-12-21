---- MODULE Contract ----
\* sync: 526bf227cd19fd84567ce4059b7f4b20a6273e62
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@526bf22
\* anchor accepted: verification/model.k:5@526bf22
\* anchor post: verification/model.k:5@526bf22
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {13}
Observed == {13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@526bf22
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
