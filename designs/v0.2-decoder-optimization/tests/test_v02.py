#!/usr/bin/env python3
"""Tests for the v0.2 two-timescale decoder: model and optional RTL simulation."""
import random
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
DESIGN = HERE.parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(DESIGN / "pipeline"))

import model  # noqa: E402


class ModelTests(unittest.TestCase):
    def test_empty_bins_stay_zero(self):
        words = model.pack_config([0] * 96, [0] * 96, [0] * 96, [0] * 96)
        self.assertEqual(model.decode([[], [], []], words), [(0, 0), (0, 0), (0, 0)])

    def test_single_event_updates_both_timescales(self):
        wfx = [0] * 96; wfy = [0] * 96; wsx = [0] * 96; wsy = [0] * 96
        wfx[7] = 5; wfy[7] = -6; wsx[7] = 9; wsy[7] = 10
        words = model.pack_config(wfx, wfy, wsx, wsy)
        self.assertEqual(model.decode([[7], []], words), [(14, 4), (13, 6)])

    def test_pack_round_trip_handles_signed_bytes(self):
        values = [(-128 + (c % 255)) for c in range(96)]
        words = model.pack_config(values, values, values, values)
        got = model.unpack_config(words)
        for column in got:
            self.assertEqual(column, values)

    def test_stream_has_tick_and_end(self):
        self.assertEqual(model.stream_tokens([[1, 95], []]), [1, 95, 0xFF, 0xFF, 0xFE])


@unittest.skipUnless(shutil.which("iverilog") and shutil.which("vvp"),
                     "iverilog/vvp not installed")
class RtlTests(unittest.TestCase):
    def test_rtl_matches_python_model(self):
        rng = random.Random(20261202)
        words = [rng.randrange(1 << 32) for _ in range(96)]
        spikes = []
        for b in range(32):
            if b in (3, 12, 23):
                spikes.append([])
            else:
                count = rng.randrange(1, 9)
                spikes.append(sorted(rng.sample(range(96), count)))
        expected = model.decode(spikes, words)

        with tempfile.TemporaryDirectory(prefix="neat-v02-") as tmp:
            tmp = Path(tmp)
            config = tmp / "config.hex"
            stream = tmp / "stream.hex"
            out = tmp / "out.txt"
            sim = tmp / "sim.vvp"
            model.write_config_hex(config, words)
            model.write_stream_hex(stream, model.stream_tokens(spikes))

            compile_cmd = [
                "iverilog", "-g2012", "-o", str(sim),
                f'-DSTREAM_HEX="{stream}"', f'-DLOAD_HEX="{config}"', f'-DOUT_FILE="{out}"',
                str(ROOT / "tb" / "tb_neat.v"), str(DESIGN / "rtl" / "neat_decoder.v"),
            ]
            subprocess.run(compile_cmd, check=True, capture_output=True, text=True)
            run = subprocess.run(["vvp", str(sim)], check=True, capture_output=True, text=True)
            self.assertIn("PASS", run.stdout, run.stdout + run.stderr)
            got = model.read_outputs(out)
            self.assertEqual(got, expected)


if __name__ == "__main__":
    unittest.main(verbosity=2)
