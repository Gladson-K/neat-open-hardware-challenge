#!/usr/bin/env python3
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "product"))

import gates  # noqa: E402


class RegulatedProductGateTests(unittest.TestCase):
    def test_default_release_is_blocked(self):
        decision = gates.evaluate_release(gates.ProductEvidence())
        self.assertFalse(decision.approved)
        self.assertIn("clinical evaluation", decision.missing)
        self.assertIn("blocked", decision.reason)

    def test_one_missing_gate_blocks_release(self):
        evidence = gates.ProductEvidence(
            intended_use_and_claims=True,
            target_market_and_regulatory_route=True,
            quality_management_system=True,
            risk_management_file=True,
            clinical_evaluation=True,
            cybersecurity_and_secure_update=True,
            data_protection_and_dpia=True,
            post_market_surveillance=True,
            human_signoff=True,
            external_regulatory_review=False,
        )
        decision = gates.evaluate_release(evidence)
        self.assertFalse(decision.approved)
        self.assertEqual(decision.missing, ("external regulatory review",))

    def test_all_gates_complete(self):
        evidence = gates.ProductEvidence(*([True] * 10))
        decision = gates.evaluate_release(evidence)
        self.assertTrue(decision.approved)
        self.assertEqual(decision.missing, ())
        self.assertIn("human authorization", decision.reason)

    def test_claims_scanner_rejects_prohibited_language(self):
        violations = gates.claims_violations("Our device is FDA approved and clinically validated.")
        self.assertIn("fda approved", violations)
        self.assertIn("clinically validated", violations)

    def test_claims_scanner_accepts_benchmark_language(self):
        self.assertEqual(gates.claims_violations("Simulated R2 on the named benchmark."), [])


if __name__ == "__main__":
    unittest.main(verbosity=2)
