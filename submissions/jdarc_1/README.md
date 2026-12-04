# GamAM-MLP

Event-driven intracortical hand-velocity decoder for the NEAT Open Hardware Challenge (`indy_20160622_01`, `indy_20160630_01`, `indy_20170131_02`).

## Model

The decoder separates session-specific neural alignment from a shared fixed nonlinear trunk:

- **Input projection**: Each session loads a 6-bit projection matrix $W_{\text{in}} \in \{-31,\dots,+31\}^{96 \times 20}$ through the configuration port, mapping spike events into 20 latent channels.
- **Temporal filterbank**: Each of the 20 channels passes through a 4-stage cascaded leaky Gamma filter ($k = 3, 4, 5, 6$) and a parallel slow low-pass stage ($k = 8$), producing 80 signed 8-bit features $[G_0, G_1, G_3, \text{LP}_8]$. Every stage uses remainder-carry leaky integration (`d = x - s + r; step = d >>> k; r' = d[k-1:0]; s' = sat(s + step)`) to avoid low-rate truncation drift.
- **Shared PoT3 MLP trunk**: A two-layer ReLU MLP ($80 \to 96 \to 48$) shared across all three sessions uses 3-bit power-of-two weights $\{-4, -2, -1, 0, +1, +2, +4\}$ (4.6 KiB total), so trunk MACs require only shifts and adds.
- **Multi-timescale readout and skip**: Per-session 8-bit readout weights drive three branches ($d_0$, leaky $L_3$ with $k=3$, leaky $L_5$ with $k=5$) plus a linear skip term $b$ from the 80 filterbank features, followed by a slow high-pass stage ($k = 11$). All layers, filters, and read-out constants have zero bias.

## Circuit (`rtl/neat_decoder.v`)

Because all linear pre-activations remain strictly within their signed integer ranges without saturation, the hardware maintains persistent accumulators and updates them incrementally using nonzero temporal deltas ($\Delta f[t]$, $\Delta h_1[t]$, $\Delta h_2[t]$). This produces bit-identical outputs to dense evaluation while reducing active MAC count by more than 3.5x.

- **Clocking**: 4 flip-flops (`en_q`, `tick_q`, `wr_en_q`, `wr_en_q2`) on root `clk`; 46 level-1 clock gates (`sky130_fd_sc_hd__dlclkp_1` under `NEAT_SYNTH`) gate the configuration banks, event frontend, filterbank stages, trunk layers, hidden-state updates, readout MACs, and output filter. No SRAM22 macros or latches are used.
- **Configuration storage**: 496 words across 32 edge-triggered flip-flop banks (384 x 30-bit $W_{\text{in}}$, 72 x 32-bit readout, 40 x 32-bit skip) written via a 512-bit staging register on `wr_clk`.
- **Event frontend (`ev_clk`)**: Accumulates 20 signed 18-bit sums in 1 cycle per event while holding the previous channel index on the `win_mem` mux, and snapshots on `tick`.
- **Filterbank (`fclk_s[0..4]`)**: 20 local `neat_fch` units update one filter stage per cycle (5 cycles/bin total, 1 clock pulse/bin per register) and emit 9-bit deltas `df[0..79]` with nonzero mask `df_nz`.
- **Delta-event trunk (`mac_clk_l1`, `mac_clk_l2`, `hreg1_clk`, `hreg2_clk`)**: 96 L1 and 48 L2 `(* keep_hierarchy *)` neurons register their local 3-bit PoT3 ROM codes (`code_r`) before one-hot shift-add accumulation into persistent 16-bit accumulators. Deltas are broadcast in sign-magnitude form `(d_sign, d_mag[7:0])`.
- **Readout and output filter (`ro_clk`, `out_clk`)**: 6 shared registered-input 9x8 multipliers update persistent `d0`, `d3`, `d5` over nonzero `dh2`, with the linear skip update (`b_x`, `b_y`) folded into `ST_L1_RUN`. A single `ST_OUT` cycle updates `L3`, `L5`, `L_HP` and outputs `sat24(tot - l_hp)`.

`rtl/neat_clkgate.v` is adapted from the challenge starter/baseline clock-gate behavioral model (`NEAT_SYNTH` convention). All model, training, and decoder RTL files are original.

## Pipeline (`pipeline/`)

```bash
pipeline/run_pipeline.sh train <data_dir>
pipeline/run_pipeline.sh generate <session>
```

Training runs offline on a single CPU thread (`OMP_NUM_THREADS=1`, AVX2 ISA pinned, PyTorch deterministic mode) and completes all three sessions in ~5 minutes.

## Measured Results (Sky130A, 200 ns clock, 20% utilisation)

| Session | Test R² (x / y) | Power (µW, 5000 bins) | Leakage (µW) | Energy/bin (nJ) | Cycles/bin | Max latency (µs) |
|---|---:|---:|---:|---:|---:|---:|
| `indy_20160622_01` | 0.8044 (0.812 / 0.796) | 7.087 | 0.675 | 28.348 | 90.1 | 21.4 |
| `indy_20160630_01` | 0.6585 (0.572 / 0.745) | 5.974 | 0.675 | 23.896 | 72.3 | 22.0 |
| `indy_20170131_02` | 0.7712 (0.773 / 0.770) | 6.055 | 0.676 | 24.219 | 71.6 | 21.6 |
| **Mean** | **0.7447** | **6.372** | **0.675** | **25.488** | **78.0** | **21.7** |

Layout: 180,754 standard cells (1.711 mm² cell area, 5.96 mm² die area), 0 DRC errors, 9-corner STA clean (worst setup +116.95 ns, worst hold +0.02 ns), 0 SDF errors, bit-exact match across RTL, synthesis view, and post-route gate-level simulation.
