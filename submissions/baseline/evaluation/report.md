# Evaluation: baseline: recurrent SNN 96-256-2, hardwired hidden layers, read-out in flip-flops

Score (mean test R²): **0.7259**. Average power (mean of the sessions): **5.985 µW** (limit 10 µW). Eligible: **yes**.

Layout: 260 250 standard cells with 1.893 mm² of area, on a die of 7.13 mm² at 20 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 117.90 ns, hold 0.40 ns. Over all nine corners: setup 115.99 ns (max_ss_100C_1v60), hold 0.11 ns (max_ff_n40C_1v95).

Place and route: run u20 accepted after 117 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 1 clock pin and 0 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 1 clock pin and 0 pins of memory blocks, of 2467 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| clk | port | max_ss_100C_1v60 | 1.670 | 0.750 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.7636 | 0.765 | 0.762 | yes | yes | -0.002 | -0.002 |
| indy_20160630_01 | 0.6387 | 0.549 | 0.728 | yes | yes | -0.008 | 0.000 |
| indy_20170131_02 | 0.7754 | 0.779 | 0.772 | yes | yes | -0.006 | 0.000 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 7.146 | 0.711 | 28.582 | 42.1 | 12.6 | yes |
| indy_20160630_01 | 5.345 | 0.710 | 21.381 | 31.6 | 8.6 | yes |
| indy_20170131_02 | 5.465 | 0.713 | 21.860 | 32.0 | 12.4 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 42.1 | 39.2 | 8.42 | 7.83 |
| indy_20160630_01 | 31.6 | 30.6 | 6.32 | 6.13 |
| indy_20170131_02 | 32.0 | 30.3 | 6.39 | 6.05 |

Lint of the Verilog files outside rtl/gen/: nothing to inspect.
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
