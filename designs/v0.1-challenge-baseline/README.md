# v0.1 challenge baseline design

This stage is the existing simulation-only challenge entry. It has no new hardware beyond the
repository's starter and baseline designs.

## Design

- input: 96 spike channels, one bit per channel per 4 ms bin;
- output: two 32-bit signed accumulator values, mapped by a session affine to finger velocity;
- candidates: `submission_template/` (linear), `submissions/alternative_baseline/` (SRAM SNN),
  `submissions/baseline/` (recurrent SNN record).

## Test

```bash
tests/run.sh
```

The contract test checks the roadmap docs, submission schema, required files, module name, and all
interface ports for the three existing designs. It does not claim accuracy or power; those require
the challenge data and toolchain.
