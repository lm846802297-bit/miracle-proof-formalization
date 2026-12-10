# Milestone 02: Synthetic Validation (2026-12-10)

## Objective
Test whether the method distinguishes an actually empty ordinary explanation space from a representation that simply omitted an ordinary mechanism.

## Test A: omitted mechanism
Concrete histories are {hA, hB, omitted}. Evidence selects omitted; all histories are admissible and ordinary. The symbolic hypothesis type contains only {onlyA, onlyB}, denoting hA and hB.

Results: an ordinary evidence-compatible history exists; the incomplete symbolic space has no consistent candidate; representation soundness holds; representation coverage fails.

\[
\text{no represented candidate}\not\Rightarrow\text{no ordinary explanation}.
\]

Identity representation over all three histories restores coverage and returns omitted as a candidate.

## Test B: symbolic infinite hypothesis space
The Lean example uses Nat as both history and hypothesis type, with identity denotation D(a,h):=h=a. Coverage constructs a:=h for arbitrary h. This theorem is over all Nat and does not enumerate a finite sample. Python tests only representative finite instances; they are not the proof of infinite coverage.

## Test C: bounded-search false negative
History space is Nat, evidence selects 12, and ordinary is true for every history. Search region h<10 contains no witness, while the global ordinary explanation space contains 12. Bounded UNSAT therefore does not imply global UNSAT.

## Executed checks
Six local Python tests passed: omitted witness; no candidate in incomplete space; coverage failure; identity coverage restores candidate; bounded UNSAT false negative; complete bound contains witness.

These are finite executable controls. They do not establish Lean compilation, symbolic-infinite theorem checking, or an SMT result.

## Interpretation
The negative control works: the exclusion theorem cannot be applied when coverage is missing. The correct status is unresolved until coverage is proved.

## Next step
Compile Lean modules, then add proof-producing abstraction refinement in which a concrete omitted history identifies a failed coverage clause and creates a refined symbolic space with a new coverage proof obligation.
