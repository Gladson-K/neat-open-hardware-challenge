# Evaluation: J.d'Arc: GamAM-MLP (Delta-Event PoT3)

Score (mean test R²): **0.7447**. Average power (mean of the sessions): **6.371 µW** (limit 10 µW). Eligible: **yes**.

Layout: 180 754 standard cells with 1.711 mm² of area, on a die of 5.96 mm² at 20 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 118.28 ns, hold 0.36 ns. Over all nine corners: setup 116.95 ns (max_ss_100C_1v60), hold 0.02 ns (max_ff_n40C_1v95).

Place and route: run u20 accepted after 78 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 1 clock pin and 0 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 1 clock pin and 0 pins of memory blocks, of 3058 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| clk | port | max_ss_100C_1v60 | 1.494 | 0.750 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.8044 | 0.812 | 0.796 | yes | yes | -0.002 | -0.002 |
| indy_20160630_01 | 0.6585 | 0.572 | 0.745 | yes | yes | 0.000 | 0.000 |
| indy_20170131_02 | 0.7712 | 0.773 | 0.770 | yes | yes | 0.000 | 0.000 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 7.086 | 0.675 | 28.345 | 90.1 | 21.4 | yes |
| indy_20160630_01 | 5.974 | 0.675 | 23.894 | 72.3 | 22.0 | yes |
| indy_20170131_02 | 6.054 | 0.676 | 24.216 | 71.6 | 21.6 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 90.1 | 86.3 | 18.01 | 17.25 |
| indy_20160630_01 | 72.3 | 69.9 | 14.45 | 13.99 |
| indy_20170131_02 | 71.6 | 69.8 | 14.33 | 13.96 |

Lint of the Verilog files outside rtl/gen/: nothing to inspect.
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
