# Evaluation: smallwave

| | |
|---|---|
| team | smallwave |
| design | SNN-3x80: recurrent SNN 96-240-2, three networks of 80, weights x8 |
| source | https://github.com/joeldanphilip/neat-submission, commit `a119420929f1b074275f77764edafeeb4002406c` |
| evaluated on | 2026-12-04 with challenge repository `v1.0-3-g88f3e20` |
| score (mean test R²) | 0.7309 |
| average power | 4.46 µW |
| cells | 181 432 |
| area of the die | 5.28 mm² at 20 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## The design in brief

SNN-3x80 is the spiking decoder of the baseline in a new size, with coarser hidden weights. It scores 0.7309, 0.014
below the record of J.d'Arc, and draws 4.46 µW, 30 % less than the record. A record with less power must also reach
the record's score, so this entry sets no record. Against the baseline, it scores 0.005 higher with 26 % less power.

| | SNN-3x80 | GamAM-MLP, the record |
|---|---|---|
| score R² | 0.7309 | 0.7447 |
| average power | 4.46 µW | 6.37 µW |
| standard cells | 181 432 | 180 754 |
| area of the die | 5.28 mm² | 5.96 mm² |
| clock cycles per bin in the power window, mean of the sessions | 38 | 78 |
| loaded for each session | 1.7 kB, the bias row and the read-out | 1.9 kB, mostly the input projection |
| network | spikes, recurrent weights | integers, no recurrent weights |

### The network

The network has the form of the baseline. Its 240 leaky integrate-and-fire neurons make up three independent
networks of 80, and each network feeds back only into itself. Each event of an electrode adds one row of input
weights to the membranes, and each spike adds one row of recurrent weights to its own network.

The input and recurrent weights serve the three sessions and are hardwired. After the training they are rounded to
multiples of 8, from -120 to 120. So they take 31 values, and the three lowest bits of every weight are zero. Each
session loads its own bias row and read-out, as in the baseline.

The training is that of the baseline with a few changes. It trains three networks of 80 instead of two of 128, on the
three sessions together, for 3000 steps instead of 1500 and on chunks of 512 bins instead of 256. The fit of the
read-out tries 7 ranges for its 8-bit weights, for each session and axis, and keeps the one that fits the training
data best. The team chose its seeds by the test score, as the rules allow. Our retraining took 13 minutes on one CPU
thread and gave the same files, bit for bit.

### The circuit

- **The Verilog of the baseline.** The code of the baseline generates the circuit for 240 neurons in three groups.
  The team changed only the decoder of the configuration address, which is one bit wider and accepts the same
  addresses.
- **Smaller ROMs.** Each neuron has its own small ROM of drive-1 cells, with one gate for each non-zero weight and one
  tree of gates for each bit. The three lowest bits are always zero and need no gates, and a ROM has 176 rows instead
  of 224. The circuit has 30 % fewer cells than the baseline, and 87 % of the cells saved are gates of the ROMs.
- **Clock gating** follows the baseline: 445 clock gates, 420 of them one for each configuration word.
- **No memory block.** A session loads 420 words of 32 bits into flip-flops.

### What helped and what it costs

The smaller circuit leaks 0.53 µW, against 0.71 µW for the baseline, and spends 17.8 nJ per bin, against 23.9 nJ.
Each clock cycle costs about a third less energy.

The score is 0.005 above that of the baseline, within the spread between seeds of one recipe. The team did not report
a test of each change alone, so we cannot say what each one gave.

The circuit works a little longer per bin. In the integer model over the training and validation blocks, the network
makes about 27 % more spikes per bin than that of the baseline, and each spike takes one clock cycle. So the circuit
works 38 cycles per bin in the power window, against 35 for the baseline.

Compared with the record, SNN-3x80 needs half the clock cycles and 30 % less power, but it decodes less accurately,
mostly on the first session. Like the baseline, it adapts only its bias row and its read-out to a session, while
GamAM-MLP also adapts its input.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training uses the training and validation blocks only: our retraining on data without the test block gave the
  same files;
- the trained numbers are in `rtl/gen/` only. The Verilog outside it is that of the baseline, apart from the address
  decoder;
- one circuit serves the three sessions: the hardwired weights are the same for all three, and the read-out of every
  session uses all three networks, each with 23 to 46 % of its weight;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog;
- the power window is not quieter than the rest of the test block. It is slightly busier, with 38 cycles per bin
  against 36;
- the 445 clock gates are real gate cells, and their enables are timed at all nine corners.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
