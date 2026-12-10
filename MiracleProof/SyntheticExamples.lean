import Mathlib
import MiracleProof.Core

namespace MiracleProof.Synthetic

inductive ToyHistory
  | hA
  | hB
  | omitted
  deriving DecidableEq, Repr

inductive ToyHypothesis
  | onlyA
  | onlyB
  deriving DecidableEq, Repr

def toyProblem : OrdinaryProblem where
  History := ToyHistory
  admissible := fun _ => True
  evidence := fun h => h = .omitted
  ordinary := fun _ => True

def incompleteSpace : ExplanationSpace toyProblem where
  Hypothesis := ToyHypothesis
  represents := fun a h =>
    match a with
    | .onlyA => h = .hA
    | .onlyB => h = .hB

theorem incomplete_space_is_sound :
    RepresentationSoundness toyProblem incompleteSpace := by
  intro a h hRepresents
  trivial

theorem omitted_history_is_ordinary :
    HasOrdinaryExplanation toyProblem := by
  exact ⟨.omitted, trivial, rfl, trivial⟩

theorem incomplete_space_has_no_candidate :
    not (Exists (fun a => CandidateConsistent toyProblem incompleteSpace a)) := by
  intro hCandidates
  rcases hCandidates with ⟨a, h, hAdmissible, hEvidence, hRepresents⟩
  cases a <;> cases h <;> simp [incompleteSpace, toyProblem] at hEvidence hRepresents

theorem incomplete_space_fails_coverage :
    not (RepresentationCoverage toyProblem incompleteSpace) := by
  intro hCoverage
  obtain ⟨a, hRepresents⟩ := hCoverage .omitted trivial rfl trivial
  cases a <;> simp [incompleteSpace] at hRepresents

/-- No represented candidate exists, yet an ordinary explanation exists
    because representation coverage failed. -/
theorem omitted_mechanism_counterexample :
    HasOrdinaryExplanation toyProblem ∧
      not (Exists (fun a => CandidateConsistent toyProblem incompleteSpace a)) := by
  exact ⟨omitted_history_is_ordinary, incomplete_space_has_no_candidate⟩

def completeSpace : ExplanationSpace toyProblem where
  Hypothesis := ToyHistory
  represents := fun a h => h = a

theorem complete_space_is_sound :
    RepresentationSoundness toyProblem completeSpace := by
  intro a h hRepresents
  trivial

theorem complete_space_has_coverage :
    RepresentationCoverage toyProblem completeSpace := by
  intro h hAdmissible hEvidence hOrdinary
  exact ⟨h, rfl⟩

theorem complete_space_finds_the_omitted_history :
    Exists (fun a => CandidateConsistent toyProblem completeSpace a) := by
  exact (ordinary_iff_some_candidate toyProblem completeSpace
    complete_space_is_sound complete_space_has_coverage).mp
    omitted_history_is_ordinary

/-- A symbolic infinite hypothesis space: hypotheses and histories are Nat.
    The identity denotation covers every natural-number history by construction. -/
def naturalProblem : OrdinaryProblem where
  History := Nat
  admissible := fun _ => True
  evidence := fun h => h = 37
  ordinary := fun _ => True

def naturalSpace : ExplanationSpace naturalProblem where
  Hypothesis := Nat
  represents := fun a h => h = a

theorem natural_space_is_sound :
    RepresentationSoundness naturalProblem naturalSpace := by
  intro a h hRepresents
  trivial

theorem natural_space_has_coverage :
    RepresentationCoverage naturalProblem naturalSpace := by
  intro h hAdmissible hEvidence hOrdinary
  exact ⟨h, rfl⟩

theorem natural_space_has_a_candidate :
    Exists (fun a => CandidateConsistent naturalProblem naturalSpace a) := by
  exact (ordinary_iff_some_candidate naturalProblem naturalSpace
    natural_space_is_sound natural_space_has_coverage).mp
    ⟨37, trivial, rfl, trivial⟩

/-- A deliberately too-small search region misses the ordinary witness 12. -/
def boundedProblem : OrdinaryProblem where
  History := Nat
  admissible := fun _ => True
  evidence := fun h => h = 12
  ordinary := fun _ => True

def SearchRegion (h : Nat) : Prop := h < 10

def HasOrdinaryInRegion
    (P : OrdinaryProblem)
    (region : P.History -> Prop) : Prop :=
  Exists (fun h => P.admissible h ∧ P.evidence h ∧ P.ordinary h ∧ region h)

theorem bounded_region_misses_a_global_ordinary_witness :
    HasOrdinaryExplanation boundedProblem ∧
      not (HasOrdinaryInRegion boundedProblem SearchRegion) := by
  constructor
  · exact ⟨12, trivial, rfl, trivial⟩
  · intro hBounded
    rcases hBounded with ⟨h, hAdmissible, hEvidence, hOrdinary, hInRegion⟩
    simp [boundedProblem] at hEvidence
    subst h
    change 12 < 10 at hInRegion
    omega

theorem search_region_is_not_complete :
    not (forall h, boundedProblem.admissible h ->
      boundedProblem.evidence h -> boundedProblem.ordinary h -> SearchRegion h) := by
  intro hCoverage
  have h := hCoverage 12 trivial rfl trivial
  norm_num [SearchRegion] at h

end MiracleProof.Synthetic
