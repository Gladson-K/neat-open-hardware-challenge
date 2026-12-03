# v0.3 bench replay design

Offline replay harness for recorded public/NHP data only. It enforces a bench contract before any
future HIL or actuation work.

## Design

- Input: JSONL replay records `{"channels":[...], "t_ns":...}`.
- Adapter: `TwoTimescaleDecoder` wraps the v0.2 bit-exact model.
- Checks: channel range, event budget, monotonic time, watchdog freshness, output shape, overrun.
- No network, no human data, no actuation, no hardware control outputs.

## Test

```bash
python3 -m unittest discover -s designs/v0.3-bench-replay/tests -p 'test_*.py' -v
```

## Evidence boundary

This stage proves the replay contract in simulation. It does not prove HIL timing on physical front
ends, electrical isolation, or clinical safety.
