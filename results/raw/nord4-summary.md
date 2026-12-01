# Results: nord4 (android)

- Date: 2026-12-01 21:39
- Mandelbrot threads: 8, pinned to CPUs 7
- Pause before each benchmark: 30 s
- C/C++ compiler: clang version 21.1.8 / clang version 21.1.8; Goose: pre-translated C (translated.c) compiled here
- hyperfine 2.0.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 45.1 ms | ±13.9% | 1.00 | 3984 |
| cpp | 45.9 ms | ±11.5% | 1.02 | 4512 |
| rust | 42.9 ms | ±15.7% | 0.95 | 4168 |
| zig | 31.9 ms | ±25.0% | 0.71 | 3832 |
| go | 47.6 ms | ±12.1% | 1.06 | 5356 |
| goose | 45.1 ms | ±13.0% | 1.00 | 3924 |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 96.1 ms | ±3.2% | 1.00 | 3864 |
| cpp | 119.3 ms | ±4.8% | 1.24 | 4588 |
| rust | 108.6 ms | ±4.9% | 1.13 | 4092 |
| zig | 98.3 ms | ±4.9% | 1.02 | 3868 |
| go | 137.4 ms | ±4.4% | 1.43 | 5808 |
| goose | 131.6 ms | ±3.7% | 1.37 | 3860 |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 297.4 ms | ±2.3% | 1.00 | 3884 |
| cpp | 410.8 ms | ±1.5% | 1.38 | 4612 |
| rust | 340.4 ms | ±1.7% | 1.14 | 4156 |
| zig | 349.8 ms | ±0.9% | 1.18 | 3872 |
| go | 487.9 ms | ±1.3% | 1.64 | 5664 |
| goose | 479.3 ms | ±0.4% | 1.61 | 3932 |

## nbody large (20000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.046 s | ±0.6% | 1.00 | 3932 |
| cpp | 1.494 s | ±0.5% | 1.43 | 4524 |
| rust | 1.227 s | ±0.9% | 1.17 | 4224 |
| zig | 1.264 s | ±0.1% | 1.21 | 3816 |
| go | 1.802 s | ±0.5% | 1.72 | 5756 |
| goose | 1.798 s | ±0.4% | 1.72 | 3832 |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 144.4 ms | ±1.7% | 1.00 | 11376 |
| cpp | 144.3 ms | ±1.7% | 1.00 | 12276 |
| rust | 156.8 ms | ±2.7% | 1.09 | 11840 |
| zig | 144.5 ms | ±1.5% | 1.00 | 8156 |
| go | 159.5 ms | ±1.5% | 1.10 | 13992 |
| goose | 158.7 ms | ±2.2% | 1.10 | 11592 |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 364.2 ms | ±1.5% | 1.00 | 26972 |
| cpp | 367.5 ms | ±0.4% | 1.01 | 27916 |
| rust | 371.2 ms | ±3.0% | 1.02 | 27380 |
| zig | 385.0 ms | ±0.8% | 1.06 | 23732 |
| go | 399.2 ms | ±0.5% | 1.10 | 29580 |
| goose | 393.2 ms | ±1.8% | 1.08 | 27240 |

## sort large (10000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.164 s | ±0.5% | 1.00 | 81840 |
| cpp | 1.182 s | ±0.4% | 1.01 | 82516 |
| rust | 1.249 s | ±0.3% | 1.07 | 82152 |
| zig | 1.256 s | ±0.4% | 1.08 | 78644 |
| go | 1.279 s | ±0.3% | 1.10 | 84304 |
| goose | 1.264 s | ±0.1% | 1.09 | 81904 |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 274.4 ms | ±1.6% | 1.00 | 4736 |
| cpp | 301.8 ms | ±4.8% | 1.10 | 5624 |
| rust | 285.9 ms | ±1.4% | 1.04 | 5164 |
| zig | 208.7 ms | ±1.5% | 0.76 | 3876 |
| go | 194.8 ms | ±2.8% | 0.71 | 11628 |
| goose | 64.0 ms | ±4.3% | 0.23 | 4588 |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.123 s | ±0.7% | 1.00 | 7896 |
| cpp | 1.295 s | ±0.5% | 1.15 | 8748 |
| rust | 1.162 s | ±3.5% | 1.03 | 8396 |
| zig | 847.8 ms | ±0.2% | 0.75 | 4772 |
| go | 1.072 s | ±0.8% | 0.95 | 22840 |
| goose | 119.1 ms | ±4.9% | 0.11 | 6852 |

## binary_trees large (18)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 5.083 s | ±1.6% | 1.00 | 20572 |
| cpp | 5.877 s | ±1.1% | 1.16 | 21376 |
| rust | 5.176 s | ±1.5% | 1.02 | 20876 |
| zig | 3.740 s | ±0.3% | 0.74 | 17064 |
| go | 5.086 s | ±0.3% | 1.00 | 53548 |
| goose | 381.9 ms | ±1.2% | 0.08 | 16012 |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 98.5 ms | ±5.8% | 1.00 | 30312 |
| cpp | 95.2 ms | ±6.8% | 0.97 | 33268 |
| rust | 105.7 ms | ±5.8% | 1.07 | 30756 |
| zig | 95.8 ms | ±1.5% | 0.97 | 26996 |
| go | 126.3 ms | ±3.8% | 1.28 | 43060 |
| goose | 96.3 ms | ±3.3% | 0.98 | 32344 |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 223.6 ms | ±0.5% | 1.00 | 110256 |
| cpp | 223.8 ms | ±1.1% | 1.00 | 114824 |
| rust | 236.4 ms | ±3.1% | 1.06 | 110528 |
| zig | 224.9 ms | ±1.5% | 1.01 | 106916 |
| go | 295.6 ms | ±3.6% | 1.32 | 149288 |
| goose | 208.8 ms | ±1.6% | 0.93 | 113808 |

## hashmap large (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 729.0 ms | ±0.9% | 1.00 | 429840 |
| cpp | 719.3 ms | ±0.4% | 0.99 | 436720 |
| rust | 769.3 ms | ±0.5% | 1.06 | 430116 |
| zig | 736.6 ms | ±1.8% | 1.01 | 426596 |
| go | 946.7 ms | ±2.6% | 1.30 | 570160 |
| goose | 678.3 ms | ±1.0% | 0.93 | 436160 |

## Binary size (bytes, not stripped)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 5800 | 5832 | 518952 | 1022824 | 1999950 | 14960 |
| nbody | 9296 | 9464 | 572504 | 3939304 | 2551019 | 31216 |
| sort | 7544 | 45872 | 542488 | 3917704 | 2549921 | 21920 |
| binary_trees | 7600 | 44480 | 543136 | 3895216 | 2546068 | 20704 |
| hashmap | 7880 | 46848 | 544056 | 3929480 | 2546650 | 22200 |
