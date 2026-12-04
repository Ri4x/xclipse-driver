# Test run 2026-12-04T09:23:56

- Driver: `driver/` at `4f88558`, `vulkan.radeon.so` SHA-256 `7d9537e8f875cbd1`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 35.0 °C at the start

| Test | radv | stock |
|---|---|---|
| draws | pass (device 1.9 ms) | pass (device 1.5 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | radv | stock | stock vs radv |
|---|---|---|---|
| CPU per draw, µs | 0.229 | 0.165 | 0.72x worse |
| CPU per draw with a pipeline switch, µs | 0.576 | 0.507 | 0.88x worse |
| GPU per draw, µs | 0.191 | 0.144 | 0.75x worse |
| GPU per draw with a pipeline switch, µs | 0.325 | 0.406 | 1.25x better |
| CPU per direct draw, no per-draw state, µs | 0.178 | 0.091 | 0.51x worse |
| GPU per direct draw, no per-draw state, µs | 0.144 | 0.029 | 0.20x worse |
| CPU per draw with push constants, µs | 0.166 | 0.217 | 1.31x better |
| GPU per draw with push constants, µs | 0.121 | 0.144 | 1.19x better |
| CPU per draw, descriptor bound once, µs | 0.177 | 0.125 | 0.71x worse |
| GPU per draw, descriptor bound once, µs | 0.091 | 0.029 | 0.32x worse |
| CPU per draw, descriptor rebound, µs | 0.206 | 0.216 | 1.05x better |
| GPU per draw, descriptor rebound, µs | 0.113 | 0.132 | 1.17x better |
| CPU per indirect draw packet, µs | 0.002 | 0.001 | 0.50x worse |
| GPU per indirect draw packet, µs | 0.083 | 0.098 | 1.18x better |

GPU temperature before each test: 34-35 °C.
