# Testbench and scoring

| File | What it does |
|---|---|
| `tb_neat.v` | the testbench: loads the image, feeds a stream to `neat_decoder` in real time, stops the clock when the circuit releases `clk_req`, and writes one output line per bin with its time |
| `run_rtl.sh` | compiles a submission with Icarus Verilog and runs one stream: `run_rtl.sh <submission> <session> <stream.hex> <out dir> [n_bins] [--synth-view]` |
| `score.py` | the R² of an output file: `score.py <submission.json> <session> <prepared .npz> <out.txt> [--json <file>]` |

`--synth-view` runs the synthesis view instead: the circuit as LibreLane's Yosys reads your Verilog (it needs
LibreLane, [`env/SETUP.md`](../env/SETUP.md)). The simulation runs in the sandbox of `evaluate/sandbox.py`.

[`INTERFACE.md`](../INTERFACE.md) describes the protocol, the format of the output file and the summary lines of the
log (sections "The bin protocol" and "Running the testbench").
