---- MODULE Contract ----
\* sync: 78a0f0eca596a6adf2fe192bc9bb5cdc5eba4869
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@78a0f0e
\* anchor accepted: verification/model.k:5@78a0f0e
\* anchor post: verification/model.k:5@78a0f0e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5}
Observed == {5}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@78a0f0e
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
