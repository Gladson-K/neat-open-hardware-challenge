# Feature matrix

Every feature is gated. `PASS` requires linked evidence and named human sign-off. Any feature that
touches human data, implant firmware, or powered actuation starts as `NOT APPROVED` until the A1/A2
evidence pack exists.

| ID | Feature | v0.1 | v0.2 | v0.3 | v0.4 | v0.5 | v1.0 | Tier | Acceptance evidence |
|---|---|---|---|---|---|---|---|---|---|
| F01 | Spike-to-velocity decoder | PASS | PASS | PASS | PASS | PASS | A1 | Bit-exact RTL/model; R² report |
| F02 | Fixed-point/SNN optimisation | N/A | PASS | PASS | PASS | PASS | B | Quantisation report; no test leakage |
| F03 | Clock gating and sleep | N/A | PASS | PASS | PASS | PASS | B | Power measurement; timing clean |
| F04 | ASIC hardening/power report | N/A | PASS | PASS | PASS | PASS | B | `flow/harden.sh` + `flow/measure.sh` |
| F05 | Bench replay harness | N/A | N/A | PASS | PASS | PASS | B | Recorded-data HIL replay |
| F06 | Open neural front-end integration | N/A | N/A | PASS | PASS | PASS | B/A1 | Interface, provenance, threat model |
| F07 | Isolated actuator + safety monitor | N/A | N/A | N/A | PASS | PASS | A2 | E-stop, watchdog, limits, fault injection |
| F08 | Signed firmware/model updates + SBOM | N/A | N/A | PASS | PASS | PASS | A2 | Secure boot, anti-rollback, hash-pinned artefacts |
| F09 | Implant packaging/thermal/EMC/biocompat | N/A | N/A | N/A | N/A | NOT APPROVED | A1 | Qualified evidence pack |
| F10 | Human data governance | N/A | N/A | N/A | N/A | NOT APPROVED | A1 | DPIA, ethics, consent, retention |
| F11 | Clinical/regulatory evidence | N/A | N/A | N/A | N/A | N/A | A1+A2 | External qualified review |

## Row contract

A feature is not complete unless its row has: owner, exact data used, test command, result, artifact
hash, residual risk, rollback or monitoring action, and human approver. `N/A` means deliberately out
of scope for that version. `NOT APPROVED` means the feature may be modelled but not released or used.

## Current challenge boundary

The public challenge evaluates digital decoders on public non-human-primate recordings. It does not
cover human data, stimulation, implant manufacture, clinical use, or powered actuation. Those are
separate, gated programmes.
