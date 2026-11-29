# The SRAM22 memory block

A design may use one kind of memory block (a macro), up to four times: the SRAM22 block of 2048 words of 32 bits
(8 kB), with a write mask per byte. You cannot bring a memory block of your own. The alternative baseline stores a
part of its weights in one such block
([`submissions/alternative_baseline/`](../../submissions/alternative_baseline/)).

**What it costs.** The block leaks 2.3 µW at the typical corner, whether it is used or not. That is almost a quarter
of the power limit. Reading one 32-bit word costs about 15 pJ. The block measures 674 × 782 µm.

**The ports.** `clk`, `rstb`, `ce` (enable), `we` (write), `wmask[3:0]` (one bit per byte), `addr[10:0]`,
`din[31:0]` and `dout[31:0]`. A read returns the word at the next clock edge.

**How to use it.** Instantiate `sram22_2048x32m8w8` in your Verilog and declare the instances in `submission.json`:

    "macros": {"sram22_2048x32m8w8": ["u_mem0", "u_mem1"]}

The names are the instance names of your Verilog. They consist of letters, digits and `_`. The blocks must be
instances in your top module `neat_decoder` itself, not inside another module.

**What the flow does with it.** It places the blocks in a column on the left of an about square core, 20 µm apart,
and sizes the area of the standard cells for the declared utilisation. It connects the supply pins of the blocks
(`flow/pdn_cfg_sram22.tcl`) and times the paths through them at every corner. A design with blocks also gets a
placement padding of 2 sites around each cell and a power-grid pitch of 80 µm (`flow/tools/macro_config.py`). A
design without blocks keeps LibreLane's defaults.

## Try it

`test/` is a small design with one block: a linear read-out whose weights are stored in the memory. Place and route
and a measurement of 200 bins take minutes:

    flow/harden.sh  flow/macros/test indy_20160630_01 work/macro_test
    flow/measure.sh flow/macros/test indy_20160630_01 work/macro_test/runs/accepted work/macro_test_power 200

## The files

| File in `sram22_2048x32m8w8/` | What it is for |
|---|---|
| `sram22_2048x32m8w8.lef` | the outline and the pins of the block, for place and route |
| `sram22_2048x32m8w8.bb.v` | the empty module that synthesis reads |
| `sram22_2048x32m8w8.v` | the simulation model |
| `sram22_2048x32m8w8_tdout.v` | the same with the delay of the output, for the simulation of the routed circuit |
| `sram22_2048x32m8w8_tt_025C_1v80.lib`, `..._ss_100C_1v60.lib`, `..._ff_n40C_1v95.lib` | the timing at the typical, the slow and the fast corner |
| `sram22_2048x32m8w8_tt_025C_1v80_pwr.lib` | the energies for the power analysis, at the typical corner |
| `sram22_2048x32m8w8.gds` | the layout (125 MB). It is not in git: `fetch.sh` downloads and checks it, and `flow/harden.sh` calls `fetch.sh` when the file is missing |

## Where the block comes from

The files are those of [ucb-substrate/sram22_sky130_macros](https://github.com/ucb-substrate/sram22_sky130_macros)
(commit `de0a9a7`), with the changes that the flow needs:

- the layout has an outline layer (`prBoundary`);
- the obstructions of the LEF are on metal 1 only;
- the limit of the output slew in the timing files is corrected to 0.351 ns;
- the power file keeps every energy once. The generated file lists each energy once per supply pin and once per
  ground pin, and OpenSTA would add the two.

These files are under the BSD-3-Clause licence of that repository (`sram22_2048x32m8w8/LICENSE`), not under the
Apache-2.0 licence of the rest of this repository.
