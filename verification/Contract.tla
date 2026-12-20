---- MODULE Contract ----
\* sync: 9964b5e93339c685153977fee6a120a3a894ae45
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9964b5e
\* anchor accepted: verification/model.k:5@9964b5e
\* anchor post: verification/model.k:5@9964b5e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8}
Observed == {7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9964b5e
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
