#!/usr/bin/env python3
import json
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
DESIGN = HERE.parent
sys.path.insert(0, str(DESIGN / "bench"))
v02_pipeline = DESIGN.parents[1] / "v0.2-decoder-optimization" / "pipeline"
if v02_pipeline.is_dir():
    sys.path.insert(0, str(v02_pipeline))

import replay  # noqa: E402
try:
    import model  # noqa: E402
except ModuleNotFoundError:
    model = None


class DummyDecoder:
    def __init__(self):
        self.calls = []

    def step(self, channels):
        self.calls.append(list(channels))
        return (len(self.calls), sum(channels))


class ReplayHarnessTests(unittest.TestCase):
    @unittest.skipUnless(model is not None, "v0.2 model not present in this branch")
    def _need_v02(self):
        return None

    def test_replay_matches_bit_exact_model(self):
        self._need_v02()
        words = model.pack_config([1] * 96, [2] * 96, [3] * 96, [4] * 96)
        spikes = [[0, 1, 2], [], [95], [5, 6]]
        result = replay.replay(spikes, replay.TwoTimescaleDecoder(words))
        self.assertEqual(result.outputs, model.decode(spikes, words))
        self.assertEqual(result.overrun_bins, [])
        self.assertEqual(result.stale_bins, [])

    def test_rejects_bad_channel(self):
        with self.assertRaises(replay.ReplayError):
            replay.replay([[96]], DummyDecoder())

    def test_rejects_event_budget_overflow(self):
        cfg = replay.ReplayConfig(max_events_per_bin=2)
        with self.assertRaises(replay.ReplayError):
            replay.replay([[0, 1, 2]], DummyDecoder(), config=cfg)

    def test_flags_stale_time(self):
        cfg = replay.ReplayConfig(watchdog_bins=2)
        result = replay.replay([[0], [1]], DummyDecoder(), config=cfg,
                               times_ns=[4_000_000, 13_000_000])
        self.assertEqual(result.stale_bins, [1])

    def test_reads_jsonl_records(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "replay.jsonl"
            path.write_text('{"channels":[1,2],"t_ns":4000000}\n{"channels":[],"t_ns":8000000}\n')
            records = replay.read_replay_jsonl(path)
            self.assertEqual(records, [(4000000, [1, 2]), (8000000, [])])

    def test_rejects_non_monotonic_time(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "bad.jsonl"
            path.write_text('{"channels":[1],"t_ns":8000000}\n{"channels":[2],"t_ns":8000000}\n')
            with self.assertRaises(replay.ReplayError):
                replay.read_replay_jsonl(path)


if __name__ == "__main__":
    unittest.main(verbosity=2)
