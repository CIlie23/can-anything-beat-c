/* Hand-written hash map: open addressing, linear probing, u64 keys and values.
   Usage: hashmap <n>

   Design (same in every language):
   - capacity is a power of two, starts at 16
   - grow (double, reinsert everything) before an insert when (count + 1) * 2 > capacity
   - key 0 means "empty slot" (rng_next never returns 0)
   - slot = (key * 11400714819323198485) >> (64 - bits)   (wrapping u64 multiply)
   - inserting an existing key overwrites its value

   Work:
   1. insert n keys from rng_next(), value = i (0..n-1); keys are also kept in an array
   2. look up all n keys (hits), then n new keys from rng_next() (almost all misses)
   3. print the sum of all values found (wrapping u64) */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static uint64_t rng_state = 12345;

static uint64_t rng_next(void) {
    uint64_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

typedef struct {
    uint64_t *keys;
    uint64_t *values;
    uint64_t capacity;
    uint64_t count;
    int bits;
} Map;

static uint64_t slot_of(const Map *m, uint64_t key) {
    return (key * 11400714819323198485ull) >> (64 - m->bits);
}

static void map_init(Map *m, int bits) {
    m->bits = bits;
    m->capacity = (uint64_t)1 << bits;
    m->count = 0;
    m->keys = calloc(m->capacity, sizeof *m->keys);
    m->values = calloc(m->capacity, sizeof *m->values);
    if (!m->keys || !m->values) { fprintf(stderr, "out of memory\n"); exit(1); }
}

static void map_free(Map *m) {
    free(m->keys);
    free(m->values);
}

static void map_put_no_grow(Map *m, uint64_t key, uint64_t value) {
    uint64_t mask = m->capacity - 1;
    uint64_t s = slot_of(m, key);
    while (m->keys[s] != 0) {
        if (m->keys[s] == key) { m->values[s] = value; return; }
        s = (s + 1) & mask;
    }
    m->keys[s] = key;
    m->values[s] = value;
    m->count++;
}

static void map_grow(Map *m) {
    Map bigger;
    map_init(&bigger, m->bits + 1);
    for (uint64_t i = 0; i < m->capacity; i++)
        if (m->keys[i] != 0) map_put_no_grow(&bigger, m->keys[i], m->values[i]);
    map_free(m);
    *m = bigger;
}

static void map_put(Map *m, uint64_t key, uint64_t value) {
    if ((m->count + 1) * 2 > m->capacity) map_grow(m);
    map_put_no_grow(m, key, value);
}

/* Returns 1 and sets *value if found, else 0. */
static int map_get(const Map *m, uint64_t key, uint64_t *value) {
    uint64_t mask = m->capacity - 1;
    uint64_t s = slot_of(m, key);
    while (m->keys[s] != 0) {
        if (m->keys[s] == key) { *value = m->values[s]; return 1; }
        s = (s + 1) & mask;
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: hashmap <n>\n"); return 1; }
    uint64_t n = strtoull(argv[1], NULL, 10);

    uint64_t *inserted = malloc(n * sizeof *inserted);
    if (!inserted) { fprintf(stderr, "out of memory\n"); return 1; }

    Map m;
    map_init(&m, 4);
    for (uint64_t i = 0; i < n; i++) {
        uint64_t k = rng_next();
        inserted[i] = k;
        map_put(&m, k, i);
    }

    uint64_t sum = 0, v;
    for (uint64_t i = 0; i < n; i++)
        if (map_get(&m, inserted[i], &v)) sum += v;
    for (uint64_t i = 0; i < n; i++)
        if (map_get(&m, rng_next(), &v)) sum += v;

    printf("%" PRIu64 "\n", sum);
    map_free(&m);
    free(inserted);
    return 0;
}
