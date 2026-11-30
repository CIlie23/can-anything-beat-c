# Results: unoq (linux)

- Date: 2026-11-30 20:06
- Mandelbrot threads: 4
- Pause before each benchmark: 30 s
- C/C++ compiler: gcc (Debian 14.2.0-19) 14.2.0 / g++ (Debian 14.2.0-19) 14.2.0; Goose: pre-translated C (translated.c) compiled here
- hyperfine 1.19.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.1 ms | ±10.7% | 1.00 | 804 |
| cpp | 2.1 ms | ±11.1% | 0.99 | 804 |
| rust | 3.3 ms | ±12.4% | 1.56 | 1616 |
| zig | 1.5 ms | ±14.7% | 0.73 | 804 |
| go | 3.7 ms | ±17.4% | 1.76 | 3028 |
| goose | 2.6 ms | ±12.1% | 1.26 | 1260 |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 507.6 ms | ±0.1% | 1.00 | 1260 |
| cpp | 506.7 ms | ±0.3% | 1.00 | 1260 |
| rust | 270.3 ms | ±0.4% | 0.53 | 1556 |
| zig | 413.0 ms | ±0.5% | 0.81 | 804 |
| go | 961.1 ms | ±0.2% | 1.89 | 3564 |
| goose | 500.5 ms | ±0.4% | 0.99 | 1400 |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.503 s | ±0.0% | 1.00 | 1260 |
| cpp | 2.494 s | ±0.2% | 1.00 | 1260 |
| rust | 1.316 s | ±0.1% | 0.53 | 1556 |
| zig | 2.028 s | ±0.0% | 0.81 | 804 |
| go | 4.779 s | ±0.1% | 1.91 | 3564 |
| goose | 2.468 s | ±0.2% | 0.99 | 1400 |

## nbody large (20000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 9.988 s | ±0.0% | 1.00 | 1260 |
| cpp | 9.956 s | ±0.2% | 1.00 | 1260 |
| rust | 5.241 s | ±0.1% | 0.52 | 1556 |
| zig | 8.088 s | ±0.0% | 0.81 | 804 |
| go | 19.077 s | ±0.1% | 1.91 | 3564 |
| goose | 9.839 s | ±0.2% | 0.99 | 1400 |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 174.1 ms | ±0.9% | 1.00 | 9040 |
| cpp | 176.1 ms | ±0.8% | 1.01 | 10792 |
| rust | 197.1 ms | ±0.5% | 1.13 | 9352 |
| zig | 252.0 ms | ±0.5% | 1.45 | 8472 |
| go | 266.0 ms | ±10.5% | 1.53 | 11844 |
| goose | 192.9 ms | ±0.6% | 1.11 | 10200 |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 544.8 ms | ±0.2% | 1.00 | 24664 |
| cpp | 543.4 ms | ±0.3% | 1.00 | 26480 |
| rust | 613.1 ms | ±0.3% | 1.13 | 24976 |
| zig | 790.0 ms | ±0.2% | 1.45 | 24096 |
| go | 873.0 ms | ±9.5% | 1.60 | 28244 |
| goose | 595.0 ms | ±0.3% | 1.09 | 26776 |

## sort large (10000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.984 s | ±0.2% | 1.00 | 79288 |
| cpp | 1.977 s | ±0.2% | 1.00 | 81168 |
| rust | 2.222 s | ±0.1% | 1.12 | 79664 |
| zig | 2.846 s | ±0.1% | 1.43 | 78724 |
| go | 3.546 s | ±7.0% | 1.79 | 81628 |
| goose | 2.157 s | ±0.3% | 1.09 | 80856 |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 520.8 ms | ±0.5% | 1.00 | 3312 |
| cpp | 581.9 ms | ±0.3% | 1.12 | 5348 |
| rust | 498.2 ms | ±1.8% | 0.96 | 3648 |
| zig | 376.0 ms | ±0.3% | 0.72 | 1580 |
| go | 1.003 s | ±17.9% | 1.93 | 8456 |
| goose | 55.7 ms | ±1.3% | 0.11 | 2036 |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.791 s | ±0.2% | 1.00 | 9456 |
| cpp | 2.844 s | ±0.3% | 1.02 | 11492 |
| rust | 2.386 s | ±1.1% | 0.86 | 9792 |
| zig | 1.783 s | ±0.2% | 0.64 | 4652 |
| go | 3.465 s | ±4.2% | 1.24 | 14876 |
| goose | 230.0 ms | ±0.4% | 0.08 | 4340 |

## binary_trees large (18)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 13.933 s | ±4.3% | 1.00 | 34032 |
| cpp | 13.637 s | ±1.2% | 0.98 | 36068 |
| rust | 11.246 s | ±1.7% | 0.81 | 34368 |
| zig | 8.393 s | ±0.3% | 0.60 | 16940 |
| go | 14.001 s | ±0.9% | 1.00 | 42952 |
| goose | 1.042 s | ±0.3% | 0.07 | 16348 |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 422.3 ms | ±0.4% | 1.00 | 28552 |
| cpp | 409.8 ms | ±1.5% | 0.97 | 31344 |
| rust | 482.2 ms | ±0.4% | 1.14 | 29124 |
| zig | 472.5 ms | ±1.4% | 1.12 | 28832 |
| go | 489.9 ms | ±2.1% | 1.16 | 40964 |
| goose | 482.2 ms | ±1.6% | 1.14 | 35992 |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.246 s | ±0.3% | 1.00 | 108788 |
| cpp | 1.170 s | ±0.7% | 0.94 | 112904 |
| rust | 1.440 s | ±0.1% | 1.16 | 109808 |
| zig | 1.392 s | ±0.9% | 1.12 | 108200 |
| go | 1.546 s | ±1.8% | 1.24 | 147576 |
| goose | 1.414 s | ±0.9% | 1.14 | 117144 |

## hashmap large (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 4.251 s | ±2.4% | 1.00 | 429060 |
| cpp | 3.829 s | ±9.2% | 0.90 | 435192 |
| rust | 4.833 s | ±0.3% | 1.14 | 429056 |
| zig | 4.792 s | ±0.6% | 1.13 | 428340 |
| go | 5.735 s | ±7.6% | 1.35 | 567000 |
| goose | 4.864 s | ±0.3% | 1.14 | 439744 |

## mandelbrot small (2000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 311.8 ms | ±4.6% | 1.00 | 1384 |
| cpp | 315.0 ms | ±7.7% | 1.01 | 3416 |
| rust | 311.4 ms | ±4.0% | 1.00 | 1716 |
| zig | 370.5 ms | ±4.4% | 1.19 | 3584 |
| go | 433.1 ms | ±3.9% | 1.39 | 3564 |
| goose | 321.9 ms | ±3.7% | 1.03 | 1528 |

## mandelbrot medium (8000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 4.907 s | ±1.0% | 1.00 | 1384 |
| cpp | 4.898 s | ±0.7% | 1.00 | 3416 |
| rust | 4.902 s | ±1.2% | 1.00 | 1908 |
| zig | 5.897 s | ±0.7% | 1.20 | 3724 |
| go | 6.822 s | ±0.4% | 1.39 | 3564 |
| goose | 5.082 s | ±0.8% | 1.04 | 1528 |

## mandelbrot large (24000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 43.715 s | ±0.1% | 1.00 | 1384 |
| cpp | 43.721 s | ±0.2% | 1.00 | 3416 |
| rust | 43.655 s | ±0.2% | 1.00 | 1844 |
| zig | 51.834 s | ±0.1% | 1.19 | 3744 |
| go | 60.935 s | ±0.6% | 1.39 | 3564 |
| goose | 44.714 s | ±0.1% | 1.02 | 1528 |

## Binary size (bytes, not stripped)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 70360 | 70368 | 465024 | 1042864 | 1650110 | 72720 |
| nbody | 70944 | 70688 | 541376 | 3892480 | 2261442 | 74080 |
| sort | 70824 | 71304 | 471872 | 3875400 | 2261077 | 73672 |
| binary_trees | 70880 | 71168 | 472296 | 3849312 | 2256264 | 73568 |
| hashmap | 70840 | 71296 | 472232 | 3884552 | 2255971 | 73680 |
| mandelbrot | 70848 | 72688 | 558664 | 3875368 | 2258015 | 75896 |
