#!/usr/bin/env python3
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "controller"))

import safety  # noqa: E402


class SafetyModelTests(unittest.TestCase):
    def setUp(self):
        self.monitor = safety.SafetyMonitor()
        self.controller = safety.ActuatorController(self.monitor)
        self.frame = safety.DecoderFrame(1, 0.5, 0.0, 1_000_000)

    def test_normal_command_is_enabled(self):
        cmd = self.controller.command(self.frame, 2_000_000, 0.0, 0.0, 25.0)
        self.assertTrue(cmd.enabled)
        self.assertFalse(cmd.safe)
        self.assertGreater(cmd.force_n, 0.0)

    def test_force_is_clamped(self):
        frame = safety.DecoderFrame(2, 1.5, 0.0, 1_000_000)
        cmd = self.controller.command(frame, 2_000_000, 0.0, -1.5, 25.0)
        self.assertEqual(cmd.force_n, 20.0)

    def test_position_limit_trips_and_forces_safe_output(self):
        cmd = self.controller.command(self.frame, 2_000_000, 0.81, 0.0, 25.0)
        self.assertTrue(cmd.safe)
        self.assertEqual(cmd.force_n, 0.0)
        self.assertEqual(self.monitor.fault, "position limit")

    def test_temperature_limit_trips(self):
        cmd = self.controller.command(self.frame, 2_000_000, 0.0, 0.0, 56.0)
        self.assertTrue(cmd.safe)
        self.assertEqual(self.monitor.fault, "temperature limit")

    def test_missing_or_stale_link_trips(self):
        self.controller.command(None, 2_000_000, 0.0, 0.0, 25.0)
        self.assertEqual(self.monitor.fault, "decoder link lost")

        self.monitor = safety.SafetyMonitor()
        self.controller = safety.ActuatorController(self.monitor)
        stale = safety.DecoderFrame(3, 0.2, 0.0, 1_000_000)
        cmd = self.controller.command(stale, 20_000_000, 0.0, 0.0, 25.0)
        self.assertTrue(cmd.safe)
        self.assertEqual(self.monitor.fault, "decoder frame stale")

    def test_non_finite_command_trips(self):
        frame = safety.DecoderFrame(4, float("nan"), 0.0, 1_000_000)
        cmd = self.controller.command(frame, 2_000_000, 0.0, 0.0, 25.0)
        self.assertTrue(cmd.safe)
        self.assertEqual(self.monitor.fault, "non-finite decoder command")

    def test_estop_is_latched_and_needs_human_reset(self):
        self.monitor.emergency_stop()
        cmd = self.controller.command(self.frame, 2_000_000, 0.0, 0.0, 25.0)
        self.assertTrue(cmd.safe)
        with self.assertRaises(PermissionError):
            self.monitor.reset()
        self.monitor.reset(human_authorized=True)
        self.assertTrue(self.monitor.safe_to_run())

    def test_decoder_frame_cannot_clear_fault(self):
        self.controller.command(self.frame, 2_000_000, 0.0, 0.0, 56.0)
        cmd = self.controller.command(self.frame, 3_000_000, 0.0, 0.0, 25.0)
        self.assertTrue(cmd.safe)
        self.assertEqual(self.monitor.fault, "temperature limit")

    def test_simulated_plant_moves_only_when_enabled(self):
        plant = safety.ExternalPlant()
        stop = safety.ActuatorCommand(0.0, False, True, "stopped")
        p0, v0 = plant.step(stop, 0.01)
        self.assertEqual((p0, v0), (0.0, 0.0))
        run = safety.ActuatorCommand(4.0, True, False, "run")
        p1, v1 = plant.step(run, 0.01)
        self.assertGreater(v1, 0.0)
        self.assertGreater(p1, 0.0)


if __name__ == "__main__":
    unittest.main(verbosity=2)
