# Research Plan: Formal Proof of Miracle in Mystery Fiction

## Fixed objective

Prove, within a honkaku mystery's stated world and clues, that every ordinary trick is impossible and that the story's classification therefore entails a miracle.

The general theory is restricted to this exact objective. No expansion to general fault diagnosis or scientific anomaly detection is planned. Originality or publication novelty is not an acceptance criterion.

## Research steps

1. **Define the formal case.** Histories, characters, objects, locations, times, actions, ordinary physical laws, clues, ordinary tricks, and the miracle proposition.
2. **Solve the T_(n+1) problem.** Represent ordinary tricks as complete event histories, not named trick types. Define a symbolic language that covers every ordinary history allowed by the story's ordinary rules.
3. **Prove coverage.** Every ordinary history compatible with the story's clues must be represented. This is the mandatory contract for exclusion.
4. **Use over-approximation where helpful.** The symbolic space may contain extra histories that are not actual ordinary tricks. If the larger space is UNSAT, ordinary tricks are excluded. Prove soundness additionally when a positive candidate must be interpreted as a genuine trick.
5. **Exclude ordinary tricks.** Encode all accepted clues and background constraints and prove that no represented history satisfies them simultaneously.
6. **Derive miracle.** Prove the story's ordinary/miracle classification is exhaustive, the classes are disjoint, and the clues are consistent. Apply the main theorem in MiracleProof/MysteryCase.lean.
7. **Check mechanically.** Compile Lean, run the solver if used, independently check the UNSAT certificate, and preserve exact source and provenance.
8. **Test the novel.** Use the archived text and page images; every clue and premise must have a page-level source reference.

## Current progress

- The symbolic soundness/coverage distinction is formalized in Lean source.
- A finite omitted-trick negative control demonstrates why a candidate list is insufficient.
- An infinite Nat-indexed symbolic example is present as a mathematical control.
- A bounded-search counterexample shows why an arbitrary cutoff cannot prove global exclusion.
- Six finite Python controls passed.
- Lean compilation and the novel-specific end-to-end miracle proof remain pending.

## Immediate next task

Compile the general theorem modules, then formalize the ordinary-trick representation as an over-approximation of complete event histories and prove its coverage contract. The novel is the designated test case once that general proof is stable.
