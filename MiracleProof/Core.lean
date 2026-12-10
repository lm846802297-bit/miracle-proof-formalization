import Mathlib

namespace MiracleProof

/-- The ordinary-explanation problem is independent of any exceptional class. -/
structure OrdinaryProblem where
  History : Type
  admissible : History -> Prop
  evidence : History -> Prop
  ordinary : History -> Prop

/-- There exists an admissible, evidence-compatible ordinary history. -/
def HasOrdinaryExplanation (P : OrdinaryProblem) : Prop :=
  Exists (fun h => P.admissible h ∧ P.evidence h ∧ P.ordinary h)

/-- A symbolic hypothesis may denote one or many concrete histories.
    No finiteness assumption is imposed on the hypothesis type. -/
structure ExplanationSpace (P : OrdinaryProblem) where
  Hypothesis : Type
  represents : Hypothesis -> P.History -> Prop

/-- Every represented history really is an ordinary history. -/
def RepresentationSoundness
    (P : OrdinaryProblem)
    (S : ExplanationSpace P) : Prop :=
  forall a h, S.represents a h -> P.ordinary h

/-- Uniform coverage represents every admissible ordinary history, regardless
    of the current evidence predicate. This is the stronger reusable contract. -/
def UniformRepresentationCoverage
    (P : OrdinaryProblem)
    (S : ExplanationSpace P) : Prop :=
  forall h, P.admissible h -> P.ordinary h ->
    Exists (fun a => S.represents a h)

/-- Every ordinary history compatible with the current evidence is represented.
    This weaker, observation-relative contract suffices for one case. -/
def RepresentationCoverage
    (P : OrdinaryProblem)
    (S : ExplanationSpace P) : Prop :=
  forall h, P.admissible h -> P.evidence h -> P.ordinary h ->
    Exists (fun a => S.represents a h)

theorem uniform_coverage_implies_evidence_coverage
    (P : OrdinaryProblem)
    (S : ExplanationSpace P)
    (hUniform : UniformRepresentationCoverage P S) :
    RepresentationCoverage P S := by
  intro h hAdmissible hEvidence hOrdinary
  exact hUniform h hAdmissible hOrdinary

/-- A symbolic hypothesis is a candidate if one represented history satisfies
    the background model and the evidence. -/
def CandidateConsistent
    (P : OrdinaryProblem)
    (S : ExplanationSpace P)
    (a : S.Hypothesis) : Prop :=
  Exists (fun h => P.admissible h ∧ P.evidence h ∧ S.represents a h)

/-- Under soundness and coverage, the concrete ordinary class is nonempty
    exactly when at least one symbolic candidate is consistent. -/
theorem ordinary_iff_some_candidate
    (P : OrdinaryProblem)
    (S : ExplanationSpace P)
    (hSound : RepresentationSoundness P S)
    (hCoverage : RepresentationCoverage P S) :
    HasOrdinaryExplanation P <-> Exists (fun a => CandidateConsistent P S a) := by
  constructor
  · intro hOrdinary
    rcases hOrdinary with ⟨h, hValid, hEvidence, hOrdinary⟩
    rcases hCoverage h hValid hEvidence hOrdinary with ⟨a, hRepresents⟩
    exact ⟨a, h, hValid, hEvidence, hRepresents⟩
  · intro hCandidate
    rcases hCandidate with ⟨a, h, hValid, hEvidence, hRepresents⟩
    exact ⟨h, hValid, hEvidence, hSound a h hRepresents⟩

/-- Coverage alone gives a symbolic candidate for every ordinary
    evidence-compatible history. Soundness is not needed in this direction. -/
theorem ordinary_implies_some_candidate
    (P : OrdinaryProblem)
    (S : ExplanationSpace P)
    (hCoverage : RepresentationCoverage P S)
    (hOrdinary : HasOrdinaryExplanation P) :
    Exists (fun a => CandidateConsistent P S a) := by
  rcases hOrdinary with ⟨h, hValid, hEvidence, hOrdinary⟩
  rcases hCoverage h hValid hEvidence hOrdinary with ⟨a, hRepresents⟩
  exact ⟨a, h, hValid, hEvidence, hRepresents⟩

/-- For exclusion, coverage is sufficient: if every ordinary history is
    represented and every represented candidate is refuted, no ordinary
    explanation exists. The representation may over-approximate the ordinary
    class; spurious candidates can make exclusion harder, never unsound. -/
theorem no_ordinary_of_all_candidates_refuted
    (P : OrdinaryProblem)
    (S : ExplanationSpace P)
    (hCoverage : RepresentationCoverage P S)
    (hRefute : forall a, not (CandidateConsistent P S a)) :
    not (HasOrdinaryExplanation P) := by
  intro hOrdinary
  rcases ordinary_implies_some_candidate P S hCoverage hOrdinary with
    ⟨a, hCandidate⟩
  exact hRefute a hCandidate

/-- A single global query may encode the complete ordinary explanation class. -/
structure GlobalEncoding (P : OrdinaryProblem) where
  encodedModel : P.History -> Prop
  sound : forall h, encodedModel h ->
    P.admissible h ∧ P.evidence h ∧ P.ordinary h
  complete : forall h, P.admissible h -> P.evidence h -> P.ordinary h ->
    encodedModel h

theorem ordinary_iff_encoded_model
    (P : OrdinaryProblem)
    (Q : GlobalEncoding P) :
    HasOrdinaryExplanation P <-> Exists (fun h => Q.encodedModel h) := by
  constructor
  · intro hOrdinary
    rcases hOrdinary with ⟨h, hValid, hEvidence, hOrdinary⟩
    exact ⟨h, Q.complete h hValid hEvidence hOrdinary⟩
  · intro hEncoded
    rcases hEncoded with ⟨h, hModel⟩
    rcases Q.sound h hModel with ⟨hValid, hEvidence, hOrdinary⟩
    exact ⟨h, hValid, hEvidence, hOrdinary⟩

/-- A global formula may over-approximate the ordinary explanation class.
    Every genuine ordinary history must satisfy the formula; extra models are
    allowed and only make an UNSAT proof harder. -/
structure GlobalOverApproximation (P : OrdinaryProblem) where
  encodedModel : P.History -> Prop
  covers : forall h, P.admissible h -> P.evidence h -> P.ordinary h ->
    encodedModel h

theorem no_ordinary_of_empty_global_overapproximation
    (P : OrdinaryProblem)
    (Q : GlobalOverApproximation P)
    (hEmpty : not (Exists (fun h => Q.encodedModel h))) :
    not (HasOrdinaryExplanation P) := by
  intro hOrdinary
  rcases hOrdinary with ⟨h, hValid, hEvidence, hOrdinary⟩
  exact hEmpty ⟨h, Q.covers h hValid hEvidence hOrdinary⟩

/-- A bounded search region is globally complete only if every ordinary
    evidence-compatible history lies inside it. -/
structure CompletenessBound (P : OrdinaryProblem) where
  withinBound : P.History -> Prop
  covers : forall h, P.admissible h -> P.evidence h -> P.ordinary h ->
    withinBound h

def HasBoundedOrdinaryModel
    (P : OrdinaryProblem)
    (C : CompletenessBound P) : Prop :=
  Exists (fun h => P.admissible h ∧ P.evidence h ∧ P.ordinary h ∧
    C.withinBound h)

theorem no_ordinary_of_complete_bound
    (P : OrdinaryProblem)
    (C : CompletenessBound P)
    (hNoBoundedModel : not (HasBoundedOrdinaryModel P C)) :
    not (HasOrdinaryExplanation P) := by
  intro hOrdinary
  rcases hOrdinary with ⟨h, hValid, hEvidence, hOrdinary⟩
  exact hNoBoundedModel ⟨h, hValid, hEvidence, hOrdinary,
    C.covers h hValid hEvidence hOrdinary⟩

/-- Exceptional explanations are introduced only by a separate classification
    structure; they are not defined as the complement of ordinary hypotheses. -/
structure AlternativeClassification (P : OrdinaryProblem) where
  alternative : P.History -> Prop
  coverage : forall h, P.admissible h -> P.evidence h ->
    P.ordinary h ∨ alternative h
  disjoint : forall h, P.ordinary h -> alternative h -> False
  evidence_consistent : Exists (fun h => P.admissible h ∧ P.evidence h)

def HasAlternativeExplanation
    (P : OrdinaryProblem)
    (C : AlternativeClassification P) : Prop :=
  Exists (fun h => P.admissible h ∧ P.evidence h ∧ C.alternative h)

theorem alternative_of_no_ordinary
    (P : OrdinaryProblem)
    (C : AlternativeClassification P)
    (hNoOrdinary : not (HasOrdinaryExplanation P)) :
    forall h, P.admissible h -> P.evidence h -> C.alternative h := by
  intro h hValid hEvidence
  rcases C.coverage h hValid hEvidence with hOrdinary | hAlternative
  · exact False.elim (hNoOrdinary ⟨h, hValid, hEvidence, hOrdinary⟩)
  · exact hAlternative

theorem exists_alternative_of_no_ordinary
    (P : OrdinaryProblem)
    (C : AlternativeClassification P)
    (hNoOrdinary : not (HasOrdinaryExplanation P)) :
    HasAlternativeExplanation P C := by
  rcases C.evidence_consistent with ⟨h, hValid, hEvidence⟩
  exact ⟨h, hValid, hEvidence,
    alternative_of_no_ordinary P C hNoOrdinary h hValid hEvidence⟩

end MiracleProof
