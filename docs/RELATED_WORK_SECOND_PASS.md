# Related Work: Second Pass (2026-12-10)

## 1. Grastien, Haslum, and Thiebaux (2023)

A More General Theory of Diagnosis from First Principles, arXiv:2309.16180.

This is the closest theoretical predecessor. It defines diagnosis independently of the hypothesis-space representation. A behaviour is mapped to a hypothesis; candidates are hypotheses supported by at least one behaviour compatible with the observation. The hypothesis space need not be a finite powerset: the paper explicitly permits hypothesis sets represented implicitly by finite properties, including infinite sets. Its test solver checks whether a set of hypotheses intersects the diagnosis and can return conflicts that exclude larger regions of the search space.

The paper explicitly assumes that its system model is complete: every behaviour possible in the system is allowed by the model. Therefore our symbolic-hypothesis-space theorem and infinite-space handling are not novel by themselves.

## 2. Feng, Marsso, and Chechik (2024)

Diagnosis via Proofs of Unsatisfiability for First-Order Logic with Relational Objects, ASE 2024, DOI 10.1145/3691620.3695522.

This work is highly relevant to the solver/certificate layer. FOL* has a finite-domain property: every satisfying solution is contained in some finite domain. Its UNSAT problem nevertheless ranges over every finite but unbounded domain. The authors define a derivation-proof format, use sound over-approximations and background-theory reasoning, and provide a proof checker that verifies derivations and trims irrelevant proof steps. An UNSAT over-approximation implies UNSAT of the original formula. The work also projects proofs into diagnoses explaining which input constraints cause inconsistency.

Thus proof-carrying UNSAT over an unbounded family of finite domains, and proof-based diagnosis, already have a concrete implementation. This is a backend/reference design, not a new contribution of this project.

Public artifact: NickF0211/LEGOS-Proof-Artifact, default branch master. It contains Python FOL* checking code, proof reader, constraint solver, PySMT/Z3 requirements, and case studies. It is not a Lean development. The source includes TODO/assumption branches in some proof-reader paths, so it must be audited before being placed in a trusted chain. We will compare against its proof architecture rather than treat the Python artifact as a verified kernel.

## 3. Counterexample-guided abstraction refinement

CEGAR already provides an iterative way to refine an abstraction when an abstract counterexample is spurious. This is closely related to our negative control: an omitted mechanism or an abstract witness that cannot be concretized should trigger refinement. A generic claim that the framework discovers omitted explanations would overlap with established abstraction-refinement methods. The relevant question is whether we can specify and prove a domain-specific coverage contract for event histories, and make its failure observable in the result status.

Ball, Podelski, and Rajamani (2002), Relative Completeness of Abstraction Refinement for Software Model Checking, DOI 10.1007/3-540-46002-0_12, is an early formal treatment of relative completeness for abstraction refinement.

## 4. Revised novelty boundary

Established components to reuse:
- implicit and potentially infinite hypothesis spaces in model-based diagnosis;
- complete abductive methods relative to an explicitly restricted abducible vocabulary;
- SAT/SMT encoding and proof-carrying UNSAT;
- bounded-model-checking completeness thresholds;
- abstraction refinement driven by spurious counterexamples.

The remaining candidate problem is narrower:

For open-ended event-history reconstruction, how can domain-to-model adequacy and ordinary-mechanism coverage be specified as independent, reviewable contracts, refined when counterexamples reveal omissions, and composed with an independently checked exclusion certificate?

Novelty remains unestablished. Further search is needed on proof-producing CEGAR, verified model adequacy, model-completeness certification, and event-history reconstruction with open-world causal mechanisms.

## Sources
- https://doi.org/10.48550/arXiv.2309.16180
- https://doi.org/10.1145/3691620.3695522
- https://doi.org/10.1007/3-540-46002-0_12
- https://github.com/NickF0211/LEGOS-Proof-Artifact
