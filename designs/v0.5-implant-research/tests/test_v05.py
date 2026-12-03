#!/usr/bin/env python3
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "implant"))

import readiness  # noqa: E402


class ImplantPlanningTests(unittest.TestCase):
    def test_thermal_budget_is_only_a_planning_estimate(self):
        report = readiness.ThermalBudget(power_uw=10, thermal_resistance_c_per_w=500).report()
        self.assertAlmostEqual(report["rise_c"], 0.005)
        self.assertTrue(report["within_planning_limit"])
        self.assertIn("not a thermal-safety determination", report["status"])

    def test_thermal_budget_can_exceed_limit(self):
        report = readiness.ThermalBudget(power_uw=10_000, thermal_resistance_c_per_w=500).report()
        self.assertFalse(report["within_planning_limit"])

    def test_human_data_requires_every_gate(self):
        gate = readiness.DataGate(has_dpia=True, deidentified=True, local_only=True)
        self.assertEqual(gate.missing(), ["ethics approval", "consent or lawful basis"])
        self.assertFalse(gate.approved_for_human_data())

    def test_egress_is_denied_by_default(self):
        ok, reason = readiness.allow_egress(readiness.EgressRequest("example", True))
        self.assertFalse(ok)
        self.assertIn("denied", reason)

    def test_human_egress_requires_all_records(self):
        ok, reason = readiness.allow_egress(readiness.EgressRequest(
            "approved", True, approved_provider=True, dpia=True,
            lawful_basis=True, processor_agreement=True))
        self.assertTrue(ok)
        self.assertIn("allowed", reason)

    def test_implant_evidence_is_not_complete_by_default(self):
        evidence = readiness.ImplantEvidence(hermetic_packaging=True)
        self.assertFalse(evidence.research_ready())
        self.assertIn("clinical evidence", evidence.missing())
        self.assertIn("safety case", evidence.missing())

    def test_human_use_is_always_unapproved_in_this_stage(self):
        readiness_state = readiness.ImplantReadiness(
            data_gate=readiness.DataGate(True, True, True, True, True),
            evidence=readiness.ImplantEvidence(True, True, True, True, True, True, True, True),
        )
        status = readiness_state.status()
        self.assertTrue(status["human_data_allowed"])
        self.assertTrue(status["research_evidence_complete"])
        self.assertFalse(status["human_use_approved"])
        self.assertIn("qualified", status["reason"])


if __name__ == "__main__":
    unittest.main(verbosity=2)
