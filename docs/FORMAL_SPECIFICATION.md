# Formal Specification: Miracle Proof in Mystery Fiction

## 1. Case semantics

A case is based on:
- H: complete event histories permitted by the story;
- B(h): background constraints, including ordinary physical and human rules;
- E(h): compatibility with the accepted clues;
- O(h): ordinary-trick histories;
- M(h): miracle histories, specified independently.

\[
\operatorname{Ord}(P):=\exists h\in H,\ B(h)\land E(h)\land O(h).
\]
\[
\operatorname{Mir}(P):=\exists h\in H,\ B(h)\land E(h)\land M(h).
\]

## 2. Symbolic ordinary-trick representation

Let A be the type of symbolic trick descriptions and D(a,h) mean that a denotes history h.

Coverage:
\[
B(h)\land E(h)\land O(h)\Rightarrow\exists a\in A:D(a,h).
\]

Candidate consistency:
\[
\operatorname{Cand}(a):=\exists h,\ B(h)\land E(h)\land D(a,h).
\]

Coverage gives the one-way implication:
\[
\operatorname{Ord}(P)\Rightarrow\exists a\in A:\operatorname{Cand}(a).
\]

Therefore:
\[
\left(\forall a\in A,\neg\operatorname{Cand}(a)\right)
\Rightarrow\neg\operatorname{Ord}(P).
\]

This is sufficient for the project's exclusion goal. The representation may over-approximate ordinary tricks and include spurious histories. If the over-approximation is also empty under the clues, then the genuine ordinary-trick space is empty.

Optional soundness:
\[
D(a,h)\Rightarrow O(h).
\]

Soundness plus coverage gives the two-way equivalence between ordinary explanations and symbolic candidates. Soundness is needed to interpret a positive candidate as a genuine ordinary trick; it is not needed for the negative exclusion implication.

## 3. Global over-approximation and certificates

A global formula F(h) need only cover every ordinary explanation:
\[
B(h)\land E(h)\land O(h)\Rightarrow F(h).
\]

Then:
\[
\neg\exists h,F(h)\Rightarrow\neg\operatorname{Ord}(P).
\]

The reverse implication \(F(h)\Rightarrow B(h)\land E(h)\land O(h)\) is optional and is required only for exact equivalence. A checked UNSAT certificate for the over-approximation is sufficient for ordinary-trick exclusion.

## 4. Miracle inference

The story must establish:
\[
B(h)\land E(h)\Rightarrow O(h)\lor M(h),
\]
\[
O(h)\land M(h)\Rightarrow\bot,
\]
\[
\exists h,\ B(h)\land E(h).
\]

Then:
\[
\neg\operatorname{Ord}(P)\Rightarrow\operatorname{Mir}(P).
\]

This prevents an incomplete trick list from being mistaken for proof of miracle.

## 5. Bounded search

For a search region W_k:
\[
\neg\exists h:B(h)\land E(h)\land O(h)\land W_k(h)
\]
does not imply global exclusion unless:
\[
B(h)\land E(h)\land O(h)\Rightarrow W_k(h)
\]
has been proved, or a completeness threshold/cutoff theorem supplies the equivalent guarantee.

## 6. Source-to-model adequacy

Every accepted story fact used as a constraint must be traceable to its source location. Every ordinary background rule must be stated explicitly. The formal event-history language must cover every ordinary action allowed by those rules. This is the case-specific coverage argument.

## 7. Lean implementation

- MiracleProof/Core.lean: ordinary histories, symbolic coverage, optional soundness, and global over-approximation.
- MiracleProof/MysteryCase.lean: miracle classification and the main miracle-existence theorem.
- MiracleProof/Certificates.lean: checked-UNSAT certificates for exact encodings and over-approximations.
- MiracleProof/Pipeline.lean: end-to-end exclusion.
