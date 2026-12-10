# Related Work and Positioning

Model-based diagnosis, abduction, SAT/SMT encodings, and checked UNSAT certificates are established fields. Reiter (1987) provides the foundational consistency-based diagnosis theory. Grastien, Haslum, and Thiebaux (2023) is the closest general diagnosis framework: it handles arbitrary and potentially infinite hypothesis spaces, implicit representations, consistency test solvers, and generalized conflicts. It explicitly assumes the system model is complete.

Eiter and Gottlob (1995) analyze the complexity of propositional logic-based abduction. Koopmann et al. (2020) give a complete signature-based abduction method in an expressive description-logic setting. Denecker and de Schreye (1993) establish soundness and completeness for an abductive logic-programming translation with integrity constraints.

Metodi et al. (2014) demonstrate SAT-based model diagnosis. Christopher and Grastien (2024) study critical observations that preserve minimal diagnosis. Clarke et al. (2004) and Kroening et al. (2011) formalize bounded-model-checking completeness thresholds. Lammich (2020) provides a formally verified DRAT certificate checker.

Feng, Marsso, and Chechik (2024) provide proof-carrying UNSAT for FOL* over finite but unbounded domains, with sound over-approximations, proof checking, and proof-based diagnosis. Ball, Podelski, and Rajamani (2002) formalize relative completeness for abstraction refinement.

The candidate research gap is not the invention of symbolic hypothesis spaces, diagnosis, UNSAT certificates, or CEGAR. It is the explicit composition of domain-to-model adequacy and event-history coverage contracts with proof-carrying exclusion, and a refinement obligation when a concrete ordinary history is omitted. Novelty remains unestablished.
