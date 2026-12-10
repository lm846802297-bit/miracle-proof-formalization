# General Theory: Proving a Miracle in a Honkaku Mystery

## 1. Fixed research question

Can a mystery's internal reasoning prove that a miracle exists by proving that every ordinary trick is impossible?

The target is the logic of 本格推理小说. The general theory is a tool for solving this question, not a change to a broader research object.

## 2. Histories and story constraints

Let H be the space of complete event histories compatible with the story's setting. A history records, as needed, the agents, objects, actions, locations, temporal order, state changes, causal relations, and observations.

Let:
- B(h): the history obeys the background conditions established by the story, including ordinary physical and human constraints;
- E(h): the history is compatible with all accepted clues and observations;
- O(h): the history is realizable through an ordinary trick;
- M(h): the history realizes the miracle proposition considered by the story.

Define the ordinary explanation space:

\[
\Omega_O(B,E)=\{h\in H:B(h)\land E(h)\land O(h)\}.
\]

The central proof obligation is:

\[
\boxed{\Omega_O(B,E)=\varnothing.}
\]

## 3. The unseen-trick problem

A finite list of known tricks cannot establish completeness. There may always be a further possibility \(T_{n+1}\).

The formal strategy is to represent a trick by its complete event history rather than by a name or genre label. A symbolic hypothesis \(a\) denotes one or more concrete histories through \(D(a,h)\).

Two obligations are separate:

**Soundness**
\[
D(a,h)\Rightarrow O(h).
\]

Every represented model is genuinely an ordinary trick.

**Coverage**
\[
B(h)\land E(h)\land O(h)\Rightarrow
\exists a\in A:D(a,h).
\]

Every ordinary trick compatible with the story's clues is represented, including tricks that were not anticipated by the investigators.

Under these contracts:

\[
\exists h:B(h)\land E(h)\land O(h)
\iff
\exists a\in A:\operatorname{Candidate}(a).
\]

Consequently, refuting every symbolic candidate excludes the entire ordinary-trick space. The hypothesis type A may be infinite; named-trick enumeration is unnecessary.

The central mathematical work is to construct A and D from a sufficiently expressive event-history language and prove coverage. Merely declaring coverage as an assumption does not solve the problem.

## 4. From ordinary-trick exclusion to miracle

The miracle predicate M is specified independently of O. The inference requires the story-level classification:

\[
B(h)\land E(h)\Rightarrow O(h)\lor M(h),
\]

together with disjointness of O and M and evidence consistency:

\[
\exists h:B(h)\land E(h).
\]

Then:

\[
\boxed{
\Omega_O(B,E)=\varnothing
\quad\Longrightarrow\quad
\exists h:B(h)\land E(h)\land M(h).
}
\]

This is a theorem about the story's stated classification and evidence. It does not define miracle as merely the complement of the tricks listed so far.

## 5. Encoding clues and ordinary actions

The representation should be built from structural ingredients, not a catalogue of trick names:

- finite or explicitly bounded story agents and objects;
- object identity, possession, transfer, concealment, and state changes;
- actions and their preconditions/effects;
- locations, reachability, visibility, and access;
- event times, precedence, simultaneity, and duration;
- ordinary physical constraints;
- observations, testimony, and clue reliability as specified by the text.

The story's clues become constraints on the same history. A proposed trick is a satisfying history of this system. An impossible ordinary trick is an inconsistent constraint system.

The exact event vocabulary and any finite bounds must be justified from the story and the adopted ordinary background rules. A bounded search result requires a completeness theorem for its bound.

## 6. Proof architecture

1. Textual facts and declared ordinary laws define the case constraints.
2. A complete symbolic event-history representation covers every ordinary trick.
3. Lean proves the representation contracts.
4. SAT/SMT or direct Lean reasoning refutes all histories satisfying the ordinary constraints.
5. A checked certificate validates the solver's UNSAT result.
6. The story-level classification theorem and evidence consistency yield the miracle theorem.

## 7. Scope

This framework is designed for the original mystery-fiction problem. Related work in diagnosis, abduction, model checking, and proof certificates may supply mathematical tools, but extending the project to those application domains is outside the present objective.
