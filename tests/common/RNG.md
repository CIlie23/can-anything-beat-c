# Shared random generator (copy into every language)

xorshift64 (Marsaglia, shifts 13, 7, 17). Only shifts and XORs, so there is no
integer overflow to handle in any language.

- State: unsigned 64-bit, starts at the seed from `config.toml` (`12345`).
- Never use a language's own random library.
- Shifts are **logical** (unsigned). In Go use `uint64`, in Rust `u64`, in Zig `u64`.

```c
static uint64_t rng_state = 12345;

static uint64_t rng_next(void) {
    uint64_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}
```

It never returns 0 when the seed is not 0 (the hash map uses 0 as "empty").

Check: with seed 12345 the first three values are printed by
`tests/common/rng_check.c`; every port should print the same three numbers.
