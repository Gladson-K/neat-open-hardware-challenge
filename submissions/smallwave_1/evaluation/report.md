# Evaluation: smallwave: SNN-3x80: recurrent SNN 96-240-2, three networks of 80, weights x8

Score (mean test R²): **0.7309**. Average power (mean of the sessions): **4.457 µW** (limit 10 µW). Eligible: **yes**.

Layout: 181 432 standard cells with 1.405 mm² of area, on a die of 5.28 mm² at 20 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 117.61 ns, hold 0.60 ns. Over all nine corners: setup 115.16 ns (max_ss_100C_1v60), hold 0.29 ns (min_ff_n40C_1v95).

Place and route: run u20 accepted after 71 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 1 clock pin and 0 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 1 clock pin and 0 pins of memory blocks, of 2586 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| clk | port | max_ss_100C_1v60 | 1.522 | 0.750 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.7688 | 0.772 | 0.766 | yes | yes | -0.001 | -0.002 |
| indy_20160630_01 | 0.6582 | 0.565 | 0.751 | yes | yes | -0.009 | 0.000 |
| indy_20170131_02 | 0.7655 | 0.767 | 0.764 | yes | yes | -0.006 | 0.000 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 5.311 | 0.532 | 21.243 | 45.6 | 15.2 | yes |
| indy_20160630_01 | 3.977 | 0.530 | 15.909 | 34.1 | 12.2 | yes |
| indy_20170131_02 | 4.084 | 0.531 | 16.338 | 35.5 | 13.4 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 45.6 | 42.6 | 9.11 | 8.52 |
| indy_20160630_01 | 34.1 | 33.2 | 6.82 | 6.65 |
| indy_20170131_02 | 35.5 | 33.5 | 7.10 | 6.71 |

Lint of the Verilog files outside rtl/gen/: nothing to inspect.
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
