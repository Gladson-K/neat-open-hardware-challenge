# The interface of the circuit

Every submission implements the module `neat_decoder` with exactly these ports. The testbench `tb/tb_neat.v`
drives them, in the simulation of the Verilog and in the simulation of the routed circuit. The
[word list](FAQ.md#words-used-in-this-repository) explains bin, event, tick and image.

```verilog
module neat_decoder (
  input  wire        clk,        // the one clock of the design; period declared in submission.json
  input  wire        reset,      // synchronous, active high
  input  wire        cfg_valid,  // configuration word offered (session-specific parameters, see below)
  output wire        cfg_ready,  // the word is accepted at a rising clock edge where cfg_valid and cfg_ready are both 1
  input  wire [15:0] cfg_addr,   // word address in the design's own memory map
  input  wire [31:0] cfg_data,
  input  wire        ev_valid,   // an event is offered
  output wire        ev_ready,   // the event is accepted at a rising clock edge where ev_valid and ev_ready are both 1
  input  wire [6:0]  ev_ch,      // channel of the event, 0..95
  input  wire        tick,       // end of the bin: one-cycle pulse, accepted unconditionally
  output wire        out_valid,  // one cycle per bin: out_x / out_y hold the result of the bin
  output wire [31:0] out_x,      // decoded x velocity, a signed integer
  output wire [31:0] out_y,      // decoded y velocity, a signed integer
  output wire        clk_req     // 0 = the design is idle and its clock may be stopped
);
```

## The bin protocol

The recording is cut into bins of 4 ms. For bin k the testbench does the following, starting at time T0 + k × 4 ms:

1. **Clock on.** If the clock was stopped, it starts again (no partial pulses).
2. **Events.** For every channel that fired in the bin, in ascending channel order, one event on the valid/ready
   handshake: `ev_valid` rises after a falling clock edge, stays high until a rising edge where `ev_ready` is 1,
   and falls after the next falling edge. The design may hold `ev_ready` low for as many cycles as it needs. The
   next event is offered only after the current one is accepted, and one cycle later: at most one event every
   second cycle.
3. **Tick.** One cycle after the last event has been accepted, `tick` is high for exactly one clock cycle. The
   design must take it without a handshake: latch it and finish the bin when it is ready.
4. **Result.** The design raises `out_valid` for one cycle with the decoded velocities on `out_x` and `out_y`.
   The earliest rising edge for the result is the one after the tick. The result of bin k must appear before the
   start of bin k+1 (the real-time requirement). A later result is an overrun and makes the submission ineligible.
5. **Clock off.** Once the testbench sees `clk_req` at 0 on a rising edge, it lets two more edges pass and stops
   the clock (held low) until the start of the next bin. A design that keeps `clk_req` high keeps its clock running
   and pays for it in power.

One bin with two events, sampled at successive rising clock edges after the clock has restarted:

| rising edge | ev_valid | ev_ch | ev_ready | tick | out_valid | clk_req | what happens |
|---|---|---|---|---|---|---|---|
| 1 | 0 | - | 1 | 0 | 0 | 0 | clock running again; the first event follows |
| 2 | 1 | 12 | 0 | 0 | 0 | 1 | event offered, design not ready yet |
| 3 | 1 | 12 | 1 | 0 | 0 | 1 | event 12 accepted |
| 4 | 0 | - | 1 | 0 | 0 | 1 | gap |
| 5 | 1 | 57 | 1 | 0 | 0 | 1 | event 57 accepted |
| 6 | 0 | - | 1 | 0 | 0 | 1 | gap |
| 7 | 0 | - | 0 | 1 | 0 | 1 | tick: the bin is complete |
| 8 ... n | 0 | - | 0 | 0 | 0 | 1 | the design finishes the bin |
| n+1 | 0 | - | 0 | 0 | 1 | 1 | result on out_x and out_y |
| n+2 ... | 0 | - | 1 | 0 | 0 | 0 | idle: two cycles later the clock stops until the next bin |

The same bin as a waveform, for a design that needs two cycles after the tick (n = 9):

![One bin with two events: the clock, the event handshake, the tick, the result and the clock request](figures/bin.png)

Inputs change after falling clock edges, so they are stable around every rising edge. The `ev_ready` and
`clk_req` values in the table and in the figure are one possible design; only the handshake rules above are fixed.

Events of one bin are never interleaved with the tick, and the events of bin k+1 come 4 ms after the start of
bin k. The order of events within a bin is ascending; a design may rely on it.

## Reset

`reset` is high for 20 cycles after power-up with the clock running, then released after a falling edge. The
design must be ready for the first configuration word or event four cycles later. Nothing is assumed about
register values before reset.

## Configuration port: one circuit for all sessions

The same circuit serves the three sessions. Everything that differs between sessions (weights, thresholds, any
calibration) is loaded after reset through the configuration port, from the image `rtl/gen/<session>/neat_weights.hex`
that your pipeline generates (`$readmemh` format, one `@address data` line per 32-bit word). The memory map is your
own.

1. With the clock running, the testbench offers the words in ascending address order on `cfg_valid`, `cfg_addr`
   and `cfg_data`, whatever their order in the file; a design may ignore `cfg_addr` and rely on that order. A word
   is accepted at a rising edge where `cfg_ready` is 1; the design may hold `cfg_ready` low for as many cycles as
   it needs, within one million cycles for the whole load.
2. After the last accepted word the testbench waits until the design releases `clk_req` (its write pipeline has
   drained), at most 1024 cycles, then stops the clock and starts the measurement window. A run that passes one of
   the two limits fails. The load is outside the window; its word count and cycles are reported.
3. The configuration must hold for the rest of the run: the clock stops between bins and nothing is refreshed.
   You can store it in latches, in flip-flops or in the SRAM22 memory block of the flow
   ([`flow/macros/README.md`](flow/macros/README.md)). Their leakage counts, the load does not.

A design with nothing to configure ties `cfg_ready` high and ignores the port, and its `neat_weights.hex` files are
empty. Such a design is one fixed network that serves the three sessions.

Besides the image, `rtl/gen/<session>/` holds what else your pipeline generates for the Verilog. Usually these are
include files with the constants of a fixed part (the baselines write `neat_config.vh` and `neat_weights.vh`). The
simulation and the synthesis look for include files in this folder. The circuit is the same for the three sessions,
so every file other than `neat_weights.hex` and `affine.json` must be the same in the three folders.

## Output format

The two outputs are signed 32-bit integers; a design with a narrower output state sign-extends it. `tb/score.py`
maps them to a velocity with the read-out constants a and b of each axis, and computes the R² of NeuroBench. The
constants are part of the submission (`submission.json`) and may differ between the sessions:

    v_x = a_x * out_x + b_x        v_y = a_y * out_y + b_y        (in the units of the labels: millimetres per bin)

Anything beyond these two constants per axis, for example a filter or a scaling that changes over time, has to be
inside the circuit and is paid for in power.

## Clock

One clock, any period. The period is declared in `submission.json` as `clock_period_ns` and is the only timing
constraint a team sets: `flow/neat_decoder.sdc` adds fixed input and output delays of 20 % of the period, the clock
uncertainty and the PDK's derating. There is no lower or upper limit: setup at the slow corner bounds it from below,
and the real-time requirement bounds it from above. The baselines use 200 ns.

## Streams

`data/make_stream.py` writes a stream as one hex byte per line: `00`..`5f` an active channel of the current bin,
`ff` the tick. The testbench reads the file and performs the protocol above. The standard streams of a session are
`test_full.hex` (the whole test block, for the accuracy), `test_w5000.hex` (the first 5000 test bins, for the power)
and `test_empty_w5000.hex` (5000 ticks without events). The evaluation also runs your design on the empty stream,
and with an image of zeros for the committee ([RULES.md](RULES.md), section 8, step 4).

## Running the testbench

    tb/run_rtl.sh <submission dir> <session> <stream.hex> <out dir> [n_bins] [--synth-view]

writes `out.txt` with one line per bin, `<bin> <out_x> <out_y> <latency_ns> <t_out_ns>`. `latency_ns` is the time
from the tick to `out_valid`, `t_out_ns` the time of the output from the start of the bin, in ns with three decimals.
The output is in time when `t_out_ns` is below 4 000 000 (4 ms). Real time is decided from this file
(`flow/tools/rt_stats.py`, which writes `rt.json` and prints one line): every bin of the stream, or of its first
`n_bins`, must have its line, numbered from 0, and be in time. The script exits with 0 when it is. `sim.log` ends
with a summary, for information. The log prints the `RT:` part as one line:

    RT: bins=... events=... overruns=... clk_cycles_in_window=... window_ns=...
        active_ns_mean=... active_ns_max=... latency_ns_mean=... latency_ns_max=...
    PASS: <n> bins, real time met

(or a `FAIL:` line). When the folder of the session holds a non-empty `neat_weights.hex`, the testbench loads it
through the configuration port first. With `--synth-view`, which may stand anywhere among the arguments, the testbench
runs on the synthesis view: the circuit as LibreLane's Yosys reads your Verilog with the defines of the synthesis
(RULES.md, section 6). It must give the same `out.txt`, and it may not print. The evaluation decides real time on that
run. The simulation of the routed circuit (`flow/gls.sh`) uses the same testbench, with the cell delays of the
typical corner.
