import Mathlib
import MiracleProof.Core

namespace MiracleProof

/-- Backend-neutral interface for a checked UNSAT certificate. -/
structure UnsatCertificateChecker
    (History : Type)
    (Model : History -> Prop) where
  Certificate : Type
  verify : Certificate -> Bool
  sound : forall c, verify c = true -> forall h, Model h -> False

theorem no_model_of_verified_certificate
    {History : Type}
    {Model : History -> Prop}
    (C : UnsatCertificateChecker History Model)
    (c : C.Certificate)
    (hVerified : C.verify c = true) :
    not (Exists (fun h => Model h)) := by
  intro hModel
  rcases hModel with ⟨h, hSatisfies⟩
  exact C.sound c hVerified h hSatisfies

theorem no_ordinary_of_verified_unsat_certificate
    (P : OrdinaryProblem)
    (Q : GlobalEncoding P)
    (C : UnsatCertificateChecker P.History Q.encodedModel)
    (c : C.Certificate)
    (hVerified : C.verify c = true) :
    not (HasOrdinaryExplanation P) := by
  intro hOrdinary
  have hEncoded : Exists (fun h => Q.encodedModel h) :=
    (ordinary_iff_encoded_model P Q).mp hOrdinary
  exact (no_model_of_verified_certificate C c hVerified) hEncoded

/-- A checked UNSAT certificate for an over-approximation excludes all
    ordinary explanations; no reverse encoding implication is required. -/
theorem no_ordinary_of_verified_overapprox_certificate
    (P : OrdinaryProblem)
    (Q : GlobalOverApproximation P)
    (C : UnsatCertificateChecker P.History Q.encodedModel)
    (c : C.Certificate)
    (hVerified : C.verify c = true) :
    not (HasOrdinaryExplanation P) := by
  apply no_ordinary_of_empty_global_overapproximation P Q
  exact no_model_of_verified_certificate C c hVerified

end MiracleProof
