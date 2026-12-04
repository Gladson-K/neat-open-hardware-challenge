# Leaderboard

Prizes are being awarded for new records.

**Current record: 0.7259 at 5.99 µW (baseline).** The next record needs a score of 0.736 or more, or at least the record's score at 5.38 µW or less. The comparison uses the unrounded numbers.

## Records

The records, in the order in which they were set. The last row is the current record. A record is an eligible entry that scores at least 0.01 above the record before it, or that matches its score with at most 90 % of its power ([RULES.md](RULES.md), section 3). A provisional record can still be replaced by a submission that arrived before it and waits for its evaluation.

| evaluated | team | design | score R² | power µW | cells | area mm² (utilisation) | clock | improvement |
|---|---|---|---|---|---|---|---|---|
| 2026-11-30 | baseline | [recurrent SNN 96-256-2, hardwired hidden layers, read-out in flip-flops](submissions/baseline/) | 0.7259 | 5.99 | 260 250 | 7.13 (20 %) | 5 MHz | first record |

## Other eligible entries

Every other eligible entry, ordered by score. Different approaches have merit beyond the score. All of them are published, and all teams are invited to the summary paper.

| evaluated | team | design | score R² | power µW | cells | area mm² (utilisation) | clock |
|---|---|---|---|---|---|---|---|
| 2026-11-30 | alternative baseline † | [recurrent SNN 96-96-2, input weights of 80 neurons in SRAM22, latch read-out](submissions/alternative_baseline/) | 0.6489 | 7.59 | 61 831 | 2.98 (20 %) | 5 MHz |

† entry of the organisers: listed, sets no record and wins no prize.

## Received submissions

Every submission we received, newest first. A team has one submission waiting at a time: a newer one replaces it.

| received (UTC) | team | status |
|---|---|---|
| 2026-12-04 08:40:45 | MASIHA | waiting |
| 2026-12-04 06:59:15 | smallwave | in evaluation |
| 2026-12-03 13:34:19 | J.d'Arc | in evaluation |

## How to read the columns

- **score R²**: the mean R² over the test blocks of the three sessions.
- **power µW**: the average power over the first 5000 test bins, the mean of the three sessions.
- **cells**: the standard cells of the layout, tap and fill cells not counted.
- **area**: the area of the die, with the utilisation at which it was placed.
- **clock**: the clock frequency while the circuit works.

The name of a design links to its evaluated files and to the report of its evaluation.
