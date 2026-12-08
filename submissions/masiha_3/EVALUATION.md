# Evaluation: MASIHA

| | |
|---|---|
| team | MASIHA |
| design | hybrid: filter-bank network with a dead-band on a lean circuit + 2 sparse SNNs |
| source | https://github.com/aminyld/MASIHA, commit `0829bdd2f2ba544d4d19cb6a7d2c856648a9ce3d` |
| evaluated on | 2026-12-07 with challenge repository `v1.0-8-g281e432` |
| score (mean test R²) | 0.7625 |
| average power | 5.20 µW |
| cells | 243 892 |
| area of the die | 7.88 mm² at 20 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## How this design set the record

With its third entry, submitted on 7 December 2026, MASIHA set a power record. Like the team's second entry, it joins
a filter-bank network and two spiking networks, but it runs the filter-bank network on a leaner circuit. It scores
just above the record of Akshobhya's "SNN-FB, lower power" and draws 31 % less power, where a power record needs
10 % less.

| | MASIHA, third entry | SNN-FB, lower power, the record before it | MASIHA, second entry |
|---|---|---|---|
| score R² | 0.7625 | 0.7614 | 0.7628 |
| average power | 5.20 µW | 7.56 µW | 8.63 µW |
| standard cells | 243 892 | 271 693 | 265 819 |
| area of the die | 7.88 mm² at 20 % utilisation | 7.15 mm² at 22 % utilisation | 8.71 mm² at 20 % utilisation |
| clock cycles per bin in the power window, mean of the sessions | 53 | 69 | 78 |
| loaded for each session | 2.6 kB: input weights, bias row, read-outs | 2.0 kB: bias row, read-out | 2.8 kB: the same parts |

### The network

The network is that of the second entry. The filter-bank part is J.d'Arc's GamAM-MLP with input weights of 4 bits. A
96 × 20 input matrix, loaded for each session, feeds leaky filters at four time scales. Two hardwired layers follow,
80 → 96 → 48, with the weights 0, ±1, ±2 and ±4. The spiking part is two networks of 96 recurrent neurons from the
team's first entry.

One read-out adds both parts. A ridge regression fits it to the exact integer model of the circuit on the training
and validation blocks. Only this read-out is new. The team chose its settings and the dead-band by test scores, as
the rules allow for every team. Our retraining gave the same files, bit for bit, and our score equals that of the
team's integer model in every session.

### The circuit

- **The filter-bank circuit of SNN-FB** replaces J.d'Arc's. It updates the filter chain in one clock cycle per bin,
  then passes on only the signals that changed. Its 144 neurons use the adder netlist of 118 cells from Akshobhya's
  "SNN-FB, lower power".
- **Input weights loaded per session.** SNN-FB fixes its input weights in logic. Here they sit in 7 680 flip-flops,
  written at the start of a session, so that the team's network, with one input matrix per session, runs on this
  circuit.
- **A dead-band.** A signal of the two fastest filter stages goes to the first layer only when it has moved two steps
  from the value that the layer holds. By the team's count, the layer then takes 4 to 6 signals per bin instead of
  13 to 16. Nothing in this rule counts bins or time.
- **The spiking part** keeps one clock gate per neuron.

### What helped and what it costs

Against the second entry, the circuit works a third fewer clock cycles per bin and draws 40 % less power. The team
compared the synthesised netlists of its versions, which we did not repeat. By its numbers, the circuit of SNN-FB
with the team's input stage cut the dynamic energy per bin by 23 %. With Akshobhya's adder netlist the cut was 28 %,
and with the dead-band 43 %, at a cost of 0.0001 in R².

The team explains the gain over the record by joining two lean halves: the filter-bank circuit of SNN-FB and its own
sparse spiking networks. We did not split the power by part. The score is 0.0011 above the record's. It is 0.014
higher in the first session and 0.013 lower in the third.

The timing repair added 20 019 delay cells for hold, 8 % of all cells. They draw about 0.24 µW. The leakage is
0.90 µW, 17 % of the power.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training and the read-out use the training and validation blocks only, and our retraining on data without the
  test block gave the same files. The pipeline reads the test block only to report a score, when the block holds
  data;
- the trained numbers are in `rtl/gen/` only, and one circuit serves the three sessions: every session uses both
  parts, and with an image of zeros the circuit gives no useful output;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog, and the
  adder netlist computes the code that the simulator reads, for every possible input;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the layout kept every cell of the adder netlists, one of the 16 992 resized, and the team's own delay cells for
  hold, 24 behind the registers on the ungated clock and 2 688 at the membranes, one of the 24 as a buffer;
- the 666 clock gates are real gate cells, their enables are timed at all nine corners, and the power measurement
  recognises them.

### Where the parts come from

From smallwave's SNN-FB the entry takes the filter-bank circuit in `rtl/neat_fb.v`, its integer model in
`pipeline/fbs_int.py` and the style of its weight tables in `pipeline/hybrid_gen.py`. From Akshobhya's "SNN-FB, lower
power" it takes the adder netlist in `rtl/neat_fb.v`, and from J.d'Arc's GamAM-MLP the training in
`pipeline/fb_train.py`, with changes. GamAM-MLP is Copyright 2026 Bo Chen, under the Apache-2.0 licence in
[submissions/jdarc_1/LICENSE](../jdarc_1/LICENSE). The spiking part comes from our baseline through the team's first
entry.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
