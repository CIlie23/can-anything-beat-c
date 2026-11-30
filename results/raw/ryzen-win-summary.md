# Results: ryzen-win (windows)

- Date: 2026-11-30 14:09
- Mandelbrot threads: 16
- Pause before each benchmark: 10 s
- hyperfine 2.0.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 8.6 ms | ±6.2% | 1.00 | - |
| cpp | 8.4 ms | ±6.7% | 0.98 | - |
| rust | 9.6 ms | ±5.1% | 1.12 | - |
| zig | 7.0 ms | ±6.0% | 0.82 | - |
| go | 11.4 ms | ±5.4% | 1.32 | - |
| goose | 8.5 ms | ±6.5% | 0.99 | - |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 65.1 ms | ±1.2% | 1.00 | - |
| cpp | 65.7 ms | ±0.9% | 1.01 | - |
| rust | 48.8 ms | ±1.4% | 0.75 | - |
| zig | 50.6 ms | ±1.3% | 0.78 | - |
| go | 88.3 ms | ±1.3% | 1.36 | - |
| goose | 66.2 ms | ±0.8% | 1.02 | - |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 289.6 ms | ±0.2% | 1.00 | - |
| cpp | 289.4 ms | ±0.3% | 1.00 | - |
| rust | 201.2 ms | ±0.4% | 0.69 | - |
| zig | 219.4 ms | ±0.4% | 0.76 | - |
| go | 390.0 ms | ±0.3% | 1.35 | - |
| goose | 291.9 ms | ±0.2% | 1.01 | - |

## nbody large (20000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.134 s | ±0.2% | 1.00 | - |
| cpp | 1.131 s | ±0.3% | 1.00 | - |
| rust | 772.3 ms | ±0.2% | 0.68 | - |
| zig | 852.4 ms | ±0.1% | 0.75 | - |
| go | 1.519 s | ±0.2% | 1.34 | - |
| goose | 1.132 s | ±0.2% | 1.00 | - |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 78.3 ms | ±0.8% | 1.00 | - |
| cpp | 82.5 ms | ±0.8% | 1.05 | - |
| rust | 81.9 ms | ±0.6% | 1.05 | - |
| zig | 89.7 ms | ±0.5% | 1.14 | - |
| go | 91.8 ms | ±1.2% | 1.17 | - |
| goose | 80.9 ms | ±0.5% | 1.03 | - |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 230.4 ms | ±0.3% | 1.00 | - |
| cpp | 236.1 ms | ±0.2% | 1.02 | - |
| rust | 239.2 ms | ±0.3% | 1.04 | - |
| zig | 269.8 ms | ±0.2% | 1.17 | - |
| go | 262.9 ms | ±0.6% | 1.14 | - |
| goose | 238.6 ms | ±0.2% | 1.04 | - |

## sort large (10000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 794.0 ms | ±0.2% | 1.00 | - |
| cpp | 801.2 ms | ±0.1% | 1.01 | - |
| rust | 821.5 ms | ±0.5% | 1.03 | - |
| zig | 941.7 ms | ±0.2% | 1.19 | - |
| go | 900.2 ms | ±0.4% | 1.13 | - |
| goose | 816.3 ms | ±0.2% | 1.03 | - |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 124.0 ms | ±0.4% | 1.00 | - |
| cpp | 150.4 ms | ±2.7% | 1.21 | - |
| rust | 139.4 ms | ±2.2% | 1.12 | - |
| zig | 58.1 ms | ±1.0% | 0.47 | - |
| go | 76.0 ms | ±2.6% | 0.61 | - |
| goose | 18.2 ms | ±2.9% | 0.15 | - |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 569.6 ms | ±0.3% | 1.00 | - |
| cpp | 657.6 ms | ±0.6% | 1.15 | - |
| rust | 641.4 ms | ±1.3% | 1.13 | - |
| zig | 244.2 ms | ±0.6% | 0.43 | - |
| go | 338.9 ms | ±1.0% | 0.60 | - |
| goose | 52.6 ms | ±1.4% | 0.09 | - |

## binary_trees large (18)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.612 s | ±0.7% | 1.00 | - |
| cpp | 2.985 s | ±0.5% | 1.14 | - |
| rust | 2.911 s | ±0.3% | 1.11 | - |
| zig | 1.152 s | ±0.4% | 0.44 | - |
| go | 1.292 s | ±0.7% | 0.49 | - |
| goose | 209.2 ms | ±0.8% | 0.08 | - |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 50.8 ms | ±1.2% | 1.00 | - |
| cpp | 56.8 ms | ±1.3% | 1.12 | - |
| rust | 53.4 ms | ±1.3% | 1.05 | - |
| zig | 53.2 ms | ±1.1% | 1.05 | - |
| go | 70.7 ms | ±1.5% | 1.39 | - |
| goose | 58.7 ms | ±4.5% | 1.16 | - |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 142.4 ms | ±0.5% | 1.00 | - |
| cpp | 157.3 ms | ±1.0% | 1.10 | - |
| rust | 149.2 ms | ±1.0% | 1.05 | - |
| zig | 156.4 ms | ±0.6% | 1.10 | - |
| go | 198.3 ms | ±0.7% | 1.39 | - |
| goose | 168.0 ms | ±0.5% | 1.18 | - |

## hashmap large (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 505.0 ms | ±0.6% | 1.00 | - |
| cpp | 521.9 ms | ±0.5% | 1.03 | - |
| rust | 519.7 ms | ±0.9% | 1.03 | - |
| zig | 555.6 ms | ±0.5% | 1.10 | - |
| go | 683.7 ms | ±0.6% | 1.35 | - |
| goose | 579.3 ms | ±0.3% | 1.15 | - |

## mandelbrot small (1000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 17.0 ms | ±4.0% | 1.00 | - |
| cpp | 17.4 ms | ±3.9% | 1.02 | - |
| rust | 15.8 ms | ±4.5% | 0.93 | - |
| zig | 14.0 ms | ±5.6% | 0.82 | - |
| go | 18.5 ms | ±3.9% | 1.09 | - |
| goose | 14.3 ms | ±4.0% | 0.84 | - |

## mandelbrot medium (4000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 82.4 ms | ±15.0% | 1.00 | - |
| cpp | 82.2 ms | ±13.7% | 1.00 | - |
| rust | 87.1 ms | ±14.6% | 1.06 | - |
| zig | 86.7 ms | ±14.2% | 1.05 | - |
| go | 87.7 ms | ±13.5% | 1.06 | - |
| goose | 75.0 ms | ±9.6% | 0.91 | - |

## mandelbrot large (12000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 600.2 ms | ±5.8% | 1.00 | - |
| cpp | 619.0 ms | ±7.1% | 1.03 | - |
| rust | 637.1 ms | ±5.9% | 1.06 | - |
| zig | 666.1 ms | ±6.9% | 1.11 | - |
| go | 648.9 ms | ±4.3% | 1.08 | - |
| goose | 604.9 ms | ±6.2% | 1.01 | - |

## Binary size (bytes, not stripped)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 37896 | 37896 | 1222178 | 4608 | 1854976 | 43148 |
| nbody | 41782 | 75497 | 1227420 | 868352 | 2525696 | 60508 |
| sort | 41572 | 77039 | 1224912 | 851456 | 2522624 | 48947 |
| binary_trees | 45750 | 101837 | 1225381 | 849920 | 2507264 | 50472 |
| hashmap | 40732 | 76900 | 1226297 | 852480 | 2510336 | 50493 |
| mandelbrot | 41537 | 80184 | 1237663 | 854016 | 2518016 | 57768 |

## Compile time (clean build, mean)

Clean = the program's own build output and caches deleted first. Zig and Go
then also recompile the parts of their standard library the program uses;
C, C++ and Rust link a precompiled one. Goose = translate + gcc.

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 185.8 ms | 190.3 ms | 468.2 ms | - | - | 940.9 ms |
| nbody | 260.0 ms | 405.8 ms | 602.9 ms | - | - | 1.397 s |
| sort | 273.4 ms | 470.1 ms | 592.2 ms | - | - | 1.063 s |
| binary_trees | 332.2 ms | 986.8 ms | 552.5 ms | - | - | 1.080 s |
| hashmap | 240.4 ms | 475.7 ms | 621.0 ms | - | - | 1.101 s |
| mandelbrot | 231.8 ms | 725.8 ms | 896.9 ms | - | - | 1.110 s |

## Skipped or failed

- startup/zig: compile-time run failed (build)
- startup/go: compile-time run failed (build)
- nbody/zig: compile-time run failed (build)
- nbody/go: compile-time run failed (build)
- sort/zig: compile-time run failed (build)
- sort/go: compile-time run failed (build)
- binary_trees/zig: compile-time run failed (build)
- binary_trees/go: compile-time run failed (build)
- hashmap/zig: compile-time run failed (build)
- hashmap/go: compile-time run failed (build)
- mandelbrot/zig: compile-time run failed (build)
- mandelbrot/go: compile-time run failed (build)
