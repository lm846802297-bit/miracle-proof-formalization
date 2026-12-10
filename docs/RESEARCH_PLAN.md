# Research Plan (updated 2026-12-10)

## General question

Can we construct a proof-carrying method for event-history reconstruction that separates domain-model adequacy, symbolic hypothesis coverage, encoding fidelity, and checked UNSAT, and composes them into an auditable exclusion result?

## Current semantic chain

1. Real ordinary histories map into formal admissible/evidence-compatible ordinary histories.
2. Every represented symbolic history is ordinary (soundness).
3. Every ordinary history relevant to the evidence is represented (coverage).
4. Every symbolic candidate is refuted, or a global encoding is proven UNSAT.
5. An independent checker validates the certificate.

The symbolic route and global-query route are separate but composable. Alternative-class conclusions additionally require classification coverage and evidence consistency.

## Completed in this milestone

- Separated ordinary explanation semantics from alternative classification.
- Separated representation soundness and representation coverage as independent propositions.
- Added stronger uniform coverage and a theorem that it implies evidence-relative coverage.
- Added end-to-end composition theorems for symbolic refutation and checked UNSAT certificates.
- Added finite negative control: one ordinary history is deliberately omitted from the symbolic hypothesis space.
- Added a symbolic Nat hypothesis space with identity denotation.
- Added bounded-search counterexample where a small search region misses a genuine ordinary witness.
- Ran six local Python checks; all passed.
- Completed second literature pass identifying Grastien et al. (2023), Feng et al. (2024), and the LEGOS-Proof artifact as close existing work.

## Revised research gap

General hypothesis-space diagnosis, infinite implicit hypothesis sets, checked UNSAT proofs for unbounded finite-domain FOL*, and abstraction refinement already exist. The candidate problem is narrower: explicit, reviewable domain-to-model and event-history coverage contracts, plus proof-producing refinement when a concrete ordinary history is discovered to be omitted. Novelty remains unestablished.

## Next steps

1. Obtain Lean 4.30.0 / Mathlib v4.30.0 in an available local Linux environment and compile the new modules.
2. Fix elaboration errors and run the Lean synthetic examples.
3. Design a proof-producing refinement interface: a concrete counterexample history must identify which coverage clause failed and produce a refined symbolic space with a new coverage proof obligation.
4. Compare the interface against CEGAR and the LEGOS-Proof FOL* proof architecture before selecting a solver backend.
5. Only after general definitions and the refinement loop are stable, encode the novel as a benchmark.

## Acceptance checks

- lake build succeeds with exact toolchain versions.
- No sorry, admit, or unproved axiom in core modules.
- Lean proves the omitted-mechanism counterexample, identity coverage, and bounded-search counterexample.
- The end-to-end pipeline theorem compiles.
- Python finite controls remain 6/6 passing.
- Provenance records exact source hashes, environment, and test outputs.
