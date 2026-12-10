# Formalizing Miracle Proofs in Honkaku Mystery

**Project status:** source-based case study completed; Lean specification drafted; compilation and certificate verification pending.

## 1. Research question

Can a detective prove that an apparently miraculous event has no ordinary explanation without enumerating every concrete trick?

The test case is the central case in Inoue Magi, *Sono Kanosei wa Sudeni Kangaeta* (Chinese edition: *That Possibility Has Already Been Considered*). The claimed miracle is that a decapitated boy carried a girl from a mass-suicide scene to a shrine.

## 2. Source-grounded conclusion

The novel does **not** end by establishing a supernatural event. In Chapter 6, the detective constructs an ordinary explanation that he had not previously considered: the boy was mortally wounded but alive while carrying the girl; he later returned to the prayer hall, where the priest helped him stage the final decapitation and reverse-locking trick. The boy's purpose was to leave the girl with a reason to live. The detective calls the human act a small miracle in a moral sense.

The final explanation is presented as a possibility that the detective cannot refute, not as a uniquely verified reconstruction. The afterword explicitly discusses the incompleteness of explanations in mystery fiction.

## 3. Source map and evidence classes

The village plan and its legend are on PDF pages 4-5. The legend identifies fourteen locations, including:

- the eastern entrance (1), river (2), fields (3), believers' dormitory (4), priest's residence and food storehouse (5), main hall and prayer room (6);
- waterfall (7), memorial tower (8), guillotine (9), livestock shed (10), waterwheel and mill (11), deep old well / garbage pit (12), shrine (13), and stairs to the shrine (14).

Relevant scene evidence includes blood traces from the boy on the guillotine and blade, the locked main-hall door, a cart and rope near the waterwheel, food and an unopened skim-milk-powder bag at the piglet hiding place, and the approximately 60-metre-deep pit.

The model must keep these categories separate:

1. **Remembered facts:** the girl's recollections and diary.
2. **Scene observations:** bodies, blood, locks, objects, damage, and the site plan.
3. **Inferences:** reconstructed event order and causal links.
4. **Hypotheses:** proposed complete histories, not established facts.

In particular, the girl's memory of a headless boy carrying her is not identical to an independently observed fact that a decapitated body moved autonomously.

## 4. Four competing explanations in the novel

### H1. Roast-pig treadmill

A proposed mechanism uses livestock and fire to drive the waterwheel. The detective's resource argument is:

- the seven-segment-style tag marked 12 is potentially confused with 21 if a pig numbered 21 exists; the boy's immediate recognition supports an upper bound of 20 numbered pigs;
- pig 11 had died and pig 12 was next to be slaughtered, leaving at most nine numbered pigs (12 through 20);
- the last supper provided 33 pig trotters, one per participant; because each pig supplies at most four trotters, at least nine pigs were consumed;
- under the detective's premise that the supper's 33 portions came from the remaining herd (rather than stored meat from pigs slaughtered earlier), all at-most-nine remaining pigs were consumed, leaving no pig for the proposed treadmill.

The source treats this premise as part of the rebuttal. The formal lemma keeps it explicit as `hConsumedFromRemaining`; a later source audit must decide whether the novel independently establishes the absence of stored meat. This is a finite resource-conservation argument, not an enumeration of mechanisms.

### H2. Waterwheel trebuchet

A proposed mechanism modifies the waterwheel into a launcher. The novel's rebuttal uses the girl's plaster cast, the shrine's mirror/light geometry, and the altar's state. The exact time at which the altar was damaged must be represented separately from its condition at discovery; the site legend on page 5 reports that the altar was collapsed/damaged when found.

### H3. Deity-body substitution and gravity-powered refrigeration

A proposed mechanism has the priest substitute a mummified deity-body for himself, kill the boy before the purification ritual, preserve the boy's body in a refrigerator powered by gravity energy, and later impersonate the boy. The detective attacks this account through the food and unopened milk powder at the piglet hiding place, which was known only to the boy and girl.

The crucial premise is conditional: under H3, the priest intends to kill the boy and therefore would not supply him with food before the ritual. The cardinal's later chronology attack treats this premise as if it were an unconditional fact.

### H4. Priest assists the dying boy

The final unrefuted ordinary possibility changes the causal relationship between the priest and the boy. The priest helps the boy escape rather than planning to kill him before the ritual. This allows the boy to move the food before the ritual, removes the apparent timing contradiction, and permits the final staged decapitation after the boy has carried the girl to the shrine.

H4 is the decisive counterexample to the claim that H1-H3 exhaust all ordinary explanations.

## 5. The chronology attack and its formal lesson

Let:

- `F` = food is placed at the piglet hiding place;
- `S` = the last supper;
- `R` = the purification ritual.

The cardinal combines three statements as though they described one actual timeline:

\[
F < S, \qquad S < R, \qquad R < F.
\]

A single strict timeline cannot contain this cycle. The arithmetic contradiction is elementary. The deeper issue is the **scope** of each premise: the third relation is derived under H3, where the priest intends to kill the boy. H4 changes that assumption: the priest helps the boy, so the boy can place the food before the ritual. The three relations must therefore be indexed by their hypothesis contexts; they cannot be merged into one chronology without proving that their contexts are identical.

This motivates a context-indexed formalization. A refutation of H_i has the form:

\[
E \land H_i \vdash \bot,
\]

where `E` is the common evidence and `H_i` is the hypothesis being tested. A refutation must retain its assumptions. Facts derived only under H_i cannot be promoted to unconditional facts about every possible history.

## 6. The formal proof architecture

The Lean development should separate four claims:

1. **Encoding soundness:** every satisfying solver assignment decodes to a legal ordinary history.
2. **Encoding completeness:** every legal ordinary history satisfying the evidence has an encoding accepted by the constraint model.
3. **Ordinary UNSAT:** a checked SAT/SMT certificate proves that no encoded ordinary history satisfies the evidence.
4. **Miracle classification:** an independently defined, complete classification theorem places every valid evidence-compatible history into either the ordinary or miracle class.

Only when all four are established can the final implication be derived. `Miracle` must not be defined as merely `not Ordinary`; that would make the conclusion true by definition.

The generic theorem in `MiracleProof.lean` makes the dependency visible: the miracle conclusion requires a `coverage` theorem and a proof that no ordinary explanation exists. The novel's H4 demonstrates that the current list H1-H3 does not satisfy coverage.

## 7. Current Lean prototype

`MiracleProof.lean` contains:

- a resource-exhaustion lemma for H1;
- a strict-order cycle lemma for the cardinal's chronology argument;
- a context-indexed refutation interface;
- hypothesis-indexed timelines showing how the three disputed order statements can each hold in separate candidate worlds;
- an H4 chronology witness (`food placement < last supper < purification < carry < beheading < waking`);
- a generic miracle theorem with an explicit coverage premise.

The H4 timeline witness checks temporal compatibility only. It does not yet encode the complete physical event trace or prove that H4 actually occurred.

The code is a **draft**. It has not been compiled in this container because Lean and Lake are not installed and outbound DNS resolution is unavailable. The selected upstream LeanCSP toolchain is Lean 4.30.0 with Mathlib 4.30.0; this is the intended local build target.

## 8. Acceptance criteria for the next stage

- Compile the Lean project with zero `sorry` and zero new axioms.
- Verify the H1 arithmetic lemma.
- Verify the chronology-cycle lemma.
- Verify that hypothesis-indexed premises cannot be combined as a single timeline without an explicit bridge theorem.
- Construct H4 as a satisfying ordinary-history witness in the current model.
- State precisely which closure assumptions are needed before attempting a global ordinary-UNSAT proof.

Do not claim that the supernatural miracle has been proved unless the coverage theorem and independent miracle criterion are both established.

## 9. Provenance

- Source: uploaded 307-page PDF of Inoue Magi's novel, Chinese translation by Dong Huizi.
- Source size: 22,296,421 bytes.
- SHA-256: `b90ed91df90a5aac770cdba60d453d9976af3c0a071ad4d684e8c5bb2576ecbe`
- Analysis environment: Linux 6.18.64, x86_64, AMD EPYC 9V74, 5 visible vCPUs.
- Lean/Lake: not installed at analysis time; no Lean build or proof-certificate verification is claimed.
