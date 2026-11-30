// Hand-written quicksort (Hoare, middle pivot) on int64. Usage: sort <n>.
// Prints "<sorted 1/0> <sum>".
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <vector>

static uint64_t rng_state = 12345;

static uint64_t rng_next() {
    uint64_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

// Sorts a[lo..hi] inclusive.
static void quicksort(std::vector<int64_t> &a, int64_t lo, int64_t hi) {
    if (lo >= hi) return;
    int64_t pivot = a[lo + (hi - lo) / 2];
    int64_t i = lo - 1;
    int64_t j = hi + 1;
    for (;;) {
        do { i++; } while (a[i] < pivot);
        do { j--; } while (a[j] > pivot);
        if (i >= j) break;
        std::swap(a[i], a[j]);
    }
    quicksort(a, lo, j);
    quicksort(a, j + 1, hi);
}

int main(int argc, char **argv) {
    if (argc < 2) { std::fprintf(stderr, "usage: sort <n>\n"); return 1; }
    int64_t n = std::atoll(argv[1]);
    std::vector<int64_t> a(static_cast<std::size_t>(n));
    for (auto &v : a) v = static_cast<int64_t>(rng_next() % 1000000000u);

    quicksort(a, 0, n - 1);

    int sorted = 1;
    int64_t sum = 0;
    for (int64_t i = 0; i < n; i++) {
        if (i > 0 && a[i - 1] > a[i]) sorted = 0;
        sum += a[i];
    }
    std::printf("%d %lld\n", sorted, static_cast<long long>(sum));
    return 0;
}
