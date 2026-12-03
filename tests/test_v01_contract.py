#!/usr/bin/env python3
"""v0.1 contract tests: repository docs, submission schema, and decoder interface."""
import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DESIGNS = [ROOT / "submission_template", ROOT / "submissions" / "baseline",
           ROOT / "submissions" / "alternative_baseline"]

REQUIRED_SUBMISSION = {"team", "design", "rtl", "clock_period_ns", "pipeline", "sessions"}
REQUIRED_PORTS = {"clk", "reset", "cfg_valid", "cfg_ready", "cfg_addr", "cfg_data",
                  "ev_valid", "ev_ready", "ev_ch", "tick", "out_valid", "out_x",
                  "out_y", "clk_req"}


class VersionDocs(unittest.TestCase):
    def test_roadmap_versions_are_present(self):
        text = (ROOT / "VERSION.md").read_text()
        for version in ("v0.1", "v0.2", "v0.3", "v0.4", "v0.5", "v1.0"):
            self.assertIn(version, text)

    def test_feature_matrix_has_governance_columns(self):
        text = (ROOT / "FEATURE.md").read_text()
        for column in ("Tier", "Acceptance evidence", "NOT APPROVED"):
            self.assertIn(column, text)

    def test_scope_is_explicitly_non_clinical(self):
        text = (ROOT / "SCOPE-AND-CLAIMS.md").read_text().lower()
        self.assertIn("not a medical device", text)
        self.assertIn("not in scope", text)
        self.assertIn("human implantation", text)


class SubmissionContract(unittest.TestCase):
    def test_each_submission_has_required_fields(self):
        for design in DESIGNS:
            with self.subTest(design=design.name):
                data = json.loads((design / "submission.json").read_text())
                self.assertTrue(REQUIRED_SUBMISSION <= set(data), REQUIRED_SUBMISSION - set(data))
                rtl = [data["rtl"]] if isinstance(data["rtl"], str) else data["rtl"]
                for path in rtl:
                    self.assertTrue((design / path).is_file(), path)
                self.assertEqual(len(data["sessions"]), 3)

    def test_each_decoder_exposes_the_interface(self):
        for design in DESIGNS:
            with self.subTest(design=design.name):
                data = json.loads((design / "submission.json").read_text())
                paths = [data["rtl"]] if isinstance(data["rtl"], str) else data["rtl"]
                rtl = "\n".join((design / path).read_text() for path in paths)
                self.assertRegex(rtl, r"\bmodule\s+neat_decoder\b")
                for port in REQUIRED_PORTS:
                    self.assertRegex(rtl, rf"\b{re.escape(port)}\b", f"missing {port}")


if __name__ == "__main__":
    unittest.main(verbosity=2)
