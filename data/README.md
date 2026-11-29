# Data

Get and prepare the recordings, from the root of the repository:

    data/download.sh     # the three recordings from Zenodo, 1.5 GB
    data/make_all.sh     # prepares them, a few seconds

| Script | What it does |
|---|---|
| `download.sh` | fetches the three Indy sessions (`.mat`, 1.5 GB) from Zenodo record 583331 into `raw/` and checks their MD5 sums |
| `prepare_data.py` | prepares a session exactly as NeuroBench does: bins of 4 ms, one bit per channel and bin, the velocity as label, and the split into training, validation and test blocks by reach segments → `prepared/<session>.npz` |
| `make_stream.py` | writes the stream that the testbench reads, from a block of a session (`--block`, `--start`, `--n_bins`, `--empty`) |
| `make_sandbox.py` | writes a copy of a session without its test block: there the labels are NaN and the spikes zero (`sandbox/`). We run every pipeline again on these copies |
| `make_all.sh` | runs the three Python scripts on the downloaded files: `prepared/`, `sandbox/` and the standard streams `streams/<session>/test_full.hex`, `test_w5000.hex`, `test_empty_w5000.hex` |

`prepared/<session>.npz` holds `spikes` (T × 96, uint8), `vel` (T × 2, float32, in millimetres per bin),
`ind_train`, `ind_val`, `ind_test` (the bin indices of the three blocks, each one contiguous range), `t` (the bin
times) and `n_segments`. A pipeline may read the training and validation blocks only
([RULES.md](../RULES.md), section 5).

| session | duration | reach segments | train / val / test bins | active channels per bin, test block |
|---|---|---|---|---|
| indy_20160622_01 | 41 min | 972 | 373 048 / 106 627 / 132 745 | 7.9 |
| indy_20160630_01 | 24 min | 1025 | 172 473 / 85 892 / 107 444 | 4.9 |
| indy_20170131_02 | 14 min | 637 | 100 434 / 51 445 / 52 116 | 3.7 |

The split is by reach segments (50 / 25 / 25 % of the segments), so the bin counts are not exactly in that ratio.
