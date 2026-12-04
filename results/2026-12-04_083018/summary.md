# Test run 2026-12-04T08:30:18

- Driver: `driver/` at `4f88558`, `vulkan.radeon.so` SHA-256 `7d9537e8f875cbd1`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 45.0 °C at the start

| Test | stock | radv |
|---|---|---|
| alu | pass (gpu 28.4 ms) | pass (gpu 28.4 ms) |
| bandwidth | pass (device 1.6 ms) | pass (device 2.9 ms) |
| fill | pass (device 1.4 ms) | pass (device 1.6 ms) |
| draws | pass (device 0.9 ms) | pass (device 1.6 ms) |
| compile | pass (device 2.3 ms) | pass (device 1.4 ms) |

## Performance

Median of 7 runs after at least 250 ms of warm-up, timed with GPU timestamps.

| Metric | stock | radv | radv vs stock |
|---|---|---|---|
| FP32 throughput, GFLOPS | 2.42e+03 | 2.42e+03 | 1.00x worse |
| Shader copy, GB/s | 34.6 | 34.6 | 1.00x worse |
| vkCmdCopyBuffer, GB/s | 36 | 34.6 | 0.96x worse |
| Opaque fill at 1080p, Gpixel/s | 25.5 | 25.3 | 0.99x worse |
| Blended fill at 1080p, Gpixel/s | 12.8 | 12.8 | 1.00x worse |
| CPU per draw, µs | 0.199 | 0.209 | 0.95x worse |
| CPU per draw with a pipeline switch, µs | 0.461 | 0.545 | 0.85x worse |
| GPU per draw, µs | 0.144 | 0.191 | 0.75x worse |
| GPU per draw with a pipeline switch, µs | 0.359 | 0.35 | 1.03x better |
| Shader pipeline compile, ms (median of 16) | 12.5 | 4.31 | 2.90x better |
| First pipeline compile, ms | 17.1 | 5.18 | 3.31x better |

GPU temperature before each test: 44-53 °C.
