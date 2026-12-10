"""Executable finite controls for explanation-space coverage.

These tests validate finite examples only. They do not replace Lean proofs
for symbolic or infinite hypothesis spaces.
"""
import unittest

HISTORIES = ("hA", "hB", "omitted")
INCOMPLETE_HYPOTHESES = ("onlyA", "onlyB")


def admissible(_history):
    return True


def evidence(history):
    return history == "omitted"


def ordinary(_history):
    return True


def incomplete_represents(hypothesis, history):
    return (hypothesis == "onlyA" and history == "hA") or (
        hypothesis == "onlyB" and history == "hB"
    )


def candidate_consistent(hypothesis, represents):
    return any(
        admissible(h) and evidence(h) and represents(hypothesis, h)
        for h in HISTORIES
    )


class ExplanationCoverageTests(unittest.TestCase):
    def test_omitted_ordinary_mechanism_is_a_real_witness(self):
        witnesses = [h for h in HISTORIES if admissible(h) and evidence(h) and ordinary(h)]
        self.assertEqual(witnesses, ["omitted"])

    def test_incomplete_space_returns_no_candidate(self):
        candidates = [
            a for a in INCOMPLETE_HYPOTHESES
            if candidate_consistent(a, incomplete_represents)
        ]
        self.assertEqual(candidates, [])

    def test_incomplete_space_is_not_complete(self):
        represented = {
            h for h in HISTORIES
            if any(incomplete_represents(a, h) for a in INCOMPLETE_HYPOTHESES)
        }
        ordinary_evidence_histories = {
            h for h in HISTORIES if admissible(h) and evidence(h) and ordinary(h)
        }
        self.assertEqual(represented, {"hA", "hB"})
        self.assertEqual(ordinary_evidence_histories, {"omitted"})
        self.assertFalse(ordinary_evidence_histories.issubset(represented))

    def test_identity_space_restores_coverage(self):
        identity_hypotheses = HISTORIES
        represents = lambda a, h: a == h
        represented = {
            h for h in HISTORIES
            if any(represents(a, h) for a in identity_hypotheses)
        }
        ordinary_evidence_histories = {
            h for h in HISTORIES if admissible(h) and evidence(h) and ordinary(h)
        }
        candidates = [
            a for a in identity_hypotheses
            if candidate_consistent(a, represents)
        ]
        self.assertTrue(ordinary_evidence_histories.issubset(represented))
        self.assertEqual(candidates, ["omitted"])

    def test_bounded_unsat_does_not_imply_global_unsat(self):
        all_histories = range(13)
        ordinary_evidence_histories = [h for h in all_histories if h == 12]
        bounded_histories = [h for h in ordinary_evidence_histories if h < 10]
        self.assertEqual(ordinary_evidence_histories, [12])
        self.assertEqual(bounded_histories, [])
        self.assertFalse(all(h < 10 for h in ordinary_evidence_histories))

    def test_complete_bound_contains_the_witness(self):
        ordinary_evidence_histories = [h for h in range(13) if h == 12]
        self.assertTrue(all(h <= 12 for h in ordinary_evidence_histories))
        self.assertEqual([h for h in ordinary_evidence_histories if h <= 12], [12])


if __name__ == "__main__":
    unittest.main(verbosity=2)
