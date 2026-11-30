# Results: mint-pc (linux)

- Date: 2026-12-01 00:56
- Mandelbrot threads: 8
- Pause before each benchmark: 30 s
- C/C++ compiler: gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0 / g++ (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0; Goose: goose -o, then the C compiler
- hyperfine 2.0.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 0.8 ms | ±54.3% | 1.00 | 1152 |
| cpp | 0.5 ms | ±82.5% | 0.57 | 1152 |
| rust | 0.7 ms | ±76.1% | 0.83 | 1920 |
| zig | 0.5 ms | ±51.8% | 0.60 | 256 |
| go | 2.0 ms | ±31.9% | 2.37 | 1664 |
| goose | 1.4 ms | ±5.5% | 1.67 | 1408 |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 78.4 ms | ±1.0% | 1.00 | 1920 |
| cpp | 81.2 ms | ±8.0% | 1.04 | 1920 |
| rust | 31.1 ms | ±1.3% | 0.40 | 1920 |
| zig | 40.2 ms | ±1.0% | 0.51 | 768 |
| go | 64.4 ms | ±2.0% | 0.82 | 2048 |
| goose | 79.3 ms | ±7.2% | 1.01 | 1920 |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 389.8 ms | ±1.0% | 1.00 | 1920 |
| cpp | 408.9 ms | ±8.2% | 1.05 | 1920 |
| rust | 153.5 ms | ±1.3% | 0.39 | 1920 |
| zig | 199.3 ms | ±0.8% | 0.51 | 768 |
| go | 311.8 ms | ±0.5% | 0.80 | 1920 |
| goose | 393.9 ms | ±6.7% | 1.01 | 1920 |

## nbody large (20000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.554 s | ±0.4% | 1.00 | 1920 |
| cpp | 1.582 s | ±6.7% | 1.02 | 1920 |
| rust | 611.2 ms | ±0.5% | 0.39 | 1920 |
| zig | 793.3 ms | ±0.4% | 0.51 | 768 |
| go | 1.242 s | ±0.3% | 0.80 | 2048 |
| goose | 1.600 s | ±7.0% | 1.03 | 1920 |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 72.5 ms | ±0.7% | 1.00 | 9216 |
| cpp | 73.9 ms | ±1.3% | 1.02 | 11264 |
| rust | 73.3 ms | ±1.9% | 1.01 | 9728 |
| zig | 74.8 ms | ±1.3% | 1.03 | 8576 |
| go | 75.7 ms | ±0.9% | 1.04 | 10112 |
| goose | 76.5 ms | ±2.6% | 1.05 | 9344 |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 230.5 ms | ±1.0% | 1.00 | 24832 |
| cpp | 233.1 ms | ±1.6% | 1.01 | 26880 |
| rust | 235.6 ms | ±1.1% | 1.02 | 25344 |
| zig | 244.3 ms | ±2.7% | 1.06 | 24192 |
| go | 236.6 ms | ±1.3% | 1.03 | 25728 |
| goose | 241.6 ms | ±0.8% | 1.05 | 24960 |

## sort large (10000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 815.2 ms | ±0.7% | 1.00 | 79616 |
| cpp | 818.2 ms | ±0.5% | 1.00 | 81664 |
| rust | 828.4 ms | ±0.7% | 1.02 | 80000 |
| zig | 842.8 ms | ±0.6% | 1.03 | 78848 |
| go | 828.7 ms | ±0.7% | 1.02 | 80512 |
| goose | 859.8 ms | ±0.6% | 1.05 | 79616 |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 33.4 ms | ±1.5% | 1.00 | 3584 |
| cpp | 47.3 ms | ±1.6% | 1.41 | 5760 |
| rust | 40.9 ms | ±4.4% | 1.22 | 3968 |
| zig | 54.5 ms | ±1.9% | 1.63 | 1792 |
| go | 80.7 ms | ±28.1% | 2.42 | 8132 |
| goose | 8.6 ms | ±16.9% | 0.26 | 2176 |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 159.3 ms | ±2.1% | 1.00 | 9728 |
| cpp | 218.9 ms | ±1.6% | 1.37 | 11904 |
| rust | 187.5 ms | ±1.5% | 1.18 | 10112 |
| zig | 250.3 ms | ±1.0% | 1.57 | 4864 |
| go | 387.5 ms | ±8.7% | 2.43 | 12368 |
| goose | 36.3 ms | ±2.9% | 0.23 | 4480 |

## binary_trees large (18)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 785.8 ms | ±1.5% | 1.00 | 34304 |
| cpp | 1.011 s | ±0.9% | 1.29 | 36480 |
| rust | 874.8 ms | ±0.8% | 1.11 | 34688 |
| zig | 1.150 s | ±0.7% | 1.46 | 17152 |
| go | 1.308 s | ±2.3% | 1.67 | 38288 |
| goose | 164.5 ms | ±1.9% | 0.21 | 13696 |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 36.4 ms | ±3.8% | 1.00 | 28008 |
| cpp | 36.1 ms | ±2.3% | 0.99 | 31784 |
| rust | 36.6 ms | ±2.4% | 1.00 | 28676 |
| zig | 33.8 ms | ±4.1% | 0.93 | 27420 |
| go | 44.8 ms | ±6.3% | 1.23 | 39424 |
| goose | 34.6 ms | ±2.2% | 0.95 | 29952 |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 133.6 ms | ±0.8% | 1.00 | 107888 |
| cpp | 133.4 ms | ±2.4% | 1.00 | 113324 |
| rust | 135.6 ms | ±1.3% | 1.02 | 108560 |
| zig | 124.5 ms | ±0.7% | 0.93 | 107288 |
| go | 152.5 ms | ±2.6% | 1.14 | 145536 |
| goose | 130.8 ms | ±2.0% | 0.98 | 111488 |

## hashmap large (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 515.7 ms | ±1.1% | 1.00 | 427376 |
| cpp | 506.4 ms | ±0.7% | 0.98 | 435580 |
| rust | 515.8 ms | ±0.7% | 1.00 | 428048 |
| zig | 477.2 ms | ±0.9% | 0.93 | 426776 |
| go | 567.6 ms | ±1.7% | 1.10 | 566784 |
| goose | 498.2 ms | ±1.0% | 0.97 | 433792 |

## mandelbrot small (2000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 32.8 ms | ±6.4% | 1.00 | 1792 |
| cpp | 34.5 ms | ±7.4% | 1.05 | 3840 |
| rust | 35.8 ms | ±7.6% | 1.09 | 2048 |
| zig | 37.6 ms | ±8.3% | 1.15 | 2688 |
| go | 37.7 ms | ±12.3% | 1.15 | 2048 |
| goose | 34.4 ms | ±8.7% | 1.05 | 1664 |

## mandelbrot medium (8000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 513.3 ms | ±2.2% | 1.00 | 1792 |
| cpp | 534.5 ms | ±2.3% | 1.04 | 3968 |
| rust | 561.8 ms | ±2.9% | 1.09 | 2176 |
| zig | 586.6 ms | ±2.6% | 1.14 | 2688 |
| go | 569.2 ms | ±2.6% | 1.11 | 2048 |
| goose | 536.5 ms | ±3.0% | 1.05 | 1664 |

## mandelbrot large (24000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 4.612 s | ±0.5% | 1.00 | 1792 |
| cpp | 4.790 s | ±0.2% | 1.04 | 3968 |
| rust | 4.963 s | ±0.3% | 1.08 | 2176 |
| zig | 5.197 s | ±0.3% | 1.13 | 2688 |
| go | 5.068 s | ±0.4% | 1.10 | 2048 |
| goose | 4.765 s | ±0.7% | 1.03 | 1792 |

## Binary size (bytes, not stripped)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 15776 | 15776 | 437760 | 1027072 | 1896036 | 17632 |
| nbody | 16464 | 16264 | 481232 | 4234128 | 2373242 | 39560 |
| sort | 16256 | 16728 | 453328 | 4223672 | 2372384 | 22664 |
| binary_trees | 20448 | 37184 | 453688 | 4189672 | 2354331 | 22568 |
| hashmap | 16312 | 16816 | 454616 | 4227336 | 2359793 | 22640 |
| mandelbrot | 16312 | 18080 | 503328 | 4211552 | 2366941 | 36864 |

## Compile time (clean build, mean)

Clean = the program's own build output and caches deleted first. Zig and Go
then also recompile the parts of their standard library the program uses;
C, C++ and Rust link a precompiled one. Goose = translate + gcc.

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 23.2 ms | 24.5 ms | 113.2 ms | 99.4 ms | 1.391 s | 91.4 ms |
| nbody | 54.7 ms | 157.9 ms | 151.9 ms | 10.618 s | 2.153 s | 320.0 ms |
| sort | 59.3 ms | 146.8 ms | 140.3 ms | 10.522 s | 2.156 s | 224.8 ms |
| binary_trees | 95.8 ms | 325.7 ms | 124.8 ms | 10.344 s | 2.122 s | 195.8 ms |
| hashmap | 47.1 ms | 158.3 ms | 156.9 ms | 10.499 s | 2.149 s | 212.5 ms |
| mandelbrot | 38.5 ms | 189.7 ms | 295.4 ms | 10.495 s | 2.123 s | 208.6 ms |
