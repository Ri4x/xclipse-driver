# Test run 2026-12-04T09:05:03

- Driver: `driver/` at `4f88558+changes`, `vulkan.radeon.so` SHA-256 `b8c9f063f188fcb3`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 36.0 °C at the start

| Test | radv |
|---|---|
| draws | pass (device 1.8 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | radv |
|---|---|
| CPU per draw, µs | 0.186 |
| CPU per draw with a pipeline switch, µs | 0.597 |
| GPU per draw, µs | 0.121 |
| GPU per draw with a pipeline switch, µs | 0.362 |

GPU temperature before each test: 36-36 °C.
