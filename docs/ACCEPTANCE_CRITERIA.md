# Acceptance Criteria

## Theory
- [x] Separate ordinary explanation exclusion from alternative classification.
- [x] State representation soundness and evidence-relative coverage independently.
- [x] State uniform coverage and its implication to evidence-relative coverage in Lean source.
- [x] State bounded-search completeness obligation.
- [x] Compose symbolic and global-query exclusion with external adequacy in Lean source.
- [ ] Complete literature pass on proof-producing abstraction refinement and model adequacy.

## Synthetic validation
- [x] Finite omitted-mechanism negative control implemented and Python-tested.
- [x] Identity representation restores coverage in finite example.
- [x] Symbolic infinite hypothesis-space example written in Lean source.
- [x] Bounded-search false-negative example implemented and Python-tested.
- [ ] Compile and execute all Lean synthetic theorems.

## Formalization
- [ ] lake build succeeds with Lean 4.30.0 / Mathlib v4.30.0.
- [x] Static scan finds no sorry/admit/axiom in core modules.
- [ ] End-to-end Pipeline theorems accepted by Lean kernel.
- [ ] Checked UNSAT certificate backend selected and independently tested.

## Computation
- [x] Six local Python tests pass.
- [ ] Save exact solver input and native output after a solver is available.
- [ ] Save solver version, parameters, hardware, runtime, and certificate.
- [ ] Independently check UNSAT certificate.

## Model adequacy
- [x] Domain-to-formal bridge is a separate structure.
- [x] Evidence and ordinary-mechanism preservation directions are explicit.
- [ ] Add proof-producing refinement when a concrete ordinary history is omitted.
- [ ] Review domain vocabulary before any real-world exclusion claim.

## Repository
- [ ] Update existing Draft PR with this milestone.
- [ ] Keep novel pilot separate from general theory.
- [ ] Merge only after Lean compilation and review pass.
