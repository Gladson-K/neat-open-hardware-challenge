# Evaluation: alternative baseline

| | |
|---|---|
| team | alternative baseline |
| design | recurrent SNN 96-96-2, input weights of 80 neurons in SRAM22, latch read-out |
| source | this repository |
| evaluated on | 2026-11-27 with challenge repository `v1.0` |
| score (mean test R²) | 0.6489 |
| average power | 7.59 µW |
| cells | 61 831 |
| area of the die | 2.98 mm² at 20 % utilisation |
| eligible | yes (an entry of the organisers: listed, sets no record and wins no prize) |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

After the evaluation we added `models_amd_cpu/` and `models_gpu/`, the networks that the same pipeline trained on a
computer with an AMD processor and on our GPU, for comparison, and their R² to a comment in `pipeline/run_pipeline.sh`.
The evaluation did not use them.
