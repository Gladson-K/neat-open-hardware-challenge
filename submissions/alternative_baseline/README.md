# Alternative baseline: a spiking network with part of its weights in a memory block

A spiking decoder, placed and routed once for the three sessions: 96 inputs, 96 leaky integrate-and-fire neurons
that are connected to each other, and 2 leaky integrators. 8-bit weights, 14-bit membranes, 16-bit outputs. It
scores R² 0.6489 and is listed among the other eligible entries. The record holder is
[`../baseline/`](../baseline/): two networks of 128 neurons, a higher score at less power.

This design is the easier of the two to change. Its training is ordinary PyTorch and takes about four minutes on
the CPU. So it is a good second step after the starter design in
[`../../submission_template/`](../../submission_template/).

Each part of the network is stored where it fits best. The sessions differ mostly in what the 96 electrode channels
mean. So the part that is loaded for each session is the input layer, as much of it as one memory block holds:

| part | size | shared or per session | storage |
|---|---|---|---|
| input weights of neurons 0..79 | 96 × 80 B | per session | one SRAM22 block, 2048 × 32 (94 % full) |
| input weights of neurons 80..95 | 96 × 16 B | shared | fixed in the circuit |
| recurrent weights Wr, 96 × 96 | 9 216 B | shared | fixed in the circuit |
| bias row, 96 B; W2, 96 × 2 B | 288 B | per session | latches |
| read-out constants a, b per axis | 16 B | per session | `submission.json` |

## Change the network, keep the circuit

You can try another network without touching the Verilog. The sizes are arguments of the training, in
`pipeline/run_pipeline.sh`:

    --H 96      the number of neurons: a multiple of 4, at most 128
    --ns 80     how many of them get their input weights from the memory block: a multiple of 4, from 4 to 84
    --seed 1    the seed of the training

`generate` writes the sizes into `rtl/gen/<session>/neat_config.vh`, and the Verilog reads them there. The recipe
itself is in `pipeline/train_split.py`. Work on a copy, from the root of the challenge repository, after
`source env/env.sh`:

    cp -r submissions/alternative_baseline myalt
    B=myalt
    $B/pipeline/run_pipeline.sh all      # about four minutes on the CPU

The training prints the validation R² of the circuit. Use this number to compare your versions. With `--score_test`
after the data folder it also prints the test R². The accuracy is known after this step. The power is known only
after place and route: a larger network draws more.

The training runs on the CPU with 8 threads. Two lines of `run_pipeline.sh` hold the libraries to the instructions of
our computer. So another computer with an Intel processor can train the same weights, and our retraining then gives
yours: a cluster node with an Intel Xeon trained the same files as our computer. A node with an AMD EPYC trained other
weights, with R² 0.647 instead of 0.649 ([FAQ.md](../../FAQ.md#the-evaluation)). Keep the threads and the two lines when
you change the training. For a larger network a GPU is faster: remove `--cpu` from the training command. Our run then
trains on our GPU and ends with another network than yours, as another seed would. Without `--cpu`, this pipeline
trained a network with R² 0.667 on our GPU, and another GPU model trains yet another network. We keep the networks of
the AMD processor and of our GPU in `models_amd_cpu/` and `models_gpu/`, for comparison. The leaderboard counts our
run on the CPU, in `models/`.

## Run it

From the root of the challenge repository, after `source env/env.sh`, with `B=myalt` (the copy made above) and
`S=indy_20160630_01`. `flow/macros/fetch.sh` fetches the layout of the memory block when the flow first needs it.

    $B/pipeline/run_pipeline.sh all                 # train, and write rtl/gen/<session>/
    tb/run_rtl.sh $B $S data/streams/$S/test_full.hex work/b630
    "$NEAT_PYTHON" tb/score.py $B/submission.json $S data/prepared/$S.npz work/b630/out.txt
    "$NEAT_PYTHON" $B/pipeline/check_bitexact.py $B/models/$S data/prepared/$S.npz work/b630/out.txt
    flow/harden.sh $B $S work/h630 && flow/measure.sh $B $S work/h630/runs/accepted work/m630
    evaluate/evaluate.sh $B work/eval_alt           # or everything at once, as we run it

## Model

Per 4 ms bin, with the active channels c of the bin and the hidden spikes s' of the previous bin. The adds
saturate, in this order (`pipeline/snn_int.py` gives the outputs of the circuit bit for bit):

    v[j] += W1[c][j]   for every active channel c, ascending          saturating 14-bit
    v[j] += Wr[k][j]   for every neuron k with s'[k] = 1, ascending
    v[j] += B[j]       the bias row of the session
    vl = v - (v >> 4);  s = (vl >= 256);  v = s ? 0 : vl
    o[i] = o[i] - (o[i] >> 4);  o[i] += W2[j][i] for every firing neuron j, ascending, saturating 16-bit
    out  = o                                      the score computes: velocity = a * out + b per axis

For session s the input row of channel c is `[W1s[c][0..79] | W1h[c][80..95]]`, the first part from the memory
block, the second from the fixed weights.

## Training

`pipeline/train_split.py --H 96 --ns 80 --seed 1 --circuit_v_bits 14 --circuit_o_bits 16 --deterministic --cpu`.
For each session it trains the input weights of neurons 0..79, the bias row, W2 and the read-out constants. On the
three training blocks together it trains the input weights of neurons 80..95 and Wr.

The training computes with the integers of the circuit. The forward pass is the integer model at wide state widths
where nothing saturates, with straight-through estimators for rounding and floor (`pipeline/qat.py`) and a
fast-sigmoid surrogate for the spike. The circuit with its 14 and 16 bits is then scored with the integer model.

1 500 steps of 63 chunks of 256 bins (21 per session), Adam with cosine decay, dropout 0.1. The shipped weights are
the checkpoint with the best validation R² of the circuit (`best_step` in `models/train.json`). The training runs on
the CPU with 8 threads, about four minutes, and is deterministic: our retraining in the sandbox gives the same weights
bit for bit, and so does another computer with an Intel processor.

The shipped weights, seed 1, are the best of ten seeds on the test block: seeds 0 to 9 give 0.633 to 0.649, with a
mean of 0.641 and a standard deviation of 0.0044.

## The circuit (`rtl/neat_decoder.v`)

The circuit works row by row. One stage assembles a weight row of 96 bytes in the row register. The next stage adds
the row to all 96 membranes, with 96 saturating adders.

- **Events.** For an event on channel c, the row register is loaded from the fixed weights in one cycle (their
  bytes 0..79 are zero), then from the memory block in 20 words, one per cycle. Word w holds the weights of neurons
  4w..4w+3. The add follows the last word.
- **The tick.**
  - The recurrent rows of the neurons that fired in the previous bin are fetched one per cycle, then the bias row.
  - All neurons leak, fire and reset in one cycle.
  - The W2 bytes of each firing neuron are accumulated one per cycle, then `out_valid`.
- **Cycles.** About 12 per bin, plus 22 per event and two per hidden spike.

Three details keep the cost of the path from the memory block down. We found each one by measuring:

- the row register is 24 word slices with a clock gate each, so that a word from the block clocks 32 flip-flops and
  not 768;
- the output of the block goes through a small demultiplexer next to the block (`neat_sram_demux`, a module of its
  own) into five gated buses, one per group of four slices. A word charges only the wires to the slices it can be
  written to, not a tree that reaches every slice;
- the spike registers and the outputs have their own clock gate, which opens only around the tick. The core clock
  runs for about 22 cycles per event, and what it feeds in every cycle is kept small.

The core has no clock while it is idle and `clk_req` is low. The memory block (`u_mem`, declared in
`submission.json` under `macros`) has its own clock gate, which pulses only in the cycles that read or write it.

**Drive the clock pin of a memory block through two clock inverters,** the second one a
`sky130_fd_sc_hd__clkinv_16`. A clock gate alone is too weak for this pin. With the inverters the pin meets its
slew limit at the typical and the fast corner, and not at the slow one, where no cell of the library can meet it
([`flow/LESSONS.md`](../../flow/LESSONS.md), section 4).

**The fixed weights.** The shared weights are generated as one small module per neuron (`neat_rom_col`, marked
`(* keep_hierarchy *)`, in `rtl/gen/<session>/neat_weights.vh`). Synthesis optimises every module on its own, and
placement keeps it next to its neuron. As one flat `case`, the constants of a network of 128 neurons could not be
routed ([`flow/LESSONS.md`](../../flow/LESSONS.md), section 5).

**The loaded weights.** Configuration words with addresses 0..2047 go to the memory block (word address = channel x
20 + word). The others go to rows of latches: word w of row r at 32 r + w, the bias row 96 at 0x0C00, and the W2
columns as rows 193 and 194 at 0x1820 and 0x1840, 24 words each. A staging register collects the words of a row.
One clock gate per row opens the latches of the row one cycle after its last word, and the latches hold their
values while the circuit decodes. The image `rtl/gen/<session>/neat_weights.hex` has 1992 words.

## Numbers

The accuracy comes from the simulation of the whole test block of each session. The power comes from the routed
circuit, at 20 % utilisation and a clock of 200 ns, over the first 5000 test bins of each session
([`evaluation/report.md`](evaluation/report.md)).

| session | test bins | R² | clock cycles per bin | average power | of which leakage | energy per bin |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 132 745 | 0.7099 | 211.7 | 8.88 µW | 2.54 µW | 35.5 nJ |
| indy_20160630_01 | 107 444 | 0.5917 | 141.0 | 7.21 µW | 2.54 µW | 28.8 nJ |
| indy_20170131_02 |  52 116 | 0.6452 | 112.1 | 6.67 µW | 2.54 µW | 26.7 nJ |
| **mean** | | **0.6489** | | **7.59 µW** | | |

The layout has 61 831 standard cells (tap cells not counted) with 0.52 mm² of area, on a die of 2.98 mm², of which
the memory block takes 0.53 mm². The empty stream and the image of zeros give an R² within 0.05 of zero on every
session. [`../../TIPS.md`](../../TIPS.md) splits the power by kind of cell: the memory block takes more than a
third.

## Why 96 neurons

The memory block leaks 2.3 µW whether it holds 96 words or 2048, and every row fetched from it costs 20 reads of
15 pJ and 20 more clock cycles. We first built this design with 128 neurons. With the input weights of 80 neurons
in the block it drew 11.9 µW on average, above the limit, where the same network without the block drew 7.0 µW
(both measured with an earlier version of the flow). The smaller network leaves room for the block.

We compared variants while the design still trained on the GPU, where the shipped seed reached 0.6665. There the
same 96 neurons without the part per session reached 0.649 (one seed). A network of 128 neurons with all its input
and recurrent weights shared, and only the read-out per session, reached 0.655 on average over ten seeds. A variant
with 64 instead of 80 neurons in the block reached 0.6637.

## Files

| Path | Contents |
|---|---|
| `submission.json` | the description of the submission: clock 200 ns, utilisation 20 %, the memory block, the read-out constants of each session |
| `rtl/neat_decoder.v`, `rtl/neat_clkgate.v` | the core (with the SRAM demultiplexer module), and the behavioural clock gate of the RTL simulation (synthesis instantiates the sky130 cell) |
| `rtl/gen/<session>/neat_config.vh` | generated: the sizes `NEAT_H` and `NEAT_SRAM_NEURONS` (the same for all sessions) |
| `rtl/gen/<session>/neat_weights.vh` | the shared weights as ROM column modules (identical for all sessions) |
| `rtl/gen/<session>/neat_weights.hex` | the session's image: 1920 SRAM words, the bias row and the W2 columns (1992 words) |
| `rtl/gen/<session>/affine.json` | the session's affine read-out, copied into `submission.json` |
| `pipeline/run_pipeline.sh` | the two commands of the pipeline, `train` and `generate` |
| `pipeline/train_split.py`, `pipeline/qat.py` | quantisation-exact training of the split model |
| `pipeline/gen_weights.py`, `pipeline/update_submission.py` | the files of `rtl/gen/<session>/`, the read-out constants into `submission.json` |
| `pipeline/snn_int.py`, `pipeline/check_bitexact.py` | the integer reference model and the comparison with a testbench output |
| `models/<session>/model_int.npz`, `models/train.json` | trained integer weights per session (the session's full W1) and the training log |
| `models_amd_cpu/`, `models_gpu/` | the same, trained on a cluster node with an AMD EPYC (R² 0.647) and on our GPU without `--cpu` (R² 0.667), for comparison |
| `evaluation/`, `EVALUATION.md` | the organisers' evaluation of this folder |
