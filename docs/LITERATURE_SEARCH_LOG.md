# Technical Literature Search Log (2026-12-10)

Purpose: identify formal methods that can help prove the project's fixed target, namely miracle existence in a honkaku mystery after all ordinary tricks have been excluded. This is a technical reference log, not an originality assessment.

## Model-based diagnosis and implicit hypotheses
- Reiter (1987): foundational consistency-based diagnosis.
- Grastien, Haslum, and Thiebaux (2023), DOI 10.48550/arXiv.2309.16180: arbitrary and potentially infinite hypothesis spaces, implicit representations, consistency test solvers, and generalized conflicts.

Use: symbolic representation of ordinary tricks without listing each named mechanism.

## Proof-producing UNSAT
- Feng, Marsso, and Chechik (2024), DOI 10.1145/3691620.3695522: proof rules, sound over-approximations, proof checking for FOL* UNSAT, and proof-based diagnoses.
- Public artifact: NickF0211/LEGOS-Proof-Artifact, default branch master. It contains Python FOL* proof checking, PySMT/Z3 integration, and case studies.

Use: reference architecture for a solver/certificate layer. The artifact is a software implementation and is not itself a Lean kernel proof.

## Abstraction refinement
- Ball, Podelski, and Rajamani (2002), DOI 10.1007/3-540-46002-0_12: relative completeness of abstraction refinement.

Use: possible refinement method if a symbolic trick model yields a concrete omitted ordinary history.

## Bounded completeness
- Clarke et al. (2004), Kroening et al. (2011): completeness thresholds for bounded model checking.

Use: justify any finite temporal or event-count bound before drawing an unbounded exclusion conclusion.

## Project relevance

These methods support the formal proof of the original mystery-fiction problem. They do not change the research object.
