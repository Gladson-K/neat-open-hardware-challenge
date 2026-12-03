# v0.4 external actuator design

Simulation-only external prosthetic/robot actuator controller. The decoder is advisory only; this
module cannot command actuator power directly and cannot clear the independent safety monitor.

## Safety architecture

```text
decoder frame -> staleness/range check -> velocity limit -> force limit -> isolated controller
                                              |
                                      independent SafetyMonitor
                                      (E-stop, fault latch, watchdog)
                                              |
                                         safe output 0
```

## Implemented

- separate `SafetyMonitor` owns enable, fault, and latched E-stop state;
- decoder frames cannot clear faults or E-stops;
- watchdog rejects missing/stale frames;
- hard position, velocity, force, and temperature limits;
- non-finite decoder commands trip;
- simple mass/damper plant for bench tests.

## Test

```bash
python3 -m unittest discover -s designs/v0.4-external-actuator/tests -p 'test_*.py' -v
```

## A2 evidence boundary

This branch is a software safety model, not a physical actuator, HIL rig, or certified safety system.
Before any powered hardware, add hazard analysis/FMEA, safety case, independent E-stop wiring,
current/force sensors, isolation, fault injection, and qualified sign-off.
