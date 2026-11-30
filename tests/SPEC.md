# Test specs (C is the reference)

Every program takes its size on the command line, prints one line, and every
port must print exactly what C prints. Full rules are in the header comment of
each `tests/<test>/c/main.c`.

| Test | Args | Prints | C output at check size |
|---|---|---|---|
| startup | none | nothing | - |
| nbody | `<steps>` | final energy, `%.9f` | `1000` -> `-0.169087605` |
| sort | `<n>` | `<sorted 1/0> <sum>` | `100000` -> `1 49957684002085` |
| binary_trees | `<max_depth>` | total nodes checked | `10` -> `135854` |
| hashmap | `<n>` | sum of found values | `100000` -> `4999950000` |
| mandelbrot | `<size> <threads>` | points inside | `200 4` -> `15899` (same for any thread count) |

Shared random generator: `tests/common/RNG.md` (xorshift64, seed 12345).
Used by sort and hashmap only.

Porting notes:
- sort: Hoare partition, pivot `a[lo + (hi - lo) / 2]`, recurse on `[lo, j]` and `[j+1, hi]`.
  Values are `rng_next() % 1000000000`.
- binary_trees: min depth 4, max depth at least 6; stretch tree (max+1), one long-lived
  tree (max), then for d = 4, 6, ... max: `1 << (max - d + 4)` trees of depth d.
  C does one malloc/free per node. Goose uses a node pool (stated in the paper).
- hashmap: open addressing, linear probing, start capacity 16, grow x2 when
  `(count + 1) * 2 > capacity`, key 0 = empty, slot = Fibonacci hash
  `(key * 11400714819323198485) >> (64 - bits)` with wrapping u64 multiply
  (Rust `wrapping_mul`, Zig `*%`). Values summed with wrapping u64 add.
- mandelbrot: 50 iterations, escape when `zr*zr + zi*zi > 4.0`, rows interleaved
  across threads, per-thread counters summed after join.
- nbody: dt = 0.01, standard 5-body data, `offset_momentum` once before the loop.
  No `-ffast-math`. Compare to a fixed number of digits across x86 and ARM.

## Folder layout (scripts/run.py looks for exactly these)

```
tests/<test>/c/main.c
tests/<test>/cpp/main.cpp
tests/<test>/rust/Cargo.toml + src/main.rs   (any package name)
tests/<test>/zig/main.zig
tests/<test>/go/main.go
tests/<test>/goose/main.goose
```

`<test>` is one of: startup, nbody, sort, binary_trees, hashmap, mandelbrot.
Sizes come from the command line (see the table above); never hard-code them.
A language with no file yet is skipped, so ports can land one at a time.
