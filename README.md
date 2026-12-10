# Miracle Proof Formalization

This repository studies a general problem in formal reasoning: when does failure to find an explanation justify excluding an entire class of explanations? The detective novel that motivated the project is retained as a later benchmark, not as the theoretical boundary.

## Research question

Given histories H, a background model B, evidence E, and an ordinary-mechanism predicate O, define

\[
\Omega_O = \{h\in H : B(h)\land E(h)\land O(h)\}.
\]

The model-relative exclusion problem is to prove Omega_O is empty. A domain-level result additionally requires a bridge showing that every relevant real ordinary history maps to an admissible, evidence-compatible ordinary formal history.

## Main mathematical distinction

A symbolic hypothesis space A with denotation D(a,h) needs two independent contracts:

- Soundness: every represented history is ordinary.
- Coverage: every evidence-compatible ordinary history is represented.

Only with both contracts does refuting every symbolic candidate imply that no ordinary explanation exists. A finite negative control deliberately omits one ordinary history and shows that a candidate search can return no candidates while a concrete ordinary witness still exists.

## Research sequence

1. General semantics and proof contracts.
2. Synthetic validation of missing coverage and bounded-search errors.
3. Lean kernel compilation and solver/certificate backend integration.
4. Proof-producing abstraction refinement.
5. Novel case as a source-grounded benchmark only after the general theory is stable.

## Main files

- MiracleProof/Core.lean — ordinary-explanation semantics, independent soundness/coverage contracts, global encoding, bounded-search coverage, alternative classification.
- MiracleProof/Certificates.lean — backend-neutral checked-UNSAT interface.
- MiracleProof/ExternalAdequacy.lean — target-domain to formal-model bridge.
- MiracleProof/Pipeline.lean — end-to-end symbolic and certificate-based exclusion theorems.
- MiracleProof/SyntheticExamples.lean — omitted-mechanism, infinite-symbolic-space, and bounded-search examples.
- tests/test_synthetic_models.py — executable finite controls.
- docs/FORMAL_SPECIFICATION.md — mathematical contracts.
- docs/MILESTONE_02_SYNTHETIC_VALIDATION.md — results of six synthetic checks.
- docs/RELATED_WORK_SECOND_PASS.md — literature findings and revised novelty boundary.
- Cases/NovelPilot.lean — preserved preliminary novel-specific pilot, excluded from the default general-theory import.

## Validation status

The local Python suite passes 6/6 tests. Lean, Lake, Z3, and cvc5 are not installed in the current ChatGPT Linux environment, and outbound network access is unavailable. Therefore no Lean compilation or SMT solver result is claimed. Lean files are source drafts awaiting execution in the declared Lean 4.30.0 / Mathlib v4.30.0 environment.

## Build

    lake exe cache get
    lake build

A bounded no-witness result is not global exclusion without a completeness threshold. A solver certificate verifies only the encoded model. A domain-level exclusion also needs a reviewed model-to-domain bridge. An alternative conclusion requires an independently stated classification theorem and evidence consistency; it is not defined as the complement of the hypotheses considered so far.
