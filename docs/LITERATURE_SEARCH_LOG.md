# Literature Search Log (2026-12-10)

## First pass
- Reiter (1987): foundational model-based diagnosis.
- Grastien, Haslum, and Thiebaux (2023): closest general framework; implicit and potentially infinite hypothesis spaces; system model assumed complete.
- Eiter and Gottlob (1995): complexity of logic-based abduction.
- Koopmann et al. (2020): complete signature-based abduction in expressive description logics.
- Metodi et al. (2014): SAT encoding for model-based diagnosis.
- Christopher and Grastien (2024): critical observations preserving minimal diagnosis.
- Lammich (2020): verified DRAT certificate checker.
- Clarke et al. (2004), Kroening et al. (2011): bounded-model-checking completeness thresholds.

## Second pass
Feng, Marsso, and Chechik (2024), Diagnosis via Proofs of Unsatisfiability for First-Order Logic with Relational Objects, DOI 10.1145/3691620.3695522 (citation verified). FOL* has a finite-domain property, but UNSAT must hold across every finite, unbounded domain. Their proof rules derive sound over-approximations, invoke background-theory reasoning, and provide a proof checker. They also project UNSAT proofs into diagnoses. This overlaps with a generic claim to provide proof-carrying UNSAT for unbounded event histories.

Public artifact: NickF0211/LEGOS-Proof-Artifact, default branch master. It contains Python FOL* checking code, proof reader, constraint solver, PySMT/Z3 requirements, and case studies. It is not a Lean development. Some source paths retain TODO/assumption branches and require audit before use in a trusted chain.

Ball, Podelski, and Rajamani (2002), Relative Completeness of Abstraction Refinement for Software Model Checking, DOI 10.1007/3-540-46002-0_12 (citation verified). Relative completeness and refinement loops are established formal verification concepts.

## Revised novelty boundary
The combination of infinite symbolic hypothesis spaces, test-based diagnosis, checked UNSAT certificates, and abstraction refinement is not new in itself. The narrower candidate question is how to specify, audit, and refine domain-to-model and event-history coverage contracts, and compose them with independently checked exclusion certificates. Novelty remains unestablished.

## Verified citation identities
- Reiter (1987), 10.1016/0004-3702(87)90062-2
- Eiter and Gottlob (1995), 10.1145/200836.200838
- Grastien et al. (2023), 10.48550/arXiv.2309.16180
- Christopher and Grastien (2024), 10.1016/j.artint.2024.104116
- Metodi et al. (2014), 10.1613/jair.4503
- Lammich (2020), 10.1007/s10817-019-09525-z
- Feng et al. (2024), 10.1145/3691620.3695522
- Ball et al. (2002), 10.1007/3-540-46002-0_12
