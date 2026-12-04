# Test run 2026-12-04T09:05:38

- Driver: `driver/` at `4f88558+changes`, `vulkan.radeon.so` SHA-256 `b8c9f063f188fcb3`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 39.0 °C at the start

| Test | stock | radv |
|---|---|---|
| draws | pass (device 1.8 ms) | pass (device 1.5 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | stock | radv | radv vs stock |
|---|---|---|---|
| CPU per draw, µs | 0.223 | 0.159 | 1.40x better |
| CPU per draw with a pipeline switch, µs | 0.517 | 0.576 | 0.90x worse |
| GPU per draw, µs | 0.144 | 0.191 | 0.75x worse |
| GPU per draw with a pipeline switch, µs | 0.394 | 0.355 | 1.11x better |

GPU temperature before each test: 38-39 °C.
