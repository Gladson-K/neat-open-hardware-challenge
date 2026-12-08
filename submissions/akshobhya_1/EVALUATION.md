# Evaluation: Akshobhya

| | |
|---|---|
| team | Akshobhya |
| members | Yash Dubey |
| design | Recurrent SNN 96-256-2: ABC-searched neuron netlists, 7x32 one-hot row select |
| source | https://github.com/noahwithoutark22/neat-submission-akshobhya, commit `73fc299e365611bd81da5f418443667d7b5d80c3` |
| evaluated on | 2026-12-06 with challenge repository `v1.0-8-g281e432` |
| score (mean test R²) | 0.7259 |
| average power | 4.94 µW |
| cells | 250 867 |
| area of the die | 6.22 mm² at 22 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## The design in brief

Akshobhya builds on the baseline. It keeps its network, weights and architecture, and changes how three parts of the
circuit are built. Its outputs are those of the baseline, bit for bit, so it scores the same, 0.7259. It draws 17 %
less power than the baseline, on a smaller die. It sets no record. Two submissions that arrived before it set records,
GamAM-MLP of J.d'Arc and then SNN-FB of smallwave. After SNN-FB, a record needs a score of 0.772 or more, or the
record's score at 7.81 µW or less.

| | Akshobhya | baseline | SNN-FB of smallwave, the record |
|---|---|---|---|
| score R² | 0.7259 | 0.7259 | 0.7614 |
| average power | 4.94 µW | 5.99 µW | 8.69 µW |
| standard cells | 250 867 | 260 250 | 280 978 |
| area of the die | 6.22 mm² at 22 % | 7.13 mm² at 20 % | 8.30 mm² at 20 % |
| clock cycles per bin in the power window, mean of the sessions | 35 | 35 | 69 |
| network | the baseline's | spikes, recurrent weights | spikes and integers, recurrent weights |

### The network

The network is the baseline's: two recurrent networks of 128 spiking neurons, trained separately and added by one
read-out. The weights between the neurons serve the three sessions and are hardwired as logic. Each session loads its
bias row and its read-out weights. The team took the pipeline and its seeds from the baseline, as its README says.
Our retraining gave the same files, bit for bit.

Every output and its timing are the baseline's in all three sessions, in every simulation of our evaluation.

### The circuit

- **New neuron netlists.** Each neuron has one small datapath. It adds the weights, applies the leak and decides
  whether the neuron fires. In the baseline, the default script of the synthesis tool maps it onto 124 to 135 small
  cells. The team searched many synthesis recipes for a mapping of the same function that switches less, and scored
  each candidate by its power on signals recorded in the routed baseline. The chosen netlists have 108 to 111 cells.
  The team proved them equal to the neuron of the baseline.
- **Row codes of 7 × 32.** Two one-hot codes that reach every neuron select a row of weights. The baseline splits the
  224 rows of a network as 14 × 16. Akshobhya splits them as 7 × 32, which the team expected to switch fewer lines.
  The weight tables keep their 137 213 cells.
- **A utilisation of 22 %.** The team declared 22 % instead of 20 %. Together with the new netlists, this cut the
  delay cells that the flow adds for hold times from 3 583 in the baseline to 1 326.

### What helped and what it costs

By the team's own measurements, the new netlists saved about 12 % of the power, the row codes about 1 %, and the
utilisation about 4 % more. Our measurement confirms the total. On indy_20160630_01 the logic, the buffers and the
hold delay cells together draw 0.92 µW less than in the baseline. The flip-flops and the clock trees draw what they
drew before. The saving is about the same in the three sessions, 17 to 18 %.

The new netlists are a stored result. Their recipe includes a search with a time limit, so no script rebuilds them
exactly. The rules require only the trained numbers to come from the pipeline, and the netlists hold none. The
margin for hold times at the fast corner is smaller than in the baseline, but it is met.

Against the record, Akshobhya draws 43 % less power on a smaller die and works about half as many clock cycles per
bin. It scores 0.035 lower, because it keeps the network of the baseline.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training uses the training and validation blocks only: the pipeline is the baseline's, and our retraining on
  data without the test block gave the same files;
- the trained numbers are in `rtl/gen/` only, and one circuit serves the three sessions: the weights in the circuit
  and the image of each session are those of the baseline, and with an image of zeros the circuit gives no useful
  output;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog, and the
  three neuron netlists compute the neuron of the baseline for every possible input;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the flow kept every cell of the neuron netlists. It resized 193 of the 28 072, which does not change their function;
- the 472 clock gates are real gate cells, as in the baseline, and their enables are timed at all nine corners.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
