# Evaluation: MASIHA: hybrid: 4-bit filter-bank network + two sparse spiking networks, one read-out

Score (mean test R²): **0.7628**. Average power (mean of the sessions): **8.627 µW** (limit 10 µW). Eligible: **yes**.

Layout: 265 819 standard cells with 2.457 mm² of area, on a die of 8.71 mm² at 20 % utilisation. Hold margin of the timing repair: 0.3 ns. Worst slack at the typical corner (tt, 1.8 V, 25 °C): setup 116.33 ns, hold 0.38 ns. Over all nine corners: setup 97.81 ns (max_ss_100C_1v60), hold 0.10 ns (max_ff_n40C_1v95).

Place and route: run u20 accepted after 113 min.

Slow signal edges (slew violations) on clock pins and on pins of memory blocks, at the nine corners. They are reported and do not reject a layout. Found: 1 clock pin and 0 pins of memory blocks with a violation at one corner or more. At the typical corner with nominal parasitics: 1 clock pin and 0 pins of memory blocks, of 1807 pins with a violation in the whole design. The worst, each at its worst corner:

| pin | cell | corner | slew ns | limit ns |
|---|---|---|---|---|
| clk | port | max_ss_100C_1v60 | 2.015 | 0.750 |

Accuracy and checks, on the whole test block (the empty-stream check and the zero-image run on 5000 bins; the zero-image R² is information for the committee):

| session | R² | R² x | R² y | synthesis view = RTL | real time | empty R² | zero-image R² |
|---|---|---|---|---|---|---|---|
| indy_20160622_01 | 0.8173 | 0.824 | 0.811 | yes | yes | -0.002 | -0.002 |
| indy_20160630_01 | 0.6868 | 0.601 | 0.772 | yes | yes | 0.000 | 0.000 |
| indy_20170131_02 | 0.7843 | 0.787 | 0.781 | yes | yes | -0.001 | 0.000 |

Power, on the first 5000 test bins of the routed circuit:

| session | power µW | leakage µW | energy/bin nJ | cycles/bin | latency max µs | routed circuit = RTL |
|---|---|---|---|---|---|---|
| indy_20160622_01 | 9.743 | 0.984 | 38.971 | 90.1 | 21.4 | yes |
| indy_20160630_01 | 7.996 | 0.984 | 31.985 | 72.7 | 23.2 | yes |
| indy_20170131_02 | 8.143 | 0.985 | 32.572 | 72.4 | 20.8 | yes |

Activity per bin: the power window (the routed circuit, first 5000 bins) and the whole test block (the synthesis view).

| session | cycles/bin window | cycles/bin block | active µs/bin window | active µs/bin block |
|---|---|---|---|---|
| indy_20160622_01 | 90.1 | 86.1 | 18.02 | 17.22 |
| indy_20160630_01 | 72.7 | 70.4 | 14.53 | 14.07 |
| indy_20170131_02 | 72.4 | 70.8 | 14.47 | 14.15 |

Lint of the Verilog files outside rtl/gen/: nothing to inspect.
Files over 1 MB or binary in pipeline/ and in rtl/ outside rtl/gen/, for the committee: none.
Our retraining on the sandbox data: indy_20160622_01 identical, indy_20160630_01 identical, indy_20170131_02 identical.
