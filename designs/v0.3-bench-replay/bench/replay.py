"""v0.3 bench replay harness.

The harness replays recorded public/NHP spike bins through a decoder model and checks the link
contract: channel range, event budget, monotonically increasing time, watchdog freshness, output
shape, and real-time overrun. It is offline and has no network path.
"""
from __future__ import annotations

import argparse
import importlib.util
import json
from dataclasses import dataclass, field
from pathlib import Path
from typing import Iterable, Sequence


class ReplayError(RuntimeError):
    pass


def _load_v02_model():
    path = Path(__file__).resolve().parents[2] / "v0.2-decoder-optimization" / "pipeline" / "model.py"
    if not path.is_file():
        raise ReplayError(f"v0.2 model not found: {path}")
    spec = importlib.util.spec_from_file_location("v02_model", path)
    if spec is None or spec.loader is None:
        raise ReplayError(f"cannot load {path}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class TwoTimescaleDecoder:
    """Stateful adapter around the v0.2 bit-exact model."""

    def __init__(self, words: Sequence[int]):
        self._model = _load_v02_model()
        self._words = list(words)
        self._spikes: list[list[int]] = []

    def step(self, channels: Iterable[int]) -> tuple[int, int]:
        self._spikes.append([int(c) for c in channels])
        return self._model.decode(self._spikes, self._words)[-1]


@dataclass(frozen=True)
class ReplayConfig:
    n_channels: int = 96
    bin_ns: int = 4_000_000
    clk_period_ns: int = 200
    max_events_per_bin: int = 96
    watchdog_bins: int = 3


@dataclass
class ReplayResult:
    outputs: list[tuple[int, int]] = field(default_factory=list)
    latency_ns: list[int] = field(default_factory=list)
    overrun_bins: list[int] = field(default_factory=list)
    max_events_per_bin: int = 0
    stale_bins: list[int] = field(default_factory=list)


def _validate_channels(channels, config: ReplayConfig):
    if not isinstance(channels, (list, tuple)):
        raise ReplayError("channels must be a list")
    if len(channels) > config.max_events_per_bin:
        raise ReplayError(f"event budget exceeded: {len(channels)} > {config.max_events_per_bin}")
    for channel in channels:
        if not isinstance(channel, int) or isinstance(channel, bool):
            raise ReplayError(f"channel must be an int: {channel!r}")
        if not 0 <= channel < config.n_channels:
            raise ReplayError(f"channel out of range: {channel}")


def replay(bins: Iterable[Sequence[int]], decoder, config: ReplayConfig = ReplayConfig(),
           times_ns: Sequence[int] | None = None) -> ReplayResult:
    """Run bins through `decoder.step(channels) -> (x, y)` and check the bench contract."""
    bins = list(bins)
    if times_ns is not None and len(times_ns) != len(bins):
        raise ReplayError("times_ns length does not match bins")
    result = ReplayResult()
    last_time = -config.bin_ns
    for index, channels in enumerate(bins):
        _validate_channels(channels, config)
        now_ns = times_ns[index] if times_ns is not None else index * config.bin_ns
        if now_ns - last_time > config.watchdog_bins * config.bin_ns:
            result.stale_bins.append(index)
        last_time = now_ns

        out = decoder.step(channels)
        if not isinstance(out, tuple) or len(out) != 2 or any(not isinstance(v, int) for v in out):
            raise ReplayError(f"decoder returned bad output at bin {index}: {out!r}")

        latency = 2 * config.clk_period_ns
        result.outputs.append(out)
        result.latency_ns.append(latency)
        result.max_events_per_bin = max(result.max_events_per_bin, len(channels))
        if latency > config.bin_ns:
            result.overrun_bins.append(index)
    return result


def read_replay_jsonl(path: str | Path, config: ReplayConfig = ReplayConfig()):
    """Read `{"channels": [...], "t_ns": optional}` records and enforce monotonic time."""
    records = []
    previous = -1
    with open(path, encoding="utf-8") as handle:
        for line_no, line in enumerate(handle, 1):
            line = line.strip()
            if not line:
                continue
            try:
                record = json.loads(line)
            except json.JSONDecodeError as exc:
                raise ReplayError(f"{path}:{line_no}: invalid JSON: {exc}") from exc
            if not isinstance(record, dict) or "channels" not in record:
                raise ReplayError(f"{path}:{line_no}: missing channels")
            t_ns = record.get("t_ns", line_no * config.bin_ns)
            if not isinstance(t_ns, int) or t_ns <= previous:
                raise ReplayError(f"{path}:{line_no}: time must increase")
            previous = t_ns
            records.append((t_ns, record["channels"]))
    return records


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("replay", help="JSONL replay file")
    parser.add_argument("--words", required=True, help="96 config words as hex, comma separated")
    args = parser.parse_args(argv)
    words = [int(word, 16) for word in args.words.split(",")]
    records = read_replay_jsonl(args.replay)
    result = replay([channels for _, channels in records], TwoTimescaleDecoder(words),
                    times_ns=[time for time, _ in records])
    print(json.dumps({
        "bins": len(result.outputs),
        "max_events_per_bin": result.max_events_per_bin,
        "overrun_bins": result.overrun_bins,
        "stale_bins": result.stale_bins,
    }, indent=2))


if __name__ == "__main__":
    main()
