# Results: ryzen-mint (linux)

- Date: 2026-12-01 16:56
- Mandelbrot threads: 16
- Pause before each benchmark: 30 s
- C/C++ compiler: gcc (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0 / g++ (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0; Goose: goose -o, then the C compiler
- hyperfine 2.0.0, warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 0.5 ms | ±22.6% | 1.00 | 1260 |
| cpp | 0.5 ms | ±23.5% | 1.01 | 1264 |
| rust | 0.7 ms | ±21.1% | 1.43 | 2020 |
| zig | 0.3 ms | ±28.6% | 0.72 | 384 |
| go | 1.8 ms | ±17.8% | 3.78 | 1748 |
| goose | 0.6 ms | ±23.4% | 1.22 | 1676 |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 57.6 ms | ±0.6% | 1.00 | 1628 |
| cpp | 57.5 ms | ±0.4% | 1.00 | 1648 |
| rust | 38.6 ms | ±0.7% | 0.67 | 2040 |
| zig | 43.5 ms | ±0.1% | 0.76 | 800 |
| go | 77.9 ms | ±0.5% | 1.35 | 2124 |
| goose | 57.9 ms | ±0.3% | 1.01 | 2160 |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 285.5 ms | ±0.9% | 1.00 | 1692 |
| cpp | 284.2 ms | ±0.3% | 1.00 | 1616 |
| rust | 189.2 ms | ±0.1% | 0.66 | 1988 |
| zig | 214.0 ms | ±0.0% | 0.75 | 800 |
| go | 378.2 ms | ±0.1% | 1.32 | 2124 |
| goose | 285.5 ms | ±0.2% | 1.00 | 2072 |

## nbody large (20000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.145 s | ±2.5% | 1.00 | 1676 |
| cpp | 1.134 s | ±0.3% | 0.99 | 1692 |
| rust | 754.5 ms | ±0.1% | 0.66 | 2048 |
| zig | 852.9 ms | ±0.0% | 0.75 | 800 |
| go | 1.503 s | ±0.0% | 1.31 | 2124 |
| goose | 1.139 s | ±0.2% | 1.00 | 2068 |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 76.2 ms | ±0.4% | 1.00 | 9372 |
| cpp | 76.7 ms | ±0.9% | 1.01 | 11292 |
| rust | 79.2 ms | ±0.9% | 1.04 | 9900 |
| zig | 80.2 ms | ±0.4% | 1.05 | 8456 |
| go | 83.5 ms | ±0.7% | 1.10 | 10316 |
| goose | 80.3 ms | ±0.2% | 1.05 | 9500 |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 239.8 ms | ±0.3% | 1.00 | 24988 |
| cpp | 238.7 ms | ±0.7% | 1.00 | 26864 |
| rust | 245.3 ms | ±0.5% | 1.02 | 25436 |
| zig | 253.3 ms | ±0.2% | 1.06 | 24072 |
| go | 257.0 ms | ±0.3% | 1.07 | 25932 |
| goose | 253.9 ms | ±0.3% | 1.06 | 25228 |

## sort large (10000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 829.5 ms | ±0.8% | 1.00 | 79772 |
| cpp | 818.6 ms | ±0.9% | 0.99 | 81748 |
| rust | 861.7 ms | ±0.2% | 1.04 | 80172 |
| zig | 894.1 ms | ±0.1% | 1.08 | 78728 |
| go | 894.3 ms | ±0.2% | 1.08 | 80716 |
| goose | 897.7 ms | ±0.2% | 1.08 | 79880 |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 43.2 ms | ±0.9% | 1.00 | 3720 |
| cpp | 61.0 ms | ±0.9% | 1.41 | 5916 |
| rust | 49.3 ms | ±1.0% | 1.14 | 4048 |
| zig | 55.6 ms | ±1.0% | 1.28 | 1668 |
| go | 64.0 ms | ±3.0% | 1.48 | 8168 |
| goose | 10.8 ms | ±4.2% | 0.25 | 2360 |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 219.2 ms | ±1.1% | 1.00 | 9884 |
| cpp | 281.6 ms | ±2.0% | 1.28 | 12016 |
| rust | 235.6 ms | ±1.2% | 1.07 | 10256 |
| zig | 256.7 ms | ±0.3% | 1.17 | 4740 |
| go | 335.0 ms | ±1.6% | 1.53 | 14888 |
| goose | 45.9 ms | ±1.3% | 0.21 | 4764 |

## binary_trees large (18)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.187 s | ±0.8% | 1.00 | 34444 |
| cpp | 1.347 s | ±1.8% | 1.13 | 36532 |
| rust | 1.151 s | ±0.3% | 0.97 | 34768 |
| zig | 1.214 s | ±0.3% | 1.02 | 17028 |
| go | 1.310 s | ±0.5% | 1.10 | 37716 |
| goose | 206.6 ms | ±1.1% | 0.17 | 13800 |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 62.9 ms | ±2.4% | 1.00 | 28120 |
| cpp | 60.9 ms | ±0.4% | 0.97 | 31904 |
| rust | 63.4 ms | ±1.7% | 1.01 | 28844 |
| zig | 60.0 ms | ±2.8% | 0.96 | 27484 |
| go | 85.4 ms | ±2.2% | 1.36 | 39620 |
| goose | 61.4 ms | ±1.4% | 0.98 | 30216 |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 209.4 ms | ±0.5% | 1.00 | 107996 |
| cpp | 202.7 ms | ±1.5% | 0.97 | 113364 |
| rust | 214.3 ms | ±0.6% | 1.02 | 108732 |
| zig | 195.4 ms | ±0.3% | 0.93 | 107356 |
| go | 264.5 ms | ±2.7% | 1.26 | 145860 |
| goose | 208.5 ms | ±1.8% | 1.00 | 111704 |

## hashmap large (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 813.6 ms | ±0.8% | 1.00 | 427468 |
| cpp | 772.2 ms | ±0.7% | 0.95 | 435692 |
| rust | 823.8 ms | ±0.2% | 1.01 | 428180 |
| zig | 736.3 ms | ±0.9% | 0.90 | 426844 |
| go | 948.3 ms | ±2.9% | 1.17 | 566724 |
| goose | 766.3 ms | ±1.5% | 0.94 | 434060 |

## mandelbrot small (2000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 17.0 ms | ±6.0% | 1.00 | 1872 |
| cpp | 18.3 ms | ±2.1% | 1.07 | 4040 |
| rust | 19.1 ms | ±7.8% | 1.12 | 2396 |
| zig | 20.5 ms | ±1.2% | 1.20 | 4872 |
| go | 20.1 ms | ±3.6% | 1.18 | 2248 |
| goose | 18.1 ms | ±5.9% | 1.06 | 1760 |

## mandelbrot medium (8000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 253.0 ms | ±0.2% | 1.00 | 1856 |
| cpp | 260.5 ms | ±0.2% | 1.03 | 3976 |
| rust | 277.9 ms | ±4.0% | 1.10 | 2304 |
| zig | 278.3 ms | ±0.3% | 1.10 | 4872 |
| go | 268.6 ms | ±0.2% | 1.06 | 2120 |
| goose | 261.5 ms | ±0.6% | 1.03 | 1976 |

## mandelbrot large (24000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.279 s | ±0.4% | 1.00 | 1764 |
| cpp | 2.377 s | ±0.7% | 1.04 | 4056 |
| rust | 2.512 s | ±3.3% | 1.10 | 2184 |
| zig | 2.554 s | ±0.5% | 1.12 | 4872 |
| go | 2.509 s | ±1.3% | 1.10 | 2120 |
| goose | 2.394 s | ±0.6% | 1.05 | 1956 |

## Binary size (bytes, not stripped)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 15776 | 15776 | 437736 | 934976 | 1895892 | 17632 |
| nbody | 16424 | 16160 | 481224 | 3986872 | 2373266 | 39480 |
| sort | 16256 | 16832 | 453328 | 3970736 | 2372328 | 22680 |
| binary_trees | 20448 | 37184 | 453680 | 3948472 | 2354459 | 22624 |
| hashmap | 16312 | 16848 | 454616 | 3977304 | 2359625 | 22696 |
| mandelbrot | 16312 | 18248 | 503016 | 3971080 | 2366989 | 36920 |
