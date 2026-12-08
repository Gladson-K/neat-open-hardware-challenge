# Evaluation: Akshobhya: SNN-FB, lower power: 3x80 recurrent SNN + filter-bank PoT net, rebuilt netlists

Score (mean test R²): **0.7614**. Average power (mean of the sessions): **7.556 µW** (limit 10 µW). Eligible: **yes**.

Layout: 271 693 standard cells with 2.139 mm² of area, on a die of 7.15 mm² at 22 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 117.87 ns, hold 0.26 ns. Over all nine corners: setup 115.90 ns (max_ss_100C_1v60), hold 0.08 ns (nom_ff_n40C_1v95).

Place and route: run u22 accepted after 102 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 10 clock pins and 0 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 1 clock pin and 0 pins of memory blocks, of 2018 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| clk | port | max_ss_100C_1v60 | 1.829 | 0.750 |
| _79646_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.094 | 0.750 |
| _78271_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.089 | 0.750 |
| _78272_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.089 | 0.750 |
| _78268_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.088 | 0.750 |
| _78267_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.088 | 0.750 |
| _78266_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.088 | 0.750 |
| _78269_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.088 | 0.750 |
| _78273_/CLK | sky130_fd_sc_hd__dfxtp_2 | max_ss_100C_1v60 | 1.085 | 0.750 |
| _78270_/CLK | sky130_fd_sc_hd__dfxtp_1 | max_ss_100C_1v60 | 1.076 | 0.750 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.8038 | 0.815 | 0.793 | yes | yes | 0.000 | -0.002 |
| indy_20160630_01 | 0.6835 | 0.594 | 0.773 | yes | yes | -0.003 | 0.000 |
| indy_20170131_02 | 0.7967 | 0.814 | 0.779 | yes | yes | 0.000 | 0.000 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 8.932 | 0.837 | 35.727 | 80.3 | 23.2 | yes |
| indy_20160630_01 | 6.793 | 0.834 | 27.173 | 62.8 | 20.2 | yes |
| indy_20170131_02 | 6.943 | 0.836 | 27.773 | 63.2 | 21.4 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 80.3 | 76.7 | 16.07 | 15.33 |
| indy_20160630_01 | 62.8 | 61.1 | 12.55 | 12.22 |
| indy_20170131_02 | 63.2 | 60.9 | 12.64 | 12.17 |

Lint of the Verilog files outside rtl/gen/: FLAG rtl/neat_decoder.v: includes of other files: fb_weights.vh; code that depends on NEAT_SYNTH (check that both branches are equivalent).
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
