---- MODULE Contract ----
\* sync: ee74fdbb144c539fa9eea432ab55dc6c52a5f91d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@ee74fdb
\* anchor accepted: verification/model.k:6@ee74fdb
\* anchor post: verification/model.k:6@ee74fdb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@ee74fdb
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
