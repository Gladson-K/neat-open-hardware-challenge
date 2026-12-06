# Evaluation: smallwave

| | |
|---|---|
| team | smallwave |
| design | SNN-FB: 3x80 recurrent SNN + filter-bank PoT net, joint integer read-out |
| source | https://github.com/joeldanphilip/neat-submission, commit `346d5d8cbf0ebd22da6f0d815fb40355822236c1` |
| evaluated on | 2026-12-06 with challenge repository `v1.0-8-g281e432` |
| score (mean test R²) | 0.7614 |
| average power | 8.69 µW |
| cells | 280 978 |
| area of the die | 8.30 mm² at 20 % utilisation |
| eligible | yes |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

## How this design set the record

On 6 December 2026 smallwave set a new record with SNN-FB. It scores 0.017 above GamAM-MLP of J.d'Arc, the record
before it. It pays for this with more power and more cells, because it runs two networks at once.

| | SNN-FB | GamAM-MLP |
|---|---|---|
| score R² | 0.7614 | 0.7447 |
| average power | 8.69 µW | 6.37 µW |
| standard cells | 280 978 | 180 754 |
| area of the die | 8.30 mm² | 5.96 mm² |
| clock cycles per bin in the power window, mean of the sessions | 69 | 78 |
| loaded for each session | 492 words of 32 bits, the bias row and the read-out | 496 words of 32 bits, mostly the input projection |
| network | spikes and integers, recurrent weights | integers, no recurrent weights |

### The network

SNN-FB has two parts. Both see the same events, and one read-out adds what they give.

1. **Spiking part, from SNN-3x80.** This is the team's earlier entry, which builds on our baseline. It has 240
   neurons in three recurrent groups of 80. The input and recurrent weights are the same for the three sessions,
   rounded to multiples of 8 and hardwired. Each session loads its own bias row.
2. **Filter-bank part, from GamAM-MLP.** Each event adds a row of weights to 20 channels. Each channel feeds a chain
   of leaky stages, which gives 80 signals at four time scales. Two layers follow, 80 → 96 → 48, with ReLU and the
   weights 0, ±1, ±2 and ±4. GamAM-MLP loads its input weights for each session. SNN-FB uses one set for all three and
   hardwires it, like the rest of this part. GamAM-MLP's direct path from the filters to the read-out is left out.
3. **Joint read-out, per session.** The spikes pass three leaky integrators, as in the baseline. The last layer of the
   filter-bank part enters directly and through two leaky integrators, as in GamAM-MLP. Each of the six paths has its
   own 8-bit weights. Their sum passes a slow high-pass filter.

The spiking part is trained as in SNN-3x80, now with more weight on recent data, a weight decay, and copies of the
data in which events are dropped at random. The filter-bank part is trained with the recipe of GamAM-MLP. A ridge
regression then fits the read-out to the exact integer outputs of both parts. Our retraining took 25 minutes on one
CPU thread and gave the same files, bit for bit.

### The circuit

- **Hardwired weights.** Both parts keep their weights in small ROMs next to the neurons, in the style of the
  baseline. Two one-hot codes select a row, and only the lines of that row switch.
- **Spiking part.** As in SNN-3x80: one adder per neuron, built from library cells, and one clock gate for each group
  of 80 membranes.
- **Filter-bank part.** As in GamAM-MLP, it computes only changes. Each layer keeps its sums from one bin to the next
  and passes on only the signals that changed. SNN-FB updates the whole filter chain in one clock cycle per bin, where
  GamAM-MLP takes five.
- **Two parts in parallel.** Both take each event as it arrives and finish their work in parallel after the tick. The
  result comes out when both are done.
- **Configuration.** The 492 words of a session sit in flip-flops, each word with its own clock gate. The circuit has
  536 clock gates in all.

### Where the parts come from

The spiking part, its circuit and its pipeline come from our baseline, through the team's SNN-3x80. The network of the
filter-bank part, its integer arithmetic, its training recipe and the idea of its circuit come from GamAM-MLP. The team
wrote this code anew. New in SNN-FB are the joint read-out, the shared input weights of the filter-bank part, its
filter chain in one cycle and its ROMs.

### What made the difference

The team found that the two parts make different errors, so their sum decodes better. It reports a test over 8 seeds:
the mean R² was 0.740 for the spiking part alone and 0.759 with the joint read-out. We did not repeat it. Against
GamAM-MLP, the gain comes from the second and third sessions, 0.025 and 0.026. In the first session both reach 0.804.

The price is power and size. SNN-FB draws 36 % more power than GamAM-MLP and has 55 % more cells. The first session
alone draws 10.3 µW, which the rules allow, because the limit applies to the mean of the sessions. The timing repair
added 10 706 delay cells, 4 % of all cells, and the layout is close to the limit of 300 000 cells.

### What the committee checked

Beyond the evaluation itself, we checked that:

- the training uses the training and validation blocks only: our retraining on data without the test block gave the
  same files;
- the trained numbers are in `rtl/gen/` only, and one circuit serves the three sessions: the generated files are the
  same for all three, the image holds only the bias row and the read-out weights, and every session reads out all
  three spiking groups and all 48 neurons of the filter-bank part;
- no code runs only in simulation: the synthesis view and the routed circuit gave the outputs of the Verilog;
- the power window is not quieter than the rest of the test block. It is slightly busier;
- the 536 clock gates are real gate cells, and their enables are timed at all nine corners.

The full report of the evaluation is in [evaluation/report.md](evaluation/report.md). The team describes its design in
[README.md](README.md).
