# Native comparison 2026-12-04T09:45:01

Fixed performance mode: True. CPU affinity: 9.
Start-temperature limit: 50.0 C. AB/BA pairs: 6 per candidate/test.
Shader disk cache is disabled. Each timed microbenchmark also warms up internally.
Positive gain means faster. Ranges are the observed paired gains, not confidence intervals.
No game-FPS inference is made from these driver timings.

| Candidate | Test / metric | Valid pairs | Baseline median | Candidate median | Paired gain median | Paired range |
|---|---|---:|---:|---:|---:|---:|
| repeat | CPU per draw, µs | 6 | 0.0815 | 0.0820 | -1.21% | -32.93..+2.44% |
| repeat | CPU per draw with a pipeline switch, µs | 6 | 0.4820 | 0.4875 | -2.98% | -31.94..+2.95% |
| repeat | GPU per draw, µs | 6 | 0.1210 | 0.1210 | +0.00% | -60.33..+0.00% |
| repeat | GPU per draw with a pipeline switch, µs | 6 | 0.4350 | 0.4460 | -3.33% | -61.68..+2.47% |
| repeat | CPU per direct draw, no per-draw state, µs | 6 | 0.0565 | 0.0570 | -2.57% | -3.51..+1.79% |
| repeat | GPU per direct draw, no per-draw state, µs | 6 | 0.0910 | 0.0910 | +0.00% | -1.10..+0.00% |
| repeat | CPU per draw with push constants, µs | 6 | 0.0825 | 0.0820 | +0.61% | -1.20..+3.66% |
| repeat | GPU per draw with push constants, µs | 6 | 0.1210 | 0.1210 | +0.00% | +0.00..+0.00% |
| repeat | CPU per draw, descriptor bound once, µs | 6 | 0.0565 | 0.0570 | +0.00% | -5.08..+1.79% |
| repeat | GPU per draw, descriptor bound once, µs | 6 | 0.0910 | 0.0910 | +0.00% | +0.00..+0.00% |
| repeat | CPU per draw, descriptor rebound, µs | 6 | 0.0930 | 0.0940 | +0.00% | -1.06..+0.00% |
| repeat | GPU per draw, descriptor rebound, µs | 6 | 0.1130 | 0.1130 | +0.00% | +0.00..+0.00% |
| repeat | CPU per indirect draw packet, µs | 5 | 0.0010 | 0.0010 | +0.00% | -50.00..+100.00% |
| repeat | GPU per indirect draw packet, µs | 6 | 0.0830 | 0.0830 | +0.00% | -1.20..+0.00% |

## Attempts

| Pair | Test | Variant | Status | GPU MHz range | X4 MHz range | GPU C range |
|---|---|---|---|---|---|---|
| 1/repeat | draws | baseline | pass | 0.0..400.0 | 1632.0..1632.0 | 47.0..49.0 |
| 1/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 48.0..48.0 |
| 2/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 47.0..48.0 |
| 2/repeat | draws | baseline | pass | 0.0..400.0 | 1632.0..1632.0 | 46.0..47.0 |
| 3/repeat | draws | baseline | pass | 400.0..1000.0 | 1632.0..2784.0 | 48.0..57.0 |
| 3/repeat | draws | repeat | pass | 400.0..400.0 | 1632.0..1632.0 | 47.0..48.0 |
| 4/repeat | draws | repeat | pass | 400.0..400.0 | 1632.0..1632.0 | 47.0..48.0 |
| 4/repeat | draws | baseline | pass | 400.0..400.0 | 1632.0..1632.0 | 48.0..49.0 |
| 5/repeat | draws | baseline | pass | 400.0..900.0 | 1632.0..2688.0 | 50.0..54.0 |
| 5/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 46.0..47.0 |
| 6/repeat | draws | repeat | pass | 0.0..400.0 | 1632.0..1632.0 | 46.0..48.0 |
| 6/repeat | draws | baseline | pass | 0.0..400.0 | 1632.0..1632.0 | 46.0..48.0 |
