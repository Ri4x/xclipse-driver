# Test run 2026-12-04T09:06:16

- Driver: `driver/` at `4f88558+changes`, `vulkan.radeon.so` SHA-256 `b8c9f063f188fcb3`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 38.0 °C at the start

| Test | radv |
|---|---|
| draws | pass (device 1.9 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | radv |
|---|---|
| CPU per draw, µs | 0.223 |
| CPU per draw with a pipeline switch, µs | 0.565 |
| GPU per draw, µs | 0.191 |
| GPU per draw with a pipeline switch, µs | 0.324 |

GPU temperature before each test: 38-38 °C.
