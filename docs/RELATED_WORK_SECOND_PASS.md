# Technical Background: Second Pass (2026-12-10)

This note records existing methods that may be reused in the fixed project: proving that a miracle exists in a honkaku mystery by excluding every ordinary trick. The literature survey is for selecting sound formal tools; originality is not a project objective.

## 1. Grastien, Haslum, and Thiebaux (2023)

A More General Theory of Diagnosis from First Principles, arXiv:2309.16180.

Relevant technique: implicit and potentially infinite hypothesis spaces, consistency tests, and conflicts that exclude portions of a hypothesis space. This is useful background for representing ordinary tricks without enumerating named trick types.

## 2. Feng, Marsso, and Chechik (2024)

Diagnosis via Proofs of Unsatisfiability for First-Order Logic with Relational Objects, ASE 2024, DOI 10.1145/3691620.3695522.

Relevant technique: proof-producing UNSAT over finite but unbounded domains, sound over-approximations, a proof checker, and proof-based diagnosis. Their public LEGOS-Proof artifact provides a concrete implementation reference for the certificate layer.

## 3. Ball, Podelski, and Rajamani (2002)

Relative Completeness of Abstraction Refinement for Software Model Checking, DOI 10.1007/3-540-46002-0_12.

Relevant technique: abstraction refinement and relative completeness. This may help when an attempted symbolic trick representation is shown to omit a possible ordinary history.

## 4. Use in the present project

These references are supporting tools. The research question remains:

Can we define a complete representation of ordinary trick histories in a mystery story, prove that the clues make every such history impossible, and derive the existence of a miracle under the story's exhaustive ordinary/miracle classification?

No separate novelty claim is required.
