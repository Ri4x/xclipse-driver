# Test run 2026-12-04T09:22:33

- Driver: `driver/` at `4f88558`, `vulkan.radeon.so` SHA-256 `7d9537e8f875cbd1`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 35.0 °C at the start

| Test | stock | radv |
|---|---|---|
| draws | pass (device 3.9 ms) | pass (device 1.9 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | stock | radv | radv vs stock |
|---|---|---|---|
| CPU per draw, µs | 0.215 | 0.234 | 0.92x worse |
| CPU per draw with a pipeline switch, µs | 0.502 | 0.593 | 0.85x worse |
| GPU per draw, µs | 0.144 | 0.191 | 0.75x worse |
| GPU per draw with a pipeline switch, µs | 0.357 | 0.406 | 0.88x worse |
| CPU per direct draw, no per-draw state, µs | 0.086 | 0.197 | 0.44x worse |
| GPU per direct draw, no per-draw state, µs | 0.023 | 0.144 | 0.16x worse |
| CPU per draw with push constants, µs | 0.216 | 0.291 | 0.74x worse |
| GPU per draw with push constants, µs | 0.144 | 0.191 | 0.75x worse |
| CPU per draw, descriptor bound once, µs | 0.111 | 0.227 | 0.49x worse |
| GPU per draw, descriptor bound once, µs | 0.029 | 0.144 | 0.20x worse |
| CPU per draw, descriptor rebound, µs | 0.217 | 0.292 | 0.74x worse |
| GPU per draw, descriptor rebound, µs | 0.132 | 0.179 | 0.74x worse |
| CPU per indirect draw packet, µs | 0.001 | 0.002 | 0.50x worse |
| GPU per indirect draw packet, µs | 0.098 | 0.095 | 1.03x better |

GPU temperature before each test: 35-35 °C.
