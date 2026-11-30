# Evaluation: baseline

| | |
|---|---|
| team | baseline |
| design | recurrent SNN 96-256-2, hardwired hidden layers, read-out in flip-flops |
| source | this repository |
| evaluated on | 2026-11-30 with challenge repository `v1.0` |
| score (mean test R²) | 0.7259 |
| average power | 5.99 µW |
| cells | 260 250 |
| area of the die | 7.13 mm² at 20 % utilisation |
| eligible | yes (the baseline: the first record, which wins no prize) |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

`models_amd_cpu/` holds the networks that the same pipeline trained on a computer with an AMD processor, for comparison.
The evaluation did not use them.
