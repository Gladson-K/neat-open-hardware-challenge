# Evaluation: MASIHA: sparse recurrent SNN 96-288-2, coarse weights, one clock gate per neuron

Score (mean test R²): **0.7383**. Average power (mean of the sessions): **3.611 µW** (limit 10 µW). Eligible: **yes**.

Layout: 162 388 standard cells with 1.584 mm² of area, on a die of 5.81 mm² at 20 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 117.49 ns, hold 0.43 ns. Over all nine corners: setup 114.94 ns (max_ss_100C_1v60), hold 0.02 ns (max_ff_n40C_1v95).

Place and route: run u20 accepted after 167 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 45 clock pins and 0 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 3 clock pins and 0 pins of memory blocks, of 3158 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| clk | port | max_ss_100C_1v60 | 1.832 | 0.750 |
| _63213_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.377 | 0.750 |
| _59035_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.228 | 0.750 |
| _52899_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.095 | 0.750 |
| _52909_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.093 | 0.750 |
| _52917_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.093 | 0.750 |
| _52901_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.093 | 0.750 |
| _56306_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.091 | 0.750 |
| _52415_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.043 | 0.750 |
| _52417_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.043 | 0.750 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.7794 | 0.781 | 0.778 | yes | yes | -0.002 | -0.002 |
| indy_20160630_01 | 0.6653 | 0.575 | 0.756 | yes | yes | -0.005 | 0.000 |
| indy_20170131_02 | 0.7701 | 0.776 | 0.765 | yes | yes | -0.001 | 0.000 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 4.219 | 0.648 | 16.875 | 43.5 | 13.2 | yes |
| indy_20160630_01 | 3.270 | 0.642 | 13.080 | 32.0 | 9.6 | yes |
| indy_20170131_02 | 3.345 | 0.648 | 13.382 | 32.7 | 12.4 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 43.5 | 40.8 | 8.70 | 8.16 |
| indy_20160630_01 | 32.0 | 31.1 | 6.39 | 6.23 |
| indy_20170131_02 | 32.7 | 30.9 | 6.54 | 6.18 |

Lint of the Verilog files outside rtl/gen/: nothing to inspect.
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
