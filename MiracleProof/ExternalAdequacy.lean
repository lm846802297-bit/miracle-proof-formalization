import Mathlib
import MiracleProof.Core

namespace MiracleProof

/-- Every target-domain ordinary history must map to an admissible,
    evidence-compatible ordinary formal history. This one-way direction is
    sufficient to transfer a formal exclusion back to the target domain. -/
structure ExternalAdequacy
    (RealHistory : Type)
    (P : OrdinaryProblem) where
  encode : RealHistory -> P.History
  realEvidence : RealHistory -> Prop
  realOrdinary : RealHistory -> Prop
  modelCoverage : forall r, realEvidence r -> P.admissible (encode r)
  evidencePreservation : forall r, realEvidence r <-> P.evidence (encode r)
  ordinaryPreservation : forall r, realOrdinary r <-> P.ordinary (encode r)

def HasRealOrdinaryExplanation
    {RealHistory : Type}
    {P : OrdinaryProblem}
    (A : ExternalAdequacy RealHistory P) : Prop :=
  Exists (fun r => A.realEvidence r ∧ A.realOrdinary r)

theorem no_real_ordinary_of_adequacy_bridge
    {RealHistory : Type}
    (P : OrdinaryProblem)
    (A : ExternalAdequacy RealHistory P)
    (hNoFormalOrdinary : not (HasOrdinaryExplanation P)) :
    not (HasRealOrdinaryExplanation A) := by
  intro hReal
  rcases hReal with ⟨r, hEvidence, hOrdinary⟩
  have hValid : P.admissible (A.encode r) := A.modelCoverage r hEvidence
  have hFormalEvidence : P.evidence (A.encode r) :=
    (A.evidencePreservation r).mp hEvidence
  have hFormalOrdinary : P.ordinary (A.encode r) :=
    (A.ordinaryPreservation r).mp hOrdinary
  exact hNoFormalOrdinary ⟨A.encode r, hValid, hFormalEvidence, hFormalOrdinary⟩

end MiracleProof
