# Results: ryzen-win (windows)

- Date: 2026-11-30 15:48
- Mandelbrot threads: 16
- Pause before each benchmark: 30 s
- C/C++ compiler: gcc.exe (Rev7, Built by MSYS2 project) 16.2.0 / g++.exe (Rev7, Built by MSYS2 project) 16.2.0; Goose: goose -o, then the C compiler
- hyperfine 2.0.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 8.4 ms | ±9.0% | 1.00 | - |
| cpp | 8.4 ms | ±5.6% | 0.99 | - |
| rust | 9.9 ms | ±5.9% | 1.18 | - |
| zig | 7.3 ms | ±5.4% | 0.86 | - |
| go | 11.3 ms | ±4.8% | 1.34 | - |
| goose | 8.2 ms | ±6.1% | 0.97 | - |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 65.4 ms | ±1.0% | 1.00 | - |
| cpp | 66.9 ms | ±6.2% | 1.02 | - |
| rust | 48.6 ms | ±1.6% | 0.74 | - |
| zig | 49.7 ms | ±1.1% | 0.76 | - |
| go | 87.9 ms | ±1.1% | 1.34 | - |
| goose | 65.6 ms | ±1.2% | 1.00 | - |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 289.0 ms | ±0.3% | 1.00 | - |
| cpp | 289.8 ms | ±0.5% | 1.00 | - |
| rust | 201.7 ms | ±0.4% | 0.70 | - |
| zig | 219.7 ms | ±0.4% | 0.76 | - |
| go | 388.9 ms | ±0.3% | 1.35 | - |
| goose | 290.6 ms | ±0.3% | 1.01 | - |

## nbody large (20000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.130 s | ±0.1% | 1.00 | - |
| cpp | 1.128 s | ±0.4% | 1.00 | - |
| rust | 772.7 ms | ±0.2% | 0.68 | - |
| zig | 853.5 ms | ±0.1% | 0.76 | - |
| go | 1.518 s | ±0.2% | 1.34 | - |
| goose | 1.132 s | ±0.2% | 1.00 | - |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 78.2 ms | ±0.8% | 1.00 | - |
| cpp | 82.5 ms | ±0.8% | 1.05 | - |
| rust | 82.2 ms | ±1.6% | 1.05 | - |
| zig | 89.8 ms | ±0.5% | 1.15 | - |
| go | 91.8 ms | ±1.1% | 1.17 | - |
| goose | 80.8 ms | ±0.7% | 1.03 | - |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 230.2 ms | ±0.5% | 1.00 | - |
| cpp | 236.4 ms | ±0.3% | 1.03 | - |
| rust | 238.7 ms | ±0.2% | 1.04 | - |
| zig | 270.1 ms | ±0.2% | 1.17 | - |
| go | 262.9 ms | ±0.7% | 1.14 | - |
| goose | 239.3 ms | ±1.1% | 1.04 | - |

## sort large (10000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 793.9 ms | ±0.1% | 1.00 | - |
| cpp | 800.7 ms | ±0.2% | 1.01 | - |
| rust | 821.2 ms | ±0.5% | 1.03 | - |
| zig | 939.3 ms | ±0.2% | 1.18 | - |
| go | 896.9 ms | ±0.4% | 1.13 | - |
| goose | 817.6 ms | ±0.2% | 1.03 | - |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 123.8 ms | ±0.3% | 1.00 | - |
| cpp | 151.3 ms | ±1.9% | 1.22 | - |
| rust | 138.7 ms | ±1.6% | 1.12 | - |
| zig | 57.9 ms | ±0.8% | 0.47 | - |
| go | 76.4 ms | ±2.9% | 0.62 | - |
| goose | 18.1 ms | ±3.0% | 0.15 | - |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 570.7 ms | ±0.6% | 1.00 | - |
| cpp | 659.9 ms | ±0.9% | 1.16 | - |
| rust | 640.4 ms | ±0.4% | 1.12 | - |
| zig | 244.7 ms | ±0.4% | 0.43 | - |
| go | 343.0 ms | ±1.4% | 0.60 | - |
| goose | 52.7 ms | ±1.4% | 0.09 | - |

## binary_trees large (18)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.620 s | ±1.4% | 1.00 | - |
| cpp | 2.994 s | ±0.7% | 1.14 | - |
| rust | 2.914 s | ±0.4% | 1.11 | - |
| zig | 1.148 s | ±0.3% | 0.44 | - |
| go | 1.294 s | ±0.6% | 0.49 | - |
| goose | 210.1 ms | ±1.5% | 0.08 | - |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 50.9 ms | ±1.4% | 1.00 | - |
| cpp | 56.7 ms | ±1.2% | 1.12 | - |
| rust | 53.6 ms | ±1.5% | 1.05 | - |
| zig | 53.2 ms | ±1.4% | 1.05 | - |
| go | 70.8 ms | ±1.5% | 1.39 | - |
| goose | 56.7 ms | ±1.4% | 1.11 | - |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 142.6 ms | ±0.7% | 1.00 | - |
| cpp | 157.3 ms | ±0.7% | 1.10 | - |
| rust | 149.8 ms | ±0.9% | 1.05 | - |
| zig | 156.6 ms | ±0.7% | 1.10 | - |
| go | 198.6 ms | ±2.2% | 1.39 | - |
| goose | 167.6 ms | ±0.6% | 1.18 | - |

## hashmap large (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 502.5 ms | ±0.3% | 1.00 | - |
| cpp | 524.6 ms | ±1.6% | 1.04 | - |
| rust | 521.4 ms | ±0.5% | 1.04 | - |
| zig | 557.5 ms | ±0.3% | 1.11 | - |
| go | 686.1 ms | ±0.6% | 1.37 | - |
| goose | 592.3 ms | ±2.9% | 1.18 | - |

## mandelbrot small (2000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 31.0 ms | ±17.2% | 1.00 | - |
| cpp | 28.4 ms | ±6.2% | 0.91 | - |
| rust | 28.6 ms | ±11.8% | 0.92 | - |
| zig | 28.8 ms | ±16.8% | 0.93 | - |
| go | 30.6 ms | ±9.5% | 0.99 | - |
| goose | 25.5 ms | ±5.4% | 0.82 | - |

## mandelbrot medium (8000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 264.9 ms | ±1.0% | 1.00 | - |
| cpp | 268.7 ms | ±2.6% | 1.01 | - |
| rust | 297.3 ms | ±8.0% | 1.12 | - |
| zig | 291.3 ms | ±3.8% | 1.10 | - |
| go | 285.5 ms | ±3.0% | 1.08 | - |
| goose | 263.6 ms | ±1.2% | 1.00 | - |

## mandelbrot large (24000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.441 s | ±5.5% | 1.00 | - |
| cpp | 2.399 s | ±4.2% | 0.98 | - |
| rust | 2.562 s | ±4.6% | 1.05 | - |
| zig | 2.678 s | ±5.3% | 1.10 | - |
| go | 2.569 s | ±2.2% | 1.05 | - |
| goose | 2.440 s | ±3.7% | 1.00 | - |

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
| startup | 186.2 ms | 192.6 ms | 465.2 ms | 299.1 ms* | 2.836 s* | 941.5 ms |
| nbody | 259.5 ms | 410.1 ms | 606.9 ms | 10.560 s* | 4.474 s* | 1.401 s |
| sort | 272.8 ms | 470.3 ms | 591.7 ms | 10.253 s* | 4.608 s* | 1.066 s |
| binary_trees | 333.0 ms | 990.1 ms | 659.1 ms | 10.179 s* | 4.547 s* | 1.079 s |
| hashmap | 241.5 ms | 475.4 ms | 615.5 ms | 10.308 s* | 4.476 s* | 1.107 s |
| mandelbrot | 234.7 ms | 726.8 ms | 897.0 ms | 10.302 s* | 4.478 s* | 1.116 s |

\* hyperfine could not run the clean step here, so run.py timed the same clean-then-build loop itself (wall clock around the build).
