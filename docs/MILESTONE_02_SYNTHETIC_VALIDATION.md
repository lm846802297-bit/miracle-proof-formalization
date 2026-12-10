# Milestone 02: Synthetic Validation of the Mystery-Proof Logic

## Objective

Test the central logical issue in the project: can a proof exclude every ordinary trick when a further unanticipated trick has not been represented?

## Omitted-trick control

Concrete histories are {hA, hB, omitted}. The evidence selects omitted, and all three histories are ordinary. The symbolic trick space contains only two descriptions denoting hA and hB.

The concrete ordinary witness exists, while the represented symbolic space has no consistent candidate. Coverage fails.

\[
\text{no represented trick candidate}\not\Rightarrow
\text{no ordinary trick}.
\]

This is a direct formal analogue of the possible \(T_{n+1}\).

## Complete finite control

Replace the incomplete trick space with identity representation over all three histories. Coverage is restored, and the omitted ordinary history is found as a candidate.

## Infinite symbolic control

The Lean source includes a Nat-indexed history and hypothesis space with identity denotation. Its coverage proof constructs the corresponding symbolic description directly for an arbitrary history.

## Bounded-search control

An ordinary witness at 12 is missed by a search restricted to h<10. Global exclusion requires a proved completeness bound.

## Executed tests

Six finite Python tests passed. They validate the finite controls only. Lean compilation, the infinite theorem's kernel check, and solver-certificate validation remain pending.

## Meaning for the original problem

Coverage is the indispensable condition: every actual ordinary trick must occur in the represented space. Soundness is useful for recognizing a positive candidate as an actual trick, but the negative exclusion proof can use an over-approximation. If even that larger represented space is inconsistent with the clues, every genuine ordinary trick is excluded.

These controls do not yet prove the novel's miracle.
