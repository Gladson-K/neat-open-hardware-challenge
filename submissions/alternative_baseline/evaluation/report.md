# Evaluation: alternative baseline: recurrent SNN 96-96-2, input weights of 80 neurons in SRAM22, latch read-out

Score (mean test R²): **0.6489**. Average power (mean of the sessions): **7.587 µW** (limit 10 µW). Eligible: **yes**.

Layout: 61 831 standard cells with 0.517 mm² of area, on a die of 2.98 mm² at 20 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 0.00 ns, hold 0.51 ns. Over all nine corners: setup 0.00 ns (max_ss_100C_1v60), hold 0.18 ns (max_ff_n40C_1v95).

Place and route: run u20 accepted after 234 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 1 clock pin and 39 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 0 clock pins and 28 pins of memory blocks, of 473 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| u_mem/dout[2] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.790 | 0.351 |
| u_mem/dout[1] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.788 | 0.351 |
| u_mem/dout[3] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.696 | 0.351 |
| u_mem/dout[5] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.623 | 0.351 |
| u_mem/dout[8] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.350 | 0.351 |
| u_mem/dout[0] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.323 | 0.351 |
| u_mem/dout[12] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.184 | 0.351 |
| u_mem/dout[22] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.150 | 0.351 |
| u_mem/dout[9] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.128 | 0.351 |
| u_mem/dout[17] | sram22_2048x32m8w8 | max_ss_100C_1v60 | 1.105 | 0.351 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.7099 | 0.695 | 0.725 | yes | yes | -0.002 | -0.002 |
| indy_20160630_01 | 0.5917 | 0.495 | 0.688 | yes | yes | -0.023 | -0.006 |
| indy_20170131_02 | 0.6452 | 0.638 | 0.652 | yes | yes | -0.007 | -0.005 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 8.879 | 2.543 | 35.517 | 211.7 | 15.6 | yes |
| indy_20160630_01 | 7.209 | 2.543 | 28.835 | 141.0 | 14.6 | yes |
| indy_20170131_02 | 6.674 | 2.543 | 26.696 | 112.1 | 16.0 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 211.7 | 200.5 | 42.34 | 40.11 |
| indy_20160630_01 | 141.0 | 132.1 | 28.20 | 26.43 |
| indy_20170131_02 | 112.1 | 106.5 | 22.41 | 21.31 |

Lint of the Verilog files outside rtl/gen/: nothing to inspect.
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
