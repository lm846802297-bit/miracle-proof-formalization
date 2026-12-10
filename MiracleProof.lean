import Mathlib

namespace MiracleProof

/-- H1 resource argument: at most nine numbered pigs remain after pig 11
    has died and pig 12 is next; 33 trotters require at least nine pigs. -/
theorem pig_resource_exhaustion
    (totalPigs supperPigs : Nat)
    (hTotal : totalPigs <= 20)
    (hTwelve : 12 <= totalPigs)
    (hTrotters : 33 <= 4 * supperPigs)
    (hConsumedFromRemaining : supperPigs <= totalPigs - 11) :
    totalPigs - 11 - supperPigs = 0 := by
  omega

/-- Three strict inequalities on one and the same timeline cannot form a cycle. -/
theorem no_three_event_cycle
    (foodPlacement lastSupper purification : Nat)
    (hFood : foodPlacement < lastSupper)
    (hSupper : lastSupper < purification)
    (hRitual : purification < foodPlacement) :
    False := by
  omega

/-- A refutation retains the hypothesis under which its premises were derived. -/
structure Refutation (Evidence Hypothesis : Prop) where
  contradiction : Evidence -> Hypothesis -> False

/-- Three independently scoped refutations exclude the disjunction of those
    three hypotheses. This does not establish that the list is exhaustive. -/
theorem refute_three_candidates
    {Evidence H1 H2 H3 : Prop}
    (r1 : Refutation Evidence H1)
    (r2 : Refutation Evidence H2)
    (r3 : Refutation Evidence H3) :
    Evidence -> ¬ (H1 ∨ H2 ∨ H3) := by
  intro e h
  rcases h with h1 | h2 | h3
  · exact r1.contradiction e h1
  · exact r2.contradiction e h2
  · exact r3.contradiction e h3

/-- Excluding a finite candidate list excludes all ordinary explanations only
    after a separate coverage theorem has shown that every ordinary explanation
    belongs to that list. -/
theorem refute_ordinary_if_covered
    {Evidence Ordinary H1 H2 H3 : Prop}
    (covers : Ordinary -> H1 ∨ H2 ∨ H3)
    (r1 : Refutation Evidence H1)
    (r2 : Refutation Evidence H2)
    (r3 : Refutation Evidence H3) :
    Evidence -> Ordinary -> False := by
  intro e ho
  exact (refute_three_candidates r1 r2 r3) e (covers ho)

/-- Hypotheses index their own timelines. A cycle theorem requires all three
    inequalities to refer to the same timeline object. -/
inductive Hypothesis
  | pigTreadmill
  | waterwheelTrebuchet
  | identitySwap
  | priestAidsBoy
  deriving DecidableEq

inductive Event
  | foodPlacement
  | lastSupper
  | purification
  | carryGirl
  | boyBeheading
  | girlWakes
  deriving DecidableEq

structure Timeline (h : Hypothesis) where
  time : Event -> Nat

def Before {h : Hypothesis} (t : Timeline h) (a b : Event) : Prop :=
  t.time a < t.time b

theorem no_cycle_in_one_hypothesis_timeline
    {h : Hypothesis}
    (t : Timeline h)
    (h1 : Before t .foodPlacement .lastSupper)
    (h2 : Before t .lastSupper .purification)
    (h3 : Before t .purification .foodPlacement) :
    False := by
  exact no_three_event_cycle
    (t.time .foodPlacement)
    (t.time .lastSupper)
    (t.time .purification)
    h1 h2 h3

/-- The three order statements used in the cardinal's attack can each hold
    in their own hypothesis-indexed timeline. They form no single-world cycle. -/
def h1Timeline : Timeline .pigTreadmill where
  time := fun e =>
    match e with
    | .foodPlacement => 0
    | .lastSupper => 1
    | .purification => 2
    | .carryGirl => 3
    | .boyBeheading => 4
    | .girlWakes => 5

def h2Timeline : Timeline .waterwheelTrebuchet where
  time := fun e =>
    match e with
    | .foodPlacement => 0
    | .lastSupper => 1
    | .purification => 2
    | .carryGirl => 3
    | .boyBeheading => 4
    | .girlWakes => 5

def h3Timeline : Timeline .identitySwap where
  time := fun e =>
    match e with
    | .foodPlacement => 2
    | .lastSupper => 0
    | .purification => 1
    | .carryGirl => 3
    | .boyBeheading => 4
    | .girlWakes => 5

theorem cross_hypothesis_orders_can_coexist :
    Before h2Timeline .foodPlacement .lastSupper ∧
    Before h1Timeline .lastSupper .purification ∧
    Before h3Timeline .purification .foodPlacement := by
  decide

/-- H4's proposed order is chronologically coherent: food is placed before
    the supper and ritual; the boy carries the girl before he is beheaded;
    the girl wakes after the body has been staged. This is only a chronology
    witness, not a proof that H4 is the actual history. -/
def h4Timeline : Timeline .priestAidsBoy where
  time := fun e =>
    match e with
    | .foodPlacement => 1
    | .lastSupper => 2
    | .purification => 3
    | .carryGirl => 4
    | .boyBeheading => 5
    | .girlWakes => 6

theorem h4_chronology_is_consistent :
    Before h4Timeline .foodPlacement .lastSupper ∧
    Before h4Timeline .lastSupper .purification ∧
    Before h4Timeline .purification .carryGirl ∧
    Before h4Timeline .carryGirl .boyBeheading ∧
    Before h4Timeline .boyBeheading .girlWakes := by
  decide

/-- A miracle conclusion needs an independently supplied coverage theorem.
    `miracle` is not defined as the complement of `ordinary`. -/
structure MiracleCase where
  History : Type
  valid : History -> Prop
  evidence : History -> Prop
  ordinary : History -> Prop
  miracle : History -> Prop
  coverage : forall h, valid h -> evidence h -> ordinary h ∨ miracle h
  nonempty : Exists (fun h => valid h ∧ evidence h)

def HasOrdinaryExplanation (C : MiracleCase) : Prop :=
  Exists (fun h => C.valid h ∧ C.evidence h ∧ C.ordinary h)

theorem miracle_of_no_ordinary
    (C : MiracleCase)
    (noOrdinary : ¬ HasOrdinaryExplanation C) :
    forall h, C.valid h -> C.evidence h -> C.miracle h := by
  intro h hv he
  rcases C.coverage h hv he with ho | hm
  · exact False.elim (noOrdinary ⟨h, hv, he, ho⟩)
  · exact hm

theorem exists_miracle_of_no_ordinary
    (C : MiracleCase)
    (noOrdinary : ¬ HasOrdinaryExplanation C) :
    Exists (fun h => C.valid h ∧ C.evidence h ∧ C.miracle h) := by
  rcases C.nonempty with ⟨h, hv, he⟩
  exact ⟨h, hv, he, miracle_of_no_ordinary C noOrdinary h hv he⟩

end MiracleProof
