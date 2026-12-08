# SNN-FB, lower power: 3x80 recurrent SNN + filter-bank PoT net, rebuilt netlists

*Submission for the NEAT Open Hardware Challenge, team Akshobhya*

This entry is **smallwave's SNN-FB** (Apache-2.0, commit `346d5d8`) with two blocks of its circuit built differently, so
that they switch less. The network, the training, the weights, the read-out and the architecture are theirs and
untouched. Every output is bit-identical to SNN-FB's on all three full test blocks, so the score is SNN-FB's. We make no
accuracy claim.

| | SNN-FB (unmodified, our measurement) | this entry |
|---|---|---|
| score (mean test R²) | 0.7614 (smallwave's README; reproduced: 0.804 / 0.684 / 0.797) | the same, output for output |
| average power, mean of 3 sessions | 8.687 µW at 20 % | **7.558 µW** at 22 % (-13.0 %) |
| standard cells | 280 977 | 271 643 |
| die | 8.30 mm² | 7.15 mm² |

SNN-FB's README gives no power figure; the left column is our measurement of its files with the challenge's flow. The
numbers are ours, not the organisers'.

## 1. Results

Power of the routed circuit over the first 5000 test bins of each session (`flow/measure.sh`), 200 ns clock:

| session | SNN-FB at 20 % | this entry at 22 % | change |
|---|---|---|---|
| indy_20160622_01 | 10.298 µW | 8.934 µW | -13.2 % |
| indy_20160630_01 | 7.804 µW | 6.795 µW | -12.9 % |
| indy_20170131_02 | 7.958 µW | 6.946 µW | -12.7 % |
| **mean** | **8.687 µW** | **7.558 µW** | **-13.0 %** |

Every run met real time with 0 overruns and 0 SDF errors. The raw records are in `evaluation/data/`.

## 2. What was taken, what changed

**Taken from SNN-FB, unchanged:** `rtl/neat_decoder.v`, `rtl/neat_clkgate.v`, `rtl/gen/`, `pipeline/` (except the three
files added to `pipeline/cells/`, named below) and the structure of `rtl/hyb_fb.v`. The files in `rtl/gen/` and every
file of `pipeline/` that existed before are byte-identical to SNN-FB's. SNN-FB itself builds on the NEAT baseline and on
J.d'Arc's GamAM-MLP (both Apache-2.0); its README is kept in [`docs/SNN-FB_README.md`](docs/SNN-FB_README.md).

**Changed, three things, all in how the circuit is built:**

1. **Spiking-neuron datapath** (`rtl/neat_neuron.v`, `pipeline/cells/LOWPOWER.abc`). Under `NEAT_SYNTH` the datapath of
   the 240 spiking neurons is a netlist of 108, 110 and 111 drive-1 cells (leak shifts 4, 5, 6) instead of the
   baseline's 135, 128 and 124, with the same function. These are the netlists of our earlier entry to this challenge.
2. **Adder of the filter-bank neurons** (`rtl/hyb_fb.v`, new module `hyb_pnrn_cone`, used by `hyb_pnrn`;
   `pipeline/cells/LOWPOWER_CONE.abc`). The adder of the 144 persistent neurons is a combinational module that is a
   netlist of 118 drive-1 cells under `NEAT_SYNTH` and the original code otherwise. The register and everything around it
   are SNN-FB's.
3. **Declared utilisation 22 %** instead of 20 % (`submission.json`).

Both netlists are static files of `rtl/`; the recipes contain a time-limited search, so the netlists, not the recipes,
are the artefacts. The pipeline's generated files do not contain them.

## 3. Verification

- `evaluate/subm.py --check`: valid.
- The full test blocks simulated from the RTL give the outputs of unmodified SNN-FB bin for bin on all three sessions
  (132 745, 107 444 and 52 116 bins identical).
- The gate-level simulation with SDF of our routed layout gives the same outputs on the first 5000 bins of each session.
- Both netlists are SAT-proved equal to the code that simulation reads (`pipeline/cells/prove.sh`,
  `pipeline/cells/prove_cone.sh`).
- `pipeline/` and `rtl/gen/` are SNN-FB's. We ran its pipeline on our machine (29 minutes, one thread) in a copy of the
  unmodified SNN-FB and the regenerated `rtl/gen/` is identical to the shipped one.
- Setup and hold are met at all nine corners in our layout.
- Not run: `evaluate/evaluate.sh`, `evaluate/regenerate.sh` on this folder, and the full test blocks as the synthesis
  view (the first 200 bins of indy_20160630_01 were).

## 4. Reproducing the checks

From the root of the challenge repository, after `source env/env.sh`, with this repository copied to `mysub/`:

    "$NEAT_PYTHON" evaluate/subm.py --check mysub
    mysub/pipeline/cells/prove.sh work/cells_prove
    mysub/pipeline/cells/prove_cone.sh work/cells_prove
    flow/harden.sh mysub indy_20160630_01 work/h630 && flow/measure.sh mysub indy_20160630_01 work/h630/runs/accepted work/m630

## 5. Credits and licence

- **smallwave**: SNN-FB, the network, weights, training pipeline, read-out fit and architecture (Apache-2.0).
- **J.d'Arc**: the filter-bank idea and the delta-update circuit style of the filter-bank part, through SNN-FB
  (GamAM-MLP, Apache-2.0).
- **The NEAT baseline** (Apache-2.0): the architecture of the spiking part and the evaluation flow.
- Ours: the netlists in section 2, their proofs, the utilisation choice and the measurements.
- Tools: LibreLane 3.0.16, OpenSTA, Icarus Verilog and the SkyWater sky130 PDK.
- Licence: Apache-2.0, as SNN-FB (see `LICENSE`).
