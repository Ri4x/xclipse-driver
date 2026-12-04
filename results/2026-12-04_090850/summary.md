# Test run 2026-12-04T09:08:50

- Driver: `driver/` at `4f88558+changes`, `vulkan.radeon.so` SHA-256 `21549b5c538d29a4`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 37.0 °C at the start

| Test | radv |
|---|---|
| draws | pass (device 1.9 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | radv |
|---|---|
| CPU per draw, µs | 0.215 |
| CPU per draw with a pipeline switch, µs | 0.587 |
| GPU per draw, µs | 0.191 |
| GPU per draw with a pipeline switch, µs | 0.407 |

GPU temperature before each test: 38-38 °C.
