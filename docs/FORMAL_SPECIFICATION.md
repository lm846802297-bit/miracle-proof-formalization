# Formal Specification (v0.2 draft)

## 1. Ordinary-explanation semantics

An ordinary-explanation problem is P=(H,B,E,O), where H is the type of complete histories, B(h) is admissibility under the background model, E(h) is compatibility with the current evidence, and O(h) means that the history uses an ordinary mechanism.

\[
\operatorname{Ord}(P) := \exists h\in H,\ B(h)\land E(h)\land O(h).
\]

The core model-relative exclusion theorem is not Ord(P). It is independent of any alternative class.

## 2. Symbolic explanation spaces

A symbolic explanation space is a type A with a denotation relation D:A x H -> Prop. Two independent contracts are required.

Soundness:
\[
D(a,h)\Rightarrow O(h).
\]

Evidence-relative coverage:
\[
B(h)\land E(h)\land O(h)\Rightarrow\exists a\in A:D(a,h).
\]

A candidate a is consistent when
\[
\exists h,\ B(h)\land E(h)\land D(a,h).
\]

Under both contracts:
\[
\operatorname{Ord}(P)\iff\exists a\in A:\operatorname{Candidate}(a).
\]

Thus refuting every symbolic candidate excludes the concrete ordinary class. No finiteness assumption is imposed on A.

Uniform coverage is stronger:
\[
B(h)\land O(h)\Rightarrow\exists a\in A:D(a,h).
\]
It implies evidence-relative coverage for every observation predicate. Evidence-relative coverage suffices for one case; uniform coverage is preferable for a reusable explanation language.

## 3. Global encoding

A global encoding F(h) must satisfy both directions:
\[
F(h)\Rightarrow B(h)\land E(h)\land O(h),
\]
\[
B(h)\land E(h)\land O(h)\Rightarrow F(h).
\]
Only then is not exists h, F(h) equivalent to not Ord(P).

## 4. Bounded search

For a bounded region W_k(h), bounded UNSAT establishes only
\[
\neg\exists h:B(h)\land E(h)\land O(h)\land W_k(h).
\]
To infer unbounded exclusion, prove
\[
B(h)\land E(h)\land O(h)\Rightarrow W_k(h)
\]
for every relevant history, or supply a cutoff theorem or inductive invariant.

## 5. Alternative classification

An alternative class X(h) is introduced separately. The classification contract is
\[
B(h)\land E(h)\Rightarrow O(h)\lor X(h).
\]
Disjointness and evidence consistency are separately recorded. X is not defined as the complement of the current candidate list.

## 6. External model adequacy

Let R be target-domain histories and encode:R->H. To transfer formal exclusion back to the target domain, every relevant real ordinary history must map to a formal admissible, evidence-compatible ordinary history:
\[
RealEvidence(r)\land RealOrdinary(r)\Rightarrow
B(encode(r))\land E(encode(r))\land O(encode(r)).
\]
This one-way over-approximation contract is sufficient for exclusion: a real ordinary counterexample would induce a formal one. The reverse direction is unnecessary because formal witnesses may be spurious.

## 7. End-to-end theorem chain

The symbolic route composes external adequacy, representation soundness, representation coverage, and refutation of every symbolic candidate. The global route composes external adequacy, global encoding soundness/completeness, and an independently checked UNSAT certificate. MiracleProof/Pipeline.lean contains these composition theorems.

## 8. Trust and provenance

Record the history semantics, domain-to-model bridge, representation or encoding contract, certificate parser/checker, Lean kernel and imported libraries, source commit and hashes, exact inputs, solver versions and parameters, native output, and independent certificate result. No result is kernel-checked until lake build succeeds in the recorded environment.
