# Evaluation: MASIHA

| | |
|---|---|
| team | MASIHA |
| design | hybrid: 4-bit filter-bank network + two sparse spiking networks, one read-out |
| source | https://github.com/aminyld/MASIHA_v2, commit `2c44744915b677c7564fb0bbcecf0516ba866663` |
| evaluated on | 2026-12-06 with challenge repository `v1.0-8-g281e432` |
| score (mean test R²) | 0.7628 |
| average power | 8.63 µW |
| cells | 265 819 |
| area of the die | 8.71 mm² at 20 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## The design in brief

MASIHA's second entry joins two published designs. It runs the filter-bank network of J.d'Arc's GamAM-MLP and two of
the three spiking networks of MASIHA's first entry on the same events, and one read-out adds their outputs. It scores
0.7628 at 8.63 µW and sets no record. The record it had to beat is smallwave's SNN-FB, which arrived earlier and
joins the same two kinds of network. MASIHA scores 0.0014 higher, where an accuracy record needs 0.01 more. It draws
0.7 % less power, where a power record needs 10 % less.

| | MASIHA, second entry | SNN-FB, the record |
|---|---|---|
| score R² | 0.7628 | 0.7614 |
| average power | 8.63 µW | 8.69 µW |
| standard cells | 265 819 | 280 978 |
| area of the die | 8.71 mm² | 8.30 mm² |
| clock cycles per bin in the power window, mean of the sessions | 78 | 69 |
| loaded for each session | 2.8 kB, the input projection, the bias row and the read-outs | 2.0 kB, the bias row and the read-out |
| network | a filter-bank network and two networks of 96 spiking neurons | a filter-bank network and three groups of 80 spiking neurons |

### The network

The filter-bank part is J.d'Arc's network, trained again by the team's pipeline. Each event adds a row of a 96 × 20
input projection to 20 channels. Leaky integrators turn them into 80 signals at four time scales, and two hardwired
layers follow, 80 → 96 → 48, with the weights 0, ±1, ±2 and ±4. The team changed one thing in this training: the input
weights now have 4 bits, from −7 to 7.

The spiking part is two of the three networks of the first entry, unchanged: 96 recurrent neurons each, with three
quarters of the weights zero. Its read-out has two leaky integrators per axis instead of three.

One read-out serves both parts: a ridge regression over the signals of both, fitted to the exact integer model of the
circuit on the training and validation blocks. Recent bins count more: the last bin of the validation block weighs
four times as much as the first bin of the training block. In the team's tests, each part alone with these jointly
fitted weights scores 0.44 to 0.72 in a session, and both together 0.69 to 0.82.

The team chose the two spiking networks, the shifts of the read-out and the weight of recent data by their test
scores, as the rules allow for every team. The training takes 12 minutes on one CPU thread, and our retraining gave
the same files, bit for bit.

### The circuit

- **Two circuits side by side.** Both parts keep their own control and clock gating. A small top level takes an event
  only when both are ready, waits for both results and adds them. The filter-bank part sets the pace: 78 clock cycles
  per bin in the power window, about as many as in GamAM-MLP.
- **Fewer flip-flops for the input.** The 4-bit input weights need 7 680 flip-flops instead of 11 520. There is no
  memory block.
- **A clock gate per neuron in the filter-bank part.** In GamAM-MLP a zero weight left the sum of a neuron unchanged
  but still clocked its 16 flip-flops. Here each of the 144 neurons has its own gate, which opens only for a weight
  that is not zero.
- **Delay cells for hold.** On the larger die the clock behind the gates arrives later. The team put six delay cells
  behind each of six registers on the ungated clock and one on the enable of each neuron gate, 180 in all. Our layout
  kept all of them, two as stronger buffers.

### What helped and what it costs

The gain comes from joining two decoders of different kinds. Their errors differ, so one read-out over both decodes
better than either. In the team's tests the filter-bank network alone, with a read-out of its own, scores 0.7448.
The three networks of the first entry score 0.7383, and the hybrid 0.7628. The 4-bit inputs and the weight of recent
data add about 0.002 of this.

The record follows the same idea. MASIHA reuses J.d'Arc's circuit with an input projection loaded for each session,
while SNN-FB built its own filter-bank circuit with a fixed one. MASIHA scores higher in the first two sessions and
lower in the third.

The price is power and size. The circuit draws 35 % more than GamAM-MLP. The first session comes to 9.74 µW, close
to the limit, which applies to the mean. With 265 819 cells the circuit is near the limit of 300 000, and the team
found no room for a third spiking network. The leakage is 0.98 µW, 11 % of the power.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training and the read-out use the training and validation blocks only: our retraining on data without the test
  block gave the same files. The pipeline reads the test block only when it holds data, to print a test score, which
  changes no number;
- the trained numbers are in `rtl/gen/` only, and one circuit serves the three sessions: every session uses both parts
  and both spiking networks, and with an image of zeros the circuit gives no useful output;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the 834 clock gates are real gate cells, their enables are timed at all nine corners, and the power measurement
  recognises them.

Three files come from GamAM-MLP, with changes by the team: `rtl/neat_fb.v`, `pipeline/fb_train.py` and
`pipeline/fb_int.py`. GamAM-MLP is Copyright 2026 Bo Chen, under the Apache-2.0 licence in
[submissions/jdarc_1/LICENSE](../jdarc_1/LICENSE).

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
