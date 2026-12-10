# Acceptance Criteria: Miracle-Proof Project

## Mathematical target
- [ ] Define the mystery's story-consistent history space.
- [ ] Define ordinary tricks by event histories and ordinary rules, not by a finite list of named tricks.
- [ ] Prove representation soundness.
- [ ] Prove representation coverage, including unanticipated trick descriptions.
- [ ] Prove the ordinary-trick constraint system has no model.
- [ ] State and prove the story-level ordinary/miracle classification.
- [ ] Establish evidence consistency and derive existence of a miracle history.

## Synthetic controls
- [x] Omitted-trick example: no symbolic candidate can coexist with a real ordinary witness when coverage fails.
- [x] Identity representation restores coverage in the finite example.
- [x] Infinite symbolic hypothesis-space example written in Lean source.
- [x] Bounded-search false-negative example.
- [x] Six finite Python tests passed.

## Formal validation
- [ ] Lean 4.30.0 / Mathlib v4.30.0 lake build succeeds.
- [ ] No sorry, admit, or unproved axiom in core proof modules.
- [ ] Main theorem in MiracleProof/MysteryCase.lean is accepted by the Lean kernel.
- [ ] Any SAT/SMT UNSAT certificate is independently checked.
- [ ] Provenance records exact source hashes, versions, parameters, and outputs.

## Novel test case
- [ ] Each clue and premise is traceable to the novel's page.
- [ ] The formal event-history model covers every ordinary action allowed by the story's rules.
- [ ] The ordinary-trick UNSAT result is reproduced.
- [ ] The miracle inference follows from an independently specified exhaustive classification.
