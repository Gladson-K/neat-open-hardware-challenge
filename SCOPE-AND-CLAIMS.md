# Scope and claims

## Scope

This repository is an open research benchmark for digital neural decoders. It is not a medical device,
is not for human implantation, and is not used for clinical diagnosis or treatment. It uses public
non-human-primate recordings and a simulation-only open-source flow. The circuit is placed and routed
for power measurement; it is not fabricated.

## Not in scope

- human implantation, human clinical use, or human neural/health data;
- stimulation, prosthetics, robots, or any powered actuation;
- medical-device manufacture, sterilisation, biocompatibility, or clinical validation;
- autonomous safety functions;
- certification or regulatory approval.

## Approved claims

Claims must be tied to a reproducible run in this repository: R² on the named recordings, simulated
average power, area, timing, and engineering observations. Report the exact commit, tool versions,
data split, and command.

## Prohibited claims

Do not state or imply that a design is clinically validated, medically approved, implant-ready, safe,
zero-risk, certified, or suitable for autonomous prosthetic control. Do not present benchmark R² or
simulated microwatts as evidence of physiological safety or clinical benefit.

## Stage change

Any proposal to add human data, implant firmware, or actuation must first update `VERSION.md`,
`FEATURE.md`, the workspace risk register, and the A1/A2 evidence pack. Publication does not imply
approval.
