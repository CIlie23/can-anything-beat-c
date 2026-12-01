# Results: a5-ready (android, extra device)

- Summary made: 2026-12-01 16:53
- Mandelbrot threads: 4
- Pause before each benchmark: 30 s
- Warm-ups 3, at least 10 runs
- Ratio = language mean / C mean (below 1.00 is faster than C)

Build:

    A5 Ready bundle built 2026-12-01 15:05 on loonix
    C / C++ / Goose: arm-linux-gnueabihf-gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0 (static glibc), flags: -O3 -static -march=armv7-a -mfpu=vfpv3-d16 -mfloat-abi=hard -mthumb
    Rust: rustc 1.100.0 (0ef1bc386 2026-11-09), target armv7-unknown-linux-musleabihf (static musl)
    Zig: 0.17.1, -target arm-linux-musleabihf -mcpu=generic+v7a+vfp3d16+thumb2-neon (static musl)
    Go: go version go1.27.4 linux/amd64, GOARCH=arm GOARM=7 CGO_ENABLED=0 (static)
    hyperfine: 1.19.0 (prebuilt arm-unknown-linux-musleabihf)
    Goose: tests/*/goose/translated.c, compiled with the C compiler above,
           -DGS_STACK_RESERVE=(256ull<<20) (256 MB per data stack instead of 2 GB: 32-bit address space)
    Binaries are not stripped (same as every other device).
    Sizes: small,medium; Mandelbrot 4 threads; 30 s pause.

## startup 

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.6 ms | ±34.5% | 1.00 | 172 |
| cpp | 1.7 ms | ±30.5% | 1.06 | 172 |
| rust | 1.3 ms | ±27.4% | 0.85 | 88 |
| zig | 2.1 ms | ±29.2% | 1.33 | 280 |
| go | 4.7 ms | ±22.5% | 2.95 | 964 |
| goose | 2.3 ms | ±27.8% | 1.45 | 220 |

## nbody small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.228 s | ±0.6% | 1.00 | 212 |
| cpp | 1.231 s | ±0.5% | 1.00 | 216 |
| rust | 1.387 s | ±0.0% | 1.13 | 168 |
| zig | 1.287 s | ±0.0% | 1.05 | 400 |
| go | 1.966 s | ±0.0% | 1.60 | 1312 |
| goose | 1.733 s | ±0.1% | 1.41 | 244 |

## nbody medium (5000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 6.137 s | ±0.3% | 1.00 | 212 |
| cpp | 6.133 s | ±0.3% | 1.00 | 216 |
| rust | 6.936 s | ±0.1% | 1.13 | 168 |
| zig | 6.448 s | ±0.1% | 1.05 | 400 |
| go | 9.828 s | ±0.2% | 1.60 | 1312 |
| goose | 8.659 s | ±0.2% | 1.41 | 244 |

## sort small (1000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 847.4 ms | ±0.4% | 1.00 | 7916 |
| cpp | 845.0 ms | ±0.3% | 1.00 | 7916 |
| rust | 415.6 ms | ±0.3% | 0.49 | 7748 |
| zig | 861.9 ms | ±0.3% | 1.02 | 7996 |
| go | 714.3 ms | ±0.3% | 0.84 | 9308 |
| goose | 932.0 ms | ±1.2% | 1.10 | 8040 |

## sort medium (3000000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 3.403 s | ±0.2% | 1.00 | 23492 |
| cpp | 3.409 s | ±0.3% | 1.00 | 23492 |
| rust | 1.700 s | ±0.1% | 0.50 | 23324 |
| zig | 3.475 s | ±0.1% | 1.02 | 23572 |
| go | 2.905 s | ±0.1% | 0.85 | 24948 |
| goose | 3.745 s | ±0.4% | 1.10 | 23664 |

## binary_trees small (14)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 1.060 s | ±0.3% | 1.00 | 1236 |
| cpp | 1.268 s | ±0.5% | 1.20 | 1248 |
| rust | 1.599 s | ±0.3% | 1.51 | 1240 |
| zig | 828.7 ms | ±0.9% | 0.78 | 880 |
| go | 1.370 s | ±0.6% | 1.29 | 6808 |
| goose | 145.3 ms | ±0.4% | 0.14 | 996 |

## binary_trees medium (16)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 5.157 s | ±0.2% | 1.00 | 4308 |
| cpp | 6.052 s | ±0.1% | 1.17 | 4320 |
| rust | 7.786 s | ±0.1% | 1.51 | 4676 |
| zig | 3.920 s | ±0.2% | 0.76 | 2416 |
| go | 7.776 s | ±0.4% | 1.51 | 6836 |
| goose | 667.2 ms | ±0.1% | 0.13 | 3300 |

## hashmap small (500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 604.2 ms | ±0.2% | 1.00 | 26744 |
| cpp | 637.3 ms | ±0.2% | 1.05 | 28772 |
| rust | 609.7 ms | ±0.2% | 1.01 | 26560 |
| zig | 639.0 ms | ±0.2% | 1.06 | 26868 |
| go | 751.6 ms | ±0.1% | 1.24 | 38528 |
| goose | 685.8 ms | ±0.2% | 1.13 | 28720 |

## hashmap medium (1500000)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 2.054 s | ±0.2% | 1.00 | 106640 |
| cpp | 2.183 s | ±0.2% | 1.06 | 110264 |
| rust | 2.075 s | ±0.2% | 1.01 | 106448 |
| zig | 2.187 s | ±0.2% | 1.06 | 106788 |
| go | 2.504 s | ±0.2% | 1.22 | 144728 |
| goose | 2.343 s | ±0.4% | 1.14 | 110260 |

## mandelbrot small (2000 4)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 868.4 ms | ±0.9% | 1.00 | 232 |
| cpp | 1.236 s | ±0.8% | 1.42 | 288 |
| rust | 1.064 s | ±1.5% | 1.22 | 200 |
| zig | 1.133 s | ±3.6% | 1.30 | 1192 |
| go | 1.310 s | ±1.2% | 1.51 | 1312 |
| goose | 1.298 s | ±1.6% | 1.49 | 332 |

## mandelbrot medium (8000 4)

| language | mean | spread | ratio to C | peak mem (KB) |
|---|---|---|---|---|
| c | 13.831 s | ±0.3% | 1.00 | 232 |
| cpp | 19.760 s | ±0.6% | 1.43 | 288 |
| rust | 16.928 s | ±0.1% | 1.22 | 200 |
| zig | 17.829 s | ±0.6% | 1.29 | 1452 |
| go | 20.737 s | ±0.3% | 1.50 | 1320 |
| goose | 20.620 s | ±0.5% | 1.49 | 332 |

## Binary size (bytes, not stripped, static)

| test | c | cpp | rust | zig | go | goose |
|---|---|---|---|---|---|---|
| startup | 460348 | 460368 | 499936 | 896356 | 1823181 | 507916 |
| nbody | 461108 | 460856 | 547224 | 3456504 | 2308119 | 523084 |
| sort | 461052 | 611684 | 516920 | 3389092 | 2241485 | 512900 |
| binary_trees | 464732 | 525512 | 516896 | 3383988 | 2236804 | 512716 |
| hashmap | 465360 | 611992 | 518524 | 3394404 | 2237714 | 512916 |
| mandelbrot | 508636 | 673156 | 572972 | 3398220 | 2306274 | 572296 |
