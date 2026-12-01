# Results: nord4-mt (android)

- Date: 2026-12-01 22:11
- Mandelbrot threads: 8
- Pause before each benchmark: 30 s
- C/C++ compiler: clang version 21.1.8 / clang version 21.1.8; Goose: pre-translated C (translated.c) compiled here
- hyperfine 2.0.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## mandelbrot small (2000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 135.1 ms | ±8.0% | 1.00 | 3792 |
| cpp | 139.2 ms | ±9.4% | 1.03 | 4712 |
| rust | 151.2 ms | ±5.3% | 1.12 | 4268 |
| zig | 123.1 ms | ±9.9% | 0.91 | 2840 |
| go | 138.4 ms | ±10.3% | 1.02 | 6108 |
| goose | 156.4 ms | ±8.5% | 1.16 | 3812 |

## mandelbrot medium (8000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 999.1 ms | ±1.8% | 1.00 | 3884 |
| cpp | 999.8 ms | ±2.1% | 1.00 | 4760 |
| rust | 1.235 s | ±1.8% | 1.24 | 4196 |
| zig | 1.196 s | ±1.4% | 1.20 | 2840 |
| go | 1.419 s | ±1.9% | 1.42 | 6244 |
| goose | 1.201 s | ±2.3% | 1.20 | 3756 |

## mandelbrot large (24000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 9.389 s | ±3.0% | 1.00 | 3760 |
| cpp | 9.411 s | ±0.3% | 1.00 | 4824 |
| rust | 11.538 s | ±0.3% | 1.23 | 4204 |
| zig | 11.504 s | ±0.3% | 1.23 | 2840 |
| go | 13.631 s | ±0.3% | 1.45 | 6232 |
| goose | 11.400 s | ±0.4% | 1.21 | 3836 |

## Binary size (bytes, not stripped)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| mandelbrot | 7688 | 50360 | 596360 | 3925056 | 2548992 | 30904 |
