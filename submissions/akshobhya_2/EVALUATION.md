# Evaluation: Akshobhya

| | |
|---|---|
| team | Akshobhya |
| members | Yash Dubey |
| design | SNN-FB, lower power: 3x80 recurrent SNN + filter-bank PoT net, rebuilt netlists |
| source | https://github.com/noahwithoutark22/neat-snnfb-lowpower-akshobhya, commit `64db8d9fa324dc082506ce8ba53dcbb13a9bb921` |
| evaluated on | 2026-12-07 with challenge repository `v1.0-8-g281e432` |
| score (mean test R²) | 0.7614 |
| average power | 7.56 µW |
| cells | 271 693 |
| area of the die | 7.15 mm² at 22 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## How this design set the record

With its second entry, submitted on 6 December 2026, Akshobhya set a power record. The entry is SNN-FB, the record of
smallwave, with two blocks of its circuit built again. The network, the weights and the read-out are smallwave's and
unchanged. Every output is the same as that of SNN-FB, so the score is the same to the last digit. The circuit draws
13 % less power, and a power record needs 10 % less.

| | SNN-FB, lower power | SNN-FB, the record before it |
|---|---|---|
| score R² | 0.7614 | 0.7614 |
| average power | 7.56 µW | 8.69 µW |
| standard cells | 271 693 | 280 978 |
| area of the die | 7.15 mm² at 22 % utilisation | 8.30 mm² at 20 % utilisation |
| clock cycles per bin in the power window, mean of the sessions | 69 | 69 |
| loaded for each session | 2.0 kB, the bias row and the read-out | the same |
| adders of the neurons | netlists chosen for low power | the baseline's netlists and a synthesised adder |

### The network

The network is SNN-FB's. Three recurrent networks of 80 spiking neurons and a filter-bank network see the same input
events. The filter-bank network smooths the input with leaky filters at several time scales and passes it through two
small layers whose weights are powers of two. One integer read-out, loaded for each session, adds the outputs of both
parts. The training is SNN-FB's too and uses the training and validation blocks only. Our retraining gave the same
files, bit for bit, in 27 minutes on one CPU thread.

The entry takes `pipeline/`, `rtl/gen/`, `rtl/neat_decoder.v` and `rtl/neat_clkgate.v` from SNN-FB without change. It
changes `rtl/neat_neuron.v` and `rtl/hyb_fb.v`, and it adds three files to `pipeline/cells/`.

### The circuit

The rest of the circuit is SNN-FB's, with its weights hardwired as logic and its 536 clock gates. The team changed
three things.

- **The adders of the spiking neurons.** Each of the 240 spiking neurons has one adder for its weights, its leak and
  its threshold. As in the baseline, SNN-FB builds it from a netlist of library cells placed directly in the Verilog,
  with 124 to 135 cells. This entry uses netlists of 108 to 111 cells. The team found them for its first entry by a
  search over synthesis scripts, and kept the ones that switch least.
- **The adders of the filter-bank neurons.** Each of the 144 neurons of the filter-bank network adds a shifted change to
  a sum of 16 bits. In SNN-FB the synthesis built this adder from 127 cells. Here it is a netlist of 118 cells, found in
  the same way and placed in the Verilog.
- **Utilisation.** The cells are placed at 22 % instead of 20 %, and the die shrinks from 8.30 to 7.15 mm².

### What helped and what it costs

Most of the gain comes from the two netlists. Averaged over the three sessions, the adders of the spiking neurons draw
0.43 µW less than in SNN-FB, a third of their power. The neurons of the filter-bank network, adders and registers
together, draw 0.33 µW less, about a sixth of their power. These two blocks save almost 9 % of the power of SNN-FB.

The other 4 % come from fewer buffers on the wires and from clock trees that draw less on the smaller die. Both the
netlists and the higher utilisation cause them, and our two layouts cannot tell them apart. The timing repair added
more delay cells for hold than in SNN-FB, but they cost only 0.03 µW.

The change costs nothing in accuracy or in time: the circuit takes the same clock cycles per bin as SNN-FB. The
netlists are stored in the Verilog. The search that found them has a time limit, so a new run need not give the same
netlists, and no script of the entry rebuilds them. The rules require only the trained numbers to come from the
pipeline, and the netlists hold none, as in the team's first entry.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the circuit gives the outputs of SNN-FB, bin for bin and at the same times, in every run: the Verilog and the
  synthesis view on the whole test blocks, the empty stream, the image of zeros and the routed circuit;
- both netlists compute the code that the simulator reads, for every possible input of each;
- the training uses the training and validation blocks only: our retraining on data without the test block gave the
  same files;
- the trained numbers are in `rtl/gen/` only, and with an image of zeros the circuit gives no useful output;
- the synthesis kept every cell of the netlists, and the layout changed fewer than 1 % of them, to cells of the same
  function;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the 536 clock gates are real gate cells, and their enables are timed at all nine corners.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
