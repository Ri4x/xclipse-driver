# Native comparison 2026-12-04T10:12:35

Fixed performance mode: True. CPU affinity: 9.
Start-temperature limit: 50.0 C. AB/BA pairs: 6 per candidate/test.
Shader disk cache is disabled. Each timed microbenchmark also warms up internally.
Positive gain means faster. Ranges are the observed paired gains, not confidence intervals.
No game-FPS inference is made from these driver timings.

| Candidate | Test / metric | Valid pairs | Baseline median | Candidate median | Paired gain median | Paired range |
|---|---|---:|---:|---:|---:|---:|
| repeat | CPU per draw, µs | 6 | 0.6805 | 0.6890 | -1.00% | -5.02..+2.02% |
| repeat | CPU per draw with a pipeline switch, µs | 6 | 0.9595 | 0.9815 | -0.77% | -6.00..+2.23% |
| repeat | GPU per draw, µs | 6 | 0.1210 | 0.1210 | +0.00% | +0.00..+0.00% |
| repeat | GPU per draw with a pipeline switch, µs | 6 | 0.4370 | 0.4390 | +0.94% | -4.76..+6.52% |
| repeat | CPU per direct draw, no per-draw state, µs | 6 | 0.6650 | 0.6555 | +0.52% | -5.49..+3.96% |
| repeat | GPU per direct draw, no per-draw state, µs | 6 | 0.0910 | 0.0910 | +0.00% | +0.00..+0.00% |
| repeat | CPU per draw with push constants, µs | 6 | 0.6840 | 0.6810 | +0.93% | -6.87..+9.00% |
| repeat | GPU per draw with push constants, µs | 6 | 0.1210 | 0.1210 | +0.00% | +0.00..+0.00% |
| repeat | CPU per draw, descriptor bound once, µs | 6 | 0.6485 | 0.6555 | -3.12% | -7.00..+10.93% |
| repeat | GPU per draw, descriptor bound once, µs | 6 | 0.0910 | 0.0910 | +0.00% | +0.00..+0.00% |
| repeat | CPU per draw, descriptor rebound, µs | 6 | 0.7080 | 0.7060 | -1.64% | -7.33..+7.87% |
| repeat | GPU per draw, descriptor rebound, µs | 6 | 0.1130 | 0.1130 | +0.00% | +0.00..+0.00% |
| repeat | CPU per indirect draw packet, µs | 6 | 0.0015 | 0.0015 | +0.00% | -50.00..+100.00% |
| repeat | GPU per indirect draw packet, µs | 6 | 0.0830 | 0.0830 | +0.00% | +0.00..+0.00% |

## Attempts

| Pair | Test | Variant | Status | GPU MHz range | X4 MHz range | GPU C range |
|---|---|---|---|---|---|---|
| 1/repeat | draws | instrumented | pass | 0.0..400.0 | 1632.0..1632.0 | 41.0..42.0 |
| 1/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 41.0..42.0 |
| 2/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 40.0..41.0 |
| 2/repeat | draws | instrumented | pass | 0.0..400.0 | 1632.0..1632.0 | 39.0..41.0 |
| 3/repeat | draws | instrumented | pass | 0.0..400.0 | 1632.0..1632.0 | 39.0..40.0 |
| 3/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 39.0..41.0 |
| 4/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 39.0..41.0 |
| 4/repeat | draws | instrumented | pass | 0.0..400.0 | 1632.0..1632.0 | 39.0..41.0 |
| 5/repeat | draws | instrumented | pass | 0.0..400.0 | 1632.0..1632.0 | 40.0..42.0 |
| 5/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 40.0..42.0 |
| 6/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 40.0..41.0 |
| 6/repeat | draws | instrumented | pass | 0.0..400.0 | 1632.0..1632.0 | 39.0..40.0 |
