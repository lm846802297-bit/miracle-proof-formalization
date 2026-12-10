import Mathlib
import MiracleProof.Core
import MiracleProof.Certificates
import MiracleProof.ExternalAdequacy

namespace MiracleProof

/-- End-to-end symbolic route:
    story-model adequacy + representation coverage
    + refutation of every symbolic candidate excludes every real ordinary
    explanation. -/
theorem no_real_ordinary_of_symbolic_refutation
    {RealHistory : Type}
    (P : OrdinaryProblem)
    (A : ExternalAdequacy RealHistory P)
    (S : ExplanationSpace P)
    (hCoverage : RepresentationCoverage P S)
    (hRefute : forall a, not (CandidateConsistent P S a)) :
    not (HasRealOrdinaryExplanation A) := by
  apply no_real_ordinary_of_adequacy_bridge P A
  exact no_ordinary_of_all_candidates_refuted P S hCoverage hRefute

/-- End-to-end global-query route:
    real-domain adequacy + a faithful global encoding + an independently
    checked UNSAT certificate excludes every real ordinary explanation. -/
theorem no_real_ordinary_of_verified_unsat_certificate
    {RealHistory : Type}
    (P : OrdinaryProblem)
    (A : ExternalAdequacy RealHistory P)
    (Q : GlobalEncoding P)
    (C : UnsatCertificateChecker P.History Q.encodedModel)
    (c : C.Certificate)
    (hVerified : C.verify c = true) :
    not (HasRealOrdinaryExplanation A) := by
  apply no_real_ordinary_of_adequacy_bridge P A
  exact no_ordinary_of_verified_unsat_certificate P Q C c hVerified

/-- End-to-end global over-approximation route:
    every real ordinary story history maps into the formal over-approximation,
    whose checked UNSAT certificate excludes the real ordinary class. -/
theorem no_real_ordinary_of_verified_overapprox_certificate
    {RealHistory : Type}
    (P : OrdinaryProblem)
    (A : ExternalAdequacy RealHistory P)
    (Q : GlobalOverApproximation P)
    (C : UnsatCertificateChecker P.History Q.encodedModel)
    (c : C.Certificate)
    (hVerified : C.verify c = true) :
    not (HasRealOrdinaryExplanation A) := by
  apply no_real_ordinary_of_adequacy_bridge P A
  exact no_ordinary_of_verified_overapprox_certificate P Q C c hVerified

end MiracleProof
