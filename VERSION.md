# Version roadmap

Status: research benchmark roadmap. This repository is not a medical device, is not for human
implantation, and does not contain a safety function. The v0.x stages are simulation/replay designs.
Later stages are gated research plans, not product releases.

Tier policy: the challenge is Tier B by default. Any committed human implant/product plan is Tier A1
(medical/health). Any powered prosthetic or robot actuation is Tier A2 (physical safety). A combined
implant plus actuator product requires A1 and A2 gates.

## Version table

| Version | Branch | Scope | Tier | Exit gate |
|---|---|---|---|---|
| v0.1 | `dev/version0.1` | Reproducible challenge entry; simulation only | B | Eligible submission, bit-exact RTL, score/power report, no overclaims |
| v0.2 | `dev/version0.2` | Fixed-point/event-driven decoder optimisation | B | Bit-exact model/RTL, timing and power measured, target R²/power met |
| v0.3 | `dev/version0.3` | Bench replay with open neural front end; recorded data only | B + safety baseline | Replay/HIL pass, isolation plan, threat model |
| v0.4 | `dev/version0.4` | External prosthetic/robot actuator bench model | A2 | Hazard analysis, independent E-stop, limits, fault injection |
| v0.5 | `dev/version0.5` | Implant research model/spec; not for human use | A1 | AIA, model card, DPIA/ethics, thermal/EMC/biocompatibility plan |
| v1.0 | `dev/version1.0` | Regulated product programme; not a release without external review | A1 + A2 | MDR/AI Act/machinery/CRA route, QMS, clinical evidence, sign-off |

## Per-version gate record

Every version entry must state:

- intended use, users, environment, and explicit exclusions;
- risk tier and reclassification triggers;
- data classes, provenance, licence, ethics/consent, DPIA where applicable;
- model/architecture card and bit-exact or simulation evidence;
- security evidence: SBOM, hashes, signing, secret scan, no new egress;
- safety evidence where actuation is involved: hazards, safe state, limits, E-stop, watchdog;
- claims register and approved language;
- named human approver and date;
- rollback and monitoring plan.

## Claims boundary

Approved language is limited to benchmark accuracy, simulation power, area, latency, and engineering
lessons on the named recordings. Do not describe this repository as clinically validated, medically
approved, implant-ready, safe, certified, or suitable for autonomous prosthetic control.

## Release rule

No v0.x stage may use human neural/health data or drive a physical actuator. A change of intended use
requires the matching A1/A2 evidence pack before implementation, not after publication.


## Branch layout

```text
main
  <- develop
       <- dev/version0.1
       <- dev/version0.2
       <- dev/version0.3
       <- dev/version0.4
       <- dev/version0.5
       <- dev/version1.0
```

`develop` integrates every version branch. `main` receives `develop` only after the integrated test
suite passes. Version branches are simulation/design gates, not production releases.

## Test evidence

Run the integrated suite on `develop`:

```bash
PATH="$PATH" tests/run.sh
```

The suite checks the roadmap/claims docs, submission schema, decoder interface, v0.2 bit-exact
model/RTL, v0.3 replay contract, v0.4 safety monitor, v0.5 implant gates, and v1.0 release gates.
Icarus-dependent tests skip when `iverilog`/`vvp` are not installed.
