import Mathlib
import MiracleProof.Core

namespace MiracleProof

/-- A closed mystery-fiction case: story-consistent histories are classified
    as either ordinary-trick histories or miracle histories. The two classes
    are specified independently and are disjoint. -/
structure MysteryCase where
  problem : OrdinaryProblem
  miracle : problem.History -> Prop
  classification : forall h,
    problem.admissible h -> problem.evidence h ->
      problem.ordinary h ∨ miracle h
  disjoint : forall h, problem.ordinary h -> miracle h -> False
  evidence_consistent :
    Exists (fun h => problem.admissible h ∧ problem.evidence h)

/-- The case has a miracle history compatible with the story and its clues. -/
def HasMiracle (C : MysteryCase) : Prop :=
  Exists (fun h => C.problem.admissible h ∧
    C.problem.evidence h ∧ C.miracle h)

/-- If the ordinary-trick class is empty and the story's classification is
    exhaustive, every admissible history compatible with the clues is a
    miracle history. -/
theorem miracle_of_no_ordinary_trick
    (C : MysteryCase)
    (hNoOrdinary : not (HasOrdinaryExplanation C.problem)) :
    forall h, C.problem.admissible h -> C.problem.evidence h ->
      C.miracle h := by
  intro h hAdmissible hEvidence
  rcases C.classification h hAdmissible hEvidence with hOrdinary | hMiracle
  · exact False.elim
      (hNoOrdinary ⟨h, hAdmissible, hEvidence, hOrdinary⟩)
  · exact hMiracle

/-- Evidence consistency prevents the miracle conclusion from being vacuous. -/
theorem exists_miracle_of_no_ordinary_trick
    (C : MysteryCase)
    (hNoOrdinary : not (HasOrdinaryExplanation C.problem)) :
    HasMiracle C := by
  rcases C.evidence_consistent with ⟨h, hAdmissible, hEvidence⟩
  exact ⟨h, hAdmissible, hEvidence,
    miracle_of_no_ordinary_trick C hNoOrdinary h hAdmissible hEvidence⟩

/-- Main theorem for the project:
    a sound and complete symbolic space of ordinary tricks, together with
    a refutation of every evidence-compatible candidate, proves that the
    mystery case contains a miracle history. The hypothesis type may be
    infinite; no list of named tricks is required. -/
theorem miracle_of_refuting_complete_trick_space
    (C : MysteryCase)
    (S : ExplanationSpace C.problem)
    (hSound : RepresentationSoundness C.problem S)
    (hCoverage : RepresentationCoverage C.problem S)
    (hRefute : forall a, not (CandidateConsistent C.problem S a)) :
    HasMiracle C := by
  apply exists_miracle_of_no_ordinary_trick C
  exact no_ordinary_of_all_candidates_refuted
    C.problem S hSound hCoverage hRefute

end MiracleProof
