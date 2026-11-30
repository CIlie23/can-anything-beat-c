/* Prints the first three xorshift64 values for seed 12345.
   Every language's copy of the generator must print the same lines. */
#include <stdint.h>
#include <stdio.h>
#include <inttypes.h>

static uint64_t rng_state = 12345;

static uint64_t rng_next(void) {
    uint64_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

int main(void) {
    for (int i = 0; i < 3; i++) printf("%" PRIu64 "\n", rng_next());
    return 0;
}
