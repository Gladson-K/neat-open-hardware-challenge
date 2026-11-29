# Evaluation: baseline

| | |
|---|---|
| team | baseline |
| design | recurrent SNN 96-256-2, hardwired hidden layers, read-out in flip-flops |
| source | this repository |
| evaluated on | 2026-11-28 with challenge repository `v1.0` |
| score (mean test R²) | 0.7259 |
| average power | 5.99 µW |
| cells | 260 276 |
| area of the die | 7.13 mm² at 20 % utilisation |
| eligible | yes (the baseline: the first record, which wins no prize) |

The files of this folder are the evaluated submission. `evaluation/` holds the full report (`report.md`), the results per session (`results.json`) and the result of our retraining on the sandbox data (`regenerate.json`).

After the evaluation, `pipeline/run_pipeline.sh` got the two lines that hold the maths libraries to the AVX2
instructions ([FAQ.md](../../FAQ.md#the-evaluation)). With them, the pipeline trains the same files, and
`regenerate.json` is the retraining with them. We also added `models_amd_cpu/`, the networks that the same pipeline
trained on a computer with an AMD processor, for comparison. The evaluation did not use them.
