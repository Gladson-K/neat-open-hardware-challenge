# v0.2 decoder optimization design

This branch adds a two-timescale event-driven linear decoder. It is a new, testable circuit design,
not a claim that the challenge record is beaten; that needs training on the challenge data and a
full place-and-route/power run.

## What is different

The starter has one leaky integrator per axis. This design has a fast and a slow integrator per axis,
with independent signed 8-bit weights for each channel and axis. One config word per channel packs:

| Bits | Meaning |
|---|---|
| 7:0 | fast x weight |
| 15:8 | fast y weight |
| 23:16 | slow x weight |
| 31:24 | slow y weight |

On tick:

```text
fast = fast - (fast >>> 2) + fast_acc
slow = slow - (slow >>> 6) + slow_acc
out  = fast + slow
```

The host still applies the session affine from `submission.json`.

## Test

```bash
PATH="$PATH" python3 -m unittest discover -s designs/v0.2-decoder-optimization/tests -p 'test_*.py' -v
```

The model tests need only Python. The RTL test uses Icarus Verilog and the repository testbench; it
generates a deterministic config/stream, simulates, and compares every output against the Python
model. If Icarus is absent, the RTL test is skipped.

## Evidence boundary

This branch evidences bit-exact model/RTL behaviour and interface compatibility. It does not evidence
R², power, area, or timing. Those require `data/download.sh`, the pinned toolchain, and the full flow.
