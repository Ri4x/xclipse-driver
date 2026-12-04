# Test run 2026-12-04T09:00:45

- Driver: `driver/` at `4f88558`, `vulkan.radeon.so` SHA-256 `7d9537e8f875cbd1`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 40.0 °C at the start

| Test | radv |
|---|---|
| draws | pass (device 1.6 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | radv |
|---|---|
| CPU per draw, µs | 0.198 |
| CPU per draw with a pipeline switch, µs | 0.595 |
| GPU per draw, µs | 0.191 |
| GPU per draw with a pipeline switch, µs | 0.362 |

GPU temperature before each test: 39-39 °C.
