# Evaluation: KS^2

| | |
|---|---|
| team | KS^2 |
| design | recurrent SNN 96-256-2, spike-rate-penalised training, shared ROM row decoders |
| source | https://github.com/Krithik4/neat-ks2-decoder, commit `c73c9ae706eca5c37befe565fbc017bfe85a3405` |
| evaluated on | 2026-12-06 with challenge repository `v1.0-8-g281e432` |
| score (mean test R²) | 0.7372 |
| average power | 4.74 µW |
| cells | 232 978 |
| area of the die | 6.20 mm² at 20 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## The design in brief

KS^2 kept the network of the baseline and most of its circuit, and changed three things: the training, the
precision of the read-out and the way the ROM selects its rows. The entry is eligible. It scores 0.7372 at 4.74 µW,
which is 0.011 above the baseline with 21 % less power.

It is not a record. We judge records in the order of arrival, and two submissions that arrived before KS^2 set
records: GamAM-MLP of J.d'Arc, at 0.7447 and 6.37 µW, and then SNN-FB of smallwave, at 0.7614 and 8.69 µW. KS^2
draws 45 % less power than SNN-FB. But a power record also needs at least the score of the record, and 0.7372 is
below it.

| | KS^2 | baseline | SNN-FB of smallwave, the record |
|---|---|---|---|
| score R² | 0.7372 | 0.7259 | 0.7614 |
| average power | 4.74 µW | 5.99 µW | 8.69 µW |
| standard cells | 232 978 | 260 250 | 280 978 |
| area of the die | 6.20 mm² | 7.13 mm² | 8.30 mm² |
| clock cycles per bin in the power window, mean of the sessions | 30 | 35 | 69 |
| loaded for each session | 1.8 kB, the bias row and the read-out | the same | 2.0 kB, the bias row and the read-out |
| network | spikes, recurrent weights | the same | spikes and integers, recurrent weights |

### The network

As in the baseline, two recurrent networks of 128 spiking neurons are trained separately and summed by one read-out.
Their input and recurrent weights have 8 bits, serve the three sessions and are hardwired. Each session loads its own
bias row and read-out weights.

The team changed the training in two ways. It trains for 4500 steps instead of 1500. And it adds a penalty on the
hidden spikes: when a network fires more than 3 spikes per bin on average, the loss grows with the square of the
excess. Every spike costs work in the circuit.

The read-out also became more precise. Its leaky integrators carry 4 extra bits below the unit of a weight, so that
the rounding of the leak loses less. The read-out weights are rounded one at a time, and each rounding error is passed
on to the weights not yet rounded. Training and export take 15 minutes on one CPU thread. Our retraining gave the same
files, bit for bit.

### The circuit

The circuit is the baseline's, with two changes. The read-out integrators are 4 bits wider, which adds 24
flip-flops. And the ROM decodes its rows in a new way. In the baseline, the small ROM of each of the 256 neurons
decodes the selected row by itself, with one gate for each row it uses: 56 872 such gates in all. Here one decoder
serves 8 neighbouring neurons. The ROM needs 49 642 fewer gates. But each shared row line now drives about 32 gate
inputs, and the flow adds 47 198 buffers to drive them. In all, the layout has 27 272 fewer cells than the baseline.

### What helped and what it costs

The circuit spends one clock cycle on each hidden spike. With the same input, it works 4.6 to 6.7 cycles less per bin
than the baseline in the power window. That means about 45 % fewer hidden spikes. This is where most of the saving
comes from: the dynamic power falls by 23 to 27 % in the three sessions. By the team's own measurement on one session,
the shared decoders save a further 2.6 %. The leakage is a little higher than the baseline's: 0.74 µW against
0.71 µW.

The score rises by 0.012 and 0.029 in the first two sessions and falls by 0.006 in the third. The team chose its seeds
as the best of 50 pairs on the test block, as the rules allow. It also reports that its recipe beat the baseline's on
each of 15 other pairs of seeds, on the validation block and with the same read-out for both. By that measure, the
gain comes from the recipe, not from the seeds alone.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training uses the training and validation blocks only: our retraining on data without the test block gave the
  same files;
- the trained numbers are in `rtl/gen/` only, and one circuit serves the three sessions: the image of a session holds
  only its bias row and its read-out weights;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog. We also
  rebuilt the hardwired weights from both descriptions of the ROM, the library cells and the simulation model, and
  found them equal to the trained weights for every row;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the 472 clock gates are real gate cells, and their enables are timed at all nine corners.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
