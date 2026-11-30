// Parallel Mandelbrot. Usage: mandelbrot <size> <threads>. Prints points inside.
// Rows interleaved across threads; per-thread counters summed after join.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <thread>
#include <vector>

constexpr int MAX_ITER = 50;

static uint64_t count_rows(int size, int threads, int id) {
    uint64_t count = 0;
    for (int y = id; y < size; y += threads) {
        double ci = 2.0 * y / size - 1.0;
        for (int x = 0; x < size; x++) {
            double cr = 2.0 * x / size - 1.5;
            double zr = 0.0, zi = 0.0;
            bool inside = true;
            for (int i = 0; i < MAX_ITER; i++) {
                double tr = zr * zr - zi * zi + cr;
                double ti = 2.0 * zr * zi + ci;
                zr = tr;
                zi = ti;
                if (zr * zr + zi * zi > 4.0) { inside = false; break; }
            }
            count += inside ? 1 : 0;
        }
    }
    return count;
}

int main(int argc, char **argv) {
    if (argc < 3) { std::fprintf(stderr, "usage: mandelbrot <size> <threads>\n"); return 1; }
    int size = std::atoi(argv[1]);
    int threads = std::atoi(argv[2]);
    if (size < 1 || threads < 1) { std::fprintf(stderr, "size and threads must be >= 1\n"); return 1; }

    std::vector<uint64_t> counts(static_cast<std::size_t>(threads), 0);
    std::vector<std::thread> pool;
    pool.reserve(static_cast<std::size_t>(threads));
    for (int t = 0; t < threads; t++)
        pool.emplace_back([&counts, size, threads, t] { counts[t] = count_rows(size, threads, t); });

    uint64_t total = 0;
    for (int t = 0; t < threads; t++) {
        pool[t].join();
        total += counts[t];
    }
    std::printf("%llu\n", static_cast<unsigned long long>(total));
    return 0;
}
