---- MODULE Contract ----
\* sync: 5c2bd3b6e0bd4b923e0277a31cfa5795c0418f32
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5c2bd3b
\* anchor accepted: verification/model.k:5@5c2bd3b
\* anchor post: verification/model.k:5@5c2bd3b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,10,11,12,14,15,16,18,19,20}
Observed == {6,7,8,10,11,12,14,15,16,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5c2bd3b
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
