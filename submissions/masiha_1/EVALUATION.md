# Evaluation: MASIHA

| | |
|---|---|
| team | MASIHA |
| design | sparse recurrent SNN 96-288-2, coarse weights, one clock gate per neuron |
| source | https://github.com/aminyld/MASIHA, commit `c5b35c09d9e928a38f1308e232e0fb653360b680` |
| evaluated on | 2026-12-05 with challenge repository `v1.0-5-g3ea5c4c` |
| score (mean test R²) | 0.7383 |
| average power | 3.61 µW |
| cells | 162 388 |
| area of the die | 5.81 mm² at 20 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## The design in brief

MASIHA builds on the baseline and keeps its kind of network: recurrent spiking neurons whose weights are hardwired as
logic. It scores 0.7383, which is 0.006 below the current record of J.d'Arc, at 3.61 µW. It draws the least power of all
entries on the leaderboard so far. It sets no record: after J.d'Arc's record, a record needs a score of 0.755 or more,
or the record's score at 5.73 µW or less.

| | MASIHA | GamAM-MLP, the record |
|---|---|---|
| score R² | 0.7383 | 0.7447 |
| average power | 3.61 µW | 6.37 µW |
| standard cells | 162 388 | 180 754 |
| area of the die | 5.81 mm² | 5.96 mm² |
| clock cycles per bin in the power window, mean of the sessions | 36 | 78 |
| loaded for each session | 2.9 kB, the bias row and the read-out | 1.9 kB, mostly the input projection |
| network | spikes, recurrent weights, three quarters of them zero | integers, no recurrent weights |

### The network

The decoder has three recurrent networks of 96 spiking neurons. Each network feeds back only into itself and is
trained alone, for 3000 steps, twice as long as in the baseline. As in the baseline, one read-out adds the three
networks: three leaky integrators per axis and a slow high-pass.

The hidden weights serve the three sessions and are multiples of 16. The training sets the smallest of them to zero, and
their share grows until three quarters of every matrix are zero. The weights that remain take four sizes with either
sign: 80, 96, 112 and 127. The last stands for 128, which does not fit in the 8 bits of a weight. Only 13 824 weights
are not zero, against 56 872 in the baseline.

Each session loads its own bias row and read-out weights. The read-out weights have 12 bits instead of 8 and are
fitted to the exact integer model of the circuit. The team chose its seeds, the share of zeros and the number of
training steps by their test scores, as the rules allow for every team. Our retraining gave the same files, bit for
bit, in 9 minutes on one CPU thread.

### The circuit

- **Small weight tables.** As in the baseline, each neuron has a small table of its weights, built from logic cells.
  A weight of zero needs no cell. The tables shrink from 137 213 cells in the baseline to 31 233.
- **One clock gate per neuron.** The baseline clocks all neurons of a network for every weight row. Here each neuron
  has its own clock gate. The gate stays closed when the neuron's weight in the row is zero, when its bias is zero,
  and in the leak step when the leak cannot change the neuron. So an event clocks about a quarter of the neurons.
- **The words of a session in flip-flops.** The bias row and the read-out weights of a session sit in 23 040
  flip-flops, loaded as 936 words. There is no memory block.

### What helped and what it costs

The sparse weights and the gates per neuron work together. With dense weights nearly every neuron would have a weight
in every row, and a gate per neuron would only add load to the clock. With three quarters of the weights zero, the
tables shrink to a quarter and most neurons stay still. Against the baseline the power falls by 40 %.

The zeros cost accuracy: in the team's own tests on one pair of networks, the coarse grid costs 0.006 and the zeros
another 0.006. The third network, the longer training and the wider read-out win this back, and the score ends 0.012
above that of the baseline.

The wider read-out and the larger network need 23 040 flip-flops, against 14 336 in the baseline, and flip-flops leak
all the time. The smaller tables save more than this costs: the leakage is 0.65 µW, 18 % of the power, against
0.71 µW in the baseline.

Against the record, MASIHA draws 43 % less power on a slightly smaller die and works fewer than half as many clock
cycles per bin. It scores 0.006 lower. The difference comes from the first session, 0.779 against 0.804. In the second
session MASIHA scores higher, 0.665 against 0.659, and in the third the two are close.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training uses the training and validation blocks only: our retraining on data without the test block gave the
  same files;
- the trained numbers are in `rtl/gen/` only, and one circuit serves the three sessions: the read-out of every session
  uses neurons of all three networks, and with an image of zeros the circuit gives no useful output;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the 1 249 clock gates are real gate cells, and their enables are timed at all nine corners.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
