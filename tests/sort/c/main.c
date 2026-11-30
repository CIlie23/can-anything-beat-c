/* Hand-written quicksort (Hoare partition, middle-element pivot) on i64.
   Usage: sort <n>
   Fills n values with rng_next() % 1000000000, sorts, then prints
   "<sorted 1/0> <sum>". */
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

/* Sorts a[lo..hi] inclusive. */
static void quicksort(int64_t *a, int64_t lo, int64_t hi) {
    if (lo >= hi) return;
    int64_t pivot = a[lo + (hi - lo) / 2];
    int64_t i = lo - 1;
    int64_t j = hi + 1;
    for (;;) {
        do { i++; } while (a[i] < pivot);
        do { j--; } while (a[j] > pivot);
        if (i >= j) break;
        int64_t t = a[i]; a[i] = a[j]; a[j] = t;
    }
    quicksort(a, lo, j);
    quicksort(a, j + 1, hi);
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: sort <n>\n"); return 1; }
    int64_t n = atoll(argv[1]);
    int64_t *a = malloc((size_t)n * sizeof *a);
    if (!a) { fprintf(stderr, "out of memory\n"); return 1; }

    for (int64_t i = 0; i < n; i++) a[i] = (int64_t)(rng_next() % 1000000000u);

    quicksort(a, 0, n - 1);

    int sorted = 1;
    int64_t sum = 0;
    for (int64_t i = 0; i < n; i++) {
        if (i > 0 && a[i - 1] > a[i]) sorted = 0;
        sum += a[i];
    }
    printf("%d %" PRId64 "\n", sorted, sum);
    free(a);
    return 0;
}
