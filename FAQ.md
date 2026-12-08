# Questions and answers

The rules are in [RULES.md](RULES.md). Where an answer here and the rules differ, the rules count. Ask what is
missing in the [Discussions](https://github.com/neat-symposium/neat-open-hardware-challenge/discussions). The
[word list](#words-used-in-this-repository) at the end explains the terms of this repository.

## Taking part

**Do I have to register?**
No. You take part by sending a submission. There is no deadline.

**Is my circuit manufactured?**
No. The flow ends at the layout and its timing analysis. The accuracy and the power come from simulation.

**How good is the starter design?**
It reaches R² 0.408 at 0.59 µW. The baseline, the first record, reaches 0.726. The starter design uses 6 % of the
power limit, so there is room to grow.

**Do I need a GPU?**
No. All three of our designs train on the CPU: the starter design in 20 seconds, the alternative baseline in about
four minutes and the baseline in about nine. Our computer has one GPU with 8 GB for pipelines that want one, but
training on the CPU is easier to reproduce ([below](#the-evaluation)).

**Does it run on Windows or on a Mac?**
The tools need Linux on a PC (x86-64). We use Ubuntu 24.04. We did not test Windows with WSL 2, and we did not test
macOS.

**I know machine learning, but I have never designed a circuit. Can I take part?**
Yes. The pipelines of the two baselines write the trained network into the circuit. Keep such a pipeline and work on
the training: the recipe, the loss, the rounding of the weights, the size of the network. Each design has a model in
Python that gives the outputs of its circuit bit for bit, so you see in seconds what a change does.

**I design circuits, but I have never trained a network. Can I take part?**
Yes. Keep the network of the baseline and build a circuit that computes the same with less power. An entry with the
score of the record and at most 90 % of its power is a new record.

**May I build on the baseline, the starter design or the entry of another team?**
Yes. All of them are under open licences. Say in your description what you took and what you changed. A record
needs a change of design or training of your own.

**May I use SystemVerilog, or Verilog generated from Chisel, Amaranth or another language?**
Yes, as long as both LibreLane's Yosys and Icarus Verilog (`-g2012`) accept the files in `rtl/`, and
`evaluate/subm.py --check` accepts them. Generators often add code that prints, asserts or draws random numbers.
Switch it off in the generator. The check refuses only the system tasks that read or write files or run commands,
such as `$fwrite` and `$readmemh`. A statement that prints or stops the simulation makes the run on the synthesis
view fail, and the report lists every `$random` for the committee. Generated Verilog goes into the repository like
hand-written Verilog. Only the trained constants in `rtl/gen/` are written by your pipeline during our retraining.

**May I change the settings of the flow?**
No. You choose your Verilog, the clock period, the utilisation and the SRAM22 blocks. Inside your Verilog you are
free: the baseline places library cells directly, and so chooses its own gates.

**How often may I submit?**
As often as you like, one after the other. A team has one submission waiting at a time. A new one replaces the one
that still waits and takes the arrival time of the new e-mail.

## The task

**Why 10 µW?**
An implant has little power to spend, because it must not warm the tissue around it and should run for years. Most of
that power goes to the amplifiers and to the radio. A decoder at 10 µW takes about as much as the amplifiers of a
few electrodes, so it adds almost nothing. On a 130 nm process the budget is also hard enough to force choices: the
leakage of a large circuit alone uses much of it.

**Why these recordings?**
They are the primate reaching recordings of the NeuroBench benchmark and of the 2024 IEEE BioCAS grand challenge.
They are public and well studied, so a result here can be compared with published decoders.

**Why one circuit for three sessions?**
An implant is made once, and the signals it sees change from day to day. What changes must therefore be loadable as
parameters, while the circuit stays the same. The three sessions of the challenge span seven months.

**Why is the score measured on the whole test block, and the power on 20 seconds?**
The simulation of the routed circuit with all its cell delays is slow: 20 seconds of recording take hours for a
design like the baseline. The simulation of the Verilog is fast enough for the whole test block. The rule "the same
circuit at all times" keeps the short window representative, and the committee may measure any other window.

## Records and prizes

**Why 0.01, and why 90 %?**
Smaller steps are within the noise. The same training recipe with other seeds varies by about 0.011 in R², and the
same circuit at another utilisation by 4 to 6 % in power ([TIPS.md](TIPS.md#utilisation)).

**The baseline is the best of 50 pairs of seeds on the test block. Is that fair?**
It is the same for everyone. The test labels are public, so choosing among trained models could not be prevented,
and the rules allow it for every team. A record needs more than other seeds: it must change the design or the
training.

**Are prizes still available?**
The [leaderboard page](LEADERBOARD.md) says so in its first lines.

**I live outside the Netherlands. What do I win?**
The gift cards can be redeemed in the Netherlands. We will do our best to accommodate winners who live in another
country.

**Who sees my name?**
The tables show the name of your team. The names of the members are published with your entry only when your
`submission.json` lists them. If you leave them out, send them in your e-mail: the committee needs them, and nobody
else sees them.

## The evaluation

**What happens after I submit, and how long until I get a result?**
We process submissions in the order in which they arrive. First we check the files of your repository. If something is
missing, we tell you as soon as possible. Otherwise we confirm and add your submission to the queue on the
[leaderboard page](LEADERBOARD.md), which shows who is before you. One evaluation takes from half an hour for a small
design to about 17 hours for one like the baseline. When yours is done, we review the result, publish it with its report
in `submissions/` and write to you. We aim to confirm within a few working days and to finish within two weeks of your
e-mail. This is a best effort, not a promise: when many teams submit at once, it takes longer.

**My score at home differs from yours. Why?**
We train your network again on our computer, and the result of that run counts. A pipeline with fixed seeds gives
the same numbers on every run on one computer. On another computer the last bits of the arithmetic can differ,
because the libraries choose other instructions for another CPU or another GPU. Training amplifies such a
difference, and our run then ends with other weights than yours, as another seed would.

We measured this. We trained our designs again on two other computers, nodes of SURF's Snellius cluster, with the same
library versions. One has an Intel Xeon CPU and an NVIDIA A100 GPU, the other an AMD EPYC CPU and an NVIDIA H100 GPU:

| design | trains on | on the Intel Xeon | on the AMD EPYC |
|---|---|---|---|
| starter design | the CPU, with the two lines below | the same files | the same files |
| baseline | the CPU, without the two lines below | other weights: R² 0.709 instead of 0.726 | not tested |
| baseline | the CPU, with the two lines below | the same files | other weights: R² 0.712 instead of 0.726 |
| alternative baseline, an earlier version | the GPU | other weights: R² 0.653 instead of 0.667 | not tested |
| alternative baseline | the CPU, with the two lines below | the same files | other weights: R² 0.647 instead of 0.649 |

So your choice of the best seed carries over to our computer only when your training gives the same results here.
On a computer with an Intel processor you can make sure of it:

- train on the CPU, with a number of threads that your pipeline sets itself, not one taken from the computer;
- hold the libraries to the AVX2 instructions of our computer. Put these two lines into your pipeline script, as
  our three designs do:

      export ATEN_CPU_CAPABILITY=avx2 MKL_CBWR=AVX2 MKL_ENABLE_INSTRUCTIONS=AVX2
      export ONEDNN_MAX_CPU_ISA=AVX2 OPENBLAS_CORETYPE=Haswell

- install the library versions of [`env/requirements.txt`](env/requirements.txt);
- compute statistics such as means and standard deviations in float64;
- run `evaluate/regenerate.sh mysub work/regen` twice, and on a second computer if you have one.

On our computer, the two PyTorch builds of [`env/SETUP.md`](env/SETUP.md), for the CPU and for CUDA, also trained the
same files. On the AMD processor the two lines were not enough: the two designs that train with PyTorch ended with other
weights. The starter design, which uses NumPy only, gave the same files there too. So when you train with PyTorch
on a computer with an AMD processor, expect our run to end with other weights than yours. The networks that the two
baselines trained on the AMD processor are in their folders, in `models_amd_cpu/`.

Training on a GPU is allowed. We run your pipeline as you wrote it, on our GPU, and our run then trains another
network than yours, as another seed would, unless you have the same GPU model. That matters only when you chose
your seed by its test score. Many small networks train on the CPU in minutes: all three of our designs do. Our
computer has an Intel Core Ultra 9 285K, an NVIDIA GeForce RTX 4060 Ti with 8 GB and Ubuntu 24.04.

**May I use other versions of LibreLane or of the other tools?**
Use the versions of [`env/SETUP.md`](env/SETUP.md): LibreLane 3.0.16 and the tools that Nix fetches with it. Our numbers
come from these versions, and they are the official ones. Another version builds another layout, with other buffers,
another clock tree and other repairs of the hold timing. One team measured its design with newer versions, and its power
differed from ours by 1.3 %. Ready-made tool collections, such as the IIC-OSIC-TOOLS container, often carry newer
versions. The file `harden.json` of a run lists the versions that it used.

With a newer LibreLane, `flow/harden.sh` may even reject every layout, with the message "the resolved configuration
differs from the written one". This comes from a check of ours. `harden.sh` writes the configuration of the run, and
LibreLane writes down the configuration that it really used, in `resolved.json`. The check compares the two, setting by
setting, and rejects the run when one differs. A new version of LibreLane can rename or drop a setting, and a setting of
ours could then be lost without anyone noticing. The check makes sure that every layout comes from the same flow. A
development version of LibreLane 3.1 no longer writes `DRT_THREADS`, the number of threads of the router, into
`resolved.json`. So the check rejects the run, even when the layout itself is fine.

**Can I see exactly what you will run?**
Yes. `evaluate/regenerate.sh` and `evaluate/evaluate.sh` are what we run, and
[`evaluate/README.md`](evaluate/README.md) describes them.

**My pipeline needs a package that is not in `env/requirements.txt`.**
The pipeline runs offline, so it cannot install anything. Put pure Python code into your `pipeline/` folder. For
anything larger, ask in the Discussions before you submit.

**What counts as cheating?**
Anything that gives your circuit knowledge it should not have. For example: training on the test block; trained
numbers or answers stored in your pipeline or your Verilog; a circuit that decodes without any input; or a fixed
network for each session in the circuit, with an image that only chooses between them. Our scripts catch some of
this. We also read every design ourselves, and the committee excludes an entry that cheats
([RULES.md](RULES.md), sections 4 and 6).

**I found an error in the scripts, or a way to cheat.**
Please tell us: in the Discussions, or by e-mail to info@neat-symposium.org if it could be misused. A correction
applies to everyone. When it changes measured numbers, we evaluate every listed entry again.

## Words used in this repository

The task and the data:

| Word | Meaning |
|---|---|
| session | one recording day of the monkey; the challenge uses three |
| bin | 4 ms of recording; the circuit gives one result per bin |
| training, validation and test block | the three parts of a session, in this order; the test block is the last quarter, and the score is measured on it |
| R² | the accuracy: 1 minus the ratio of the mean squared error of the decoded velocity to the variance of the recorded velocity. 1 is perfect, 0 is as good as always giving the mean velocity, and below 0 is worse than that |
| event, tick | an event tells the circuit that a channel was active in the current bin; the tick ends the bin |
| stream | the events and ticks of a recording as a file that the testbench reads |
| image | the parameters of one session that are loaded into the circuit at the start (`neat_weights.hex`) |
| zero image | an image of the same size with every word zero; the report shows the R² of the circuit with it, for the committee |
| read-out constants | the two numbers per axis and session that map the outputs of the circuit to a velocity |
| pipeline | your code that trains the network and writes the files in `rtl/gen/` |
| integer model | a model of your circuit in Python that computes with the same integers and gives the same outputs, bit for bit |
| retraining | our run of your pipeline on data without the test block (`evaluate/regenerate.sh`) |
| sandbox | the closed environment in which your pipeline and the simulations of your Verilog run: no network, and access only to the files they need |
| submission, entry | a submission is what you send us; an entry is a submission that we evaluated |
| eligible | within 10 µW, in time, and through every check |

The circuit and the flow:

| Word | Meaning |
|---|---|
| standard cell | one logic gate or one flip-flop from the library of the process; the size of a circuit is counted in cells |
| PDK | the files that describe the process, here SkyWater 130 nm: its cells, their delays and their power |
| RTL | your Verilog as you wrote it, before synthesis; the reports call its simulation the RTL simulation |
| synthesis | the step that turns your Verilog into a netlist of standard cells |
| place and route | the step from the netlist to a layout: the tools place the cells and draw the wires |
| harden | to synthesise, place and route a circuit: from Verilog to a layout (the script is `flow/harden.sh`) |
| LibreLane | the open tool that runs synthesis, place and route and the timing analysis |
| synthesis view | the circuit as the synthesis tool reads your Verilog; we simulate it next to the Verilog itself |
| utilisation | the share of the core area that the cells fill; lower means more room for wires and a larger circuit |
| setup and hold | the two timing conditions of a flip-flop: its input is stable shortly before the clock edge (setup) and shortly after it (hold) |
| corner | one combination of fast or slow silicon, voltage, temperature and wire parasitics at which the timing is checked |
| clock gate | a cell that switches the clock of a group of flip-flops off while they have nothing to do |
| leakage | the power that a cell draws all the time, also when nothing switches |
| drive-1 cells | the smallest and most frugal version of each gate in the cell library |
| memory block (macro) | a ready-made block that is placed as a whole; here only the SRAM22 memory block |
