# General Theory: Proof-Carrying Explanation-Space Completeness

## 1. Research question

Given a background model and partial evidence, can we certify that every admissible ordinary history is represented and then prove that no such history is compatible with the evidence?

The project separates a model-relative theorem from a domain-level conclusion. A solver can prove that a formal model has no witness; a domain-level conclusion additionally requires a justified bridge showing that every relevant real ordinary history maps into that formal model.

## 2. Semantic core

Let H be histories, B(h) background-model admissibility, E(h) evidence compatibility, and O(h) ordinary-mechanism membership. Define

\[
\Omega_O(B,E)=\{h\in H:B(h)\land E(h)\land O(h)\}.
\]

The core exclusion problem is \(\Omega_O(B,E)=\varnothing\). This theorem is independent of any exceptional or miraculous class.

## 3. Symbolic representation

Let A be a symbolic hypothesis type and D(a,h) mean that a represents concrete history h. Require two separate contracts:

- Soundness: \(D(a,h)\Rightarrow O(h)\).
- Evidence-relative coverage: \(B(h)\land E(h)\land O(h)\Rightarrow\exists a\in A:D(a,h)\).

Under both, an ordinary explanation exists iff at least one symbolic candidate is consistent. A need not be finite. Uniform coverage over all admissible ordinary histories is stronger and supports reuse across observations.

## 4. Global encoding and certificates

A global formula F(h) must be equivalent to \(B(h)\land E(h)\land O(h)\). A checked UNSAT certificate for F then excludes the model-relative ordinary class. The source-to-encoding equivalence and certificate-checker soundness remain explicit proof obligations.

## 5. Bounded search

A bounded no-witness result is global only when a proved completeness threshold, cutoff theorem, or invariant shows that every relevant ordinary history lies within the bound. The synthetic example at h=12 demonstrates the failure of an arbitrary cutoff h<10.

## 6. Alternative classification

An alternative class X is independently specified. To infer X after excluding O, prove \(B(h)\land E(h)\Rightarrow O(h)\lor X(h)\), plus evidence consistency. X is never defined as the complement of the current list of hypotheses.

## 7. External adequacy

A target-domain bridge maps every real evidence-compatible ordinary history to a formal admissible, evidence-compatible ordinary history. This one-way direction is sufficient for exclusion: any real counterexample would create a formal counterexample. The reverse direction is unnecessary because formal witnesses may be spurious.

## 8. Research status and novelty boundary

Model-based diagnosis already handles implicit and potentially infinite hypothesis spaces (Grastien, Haslum & Thiébaux, 2023). FOL* proof-carrying UNSAT over finite but unbounded domains and proof-based diagnosis already exist (Feng, Marsso & Chechik, 2024). Relative completeness of abstraction refinement is also established (Ball, Podelski & Rajamani, 2002).

The candidate research question is therefore narrower: how to specify, audit, and refine domain-to-model and event-history coverage contracts when ordinary mechanisms are open-ended, and compose those contracts with independently checked exclusion certificates. Novelty remains unestablished.

## 9. Validation order

1. Prove the semantic contracts and composition theorems in Lean.
2. Test finite omissions, symbolic infinite spaces, and bounded-search false negatives.
3. Add proof-producing refinement when a concrete omitted history is found.
4. Compare with CEGAR and LEGOS-Proof before choosing a backend.
5. Only then use the novel as a source-grounded benchmark.
