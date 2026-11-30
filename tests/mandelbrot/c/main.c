/* Parallel Mandelbrot: count points inside the set.
   Usage: mandelbrot <size> <threads>

   - image is size x size; pixel (x, y) maps to
       cr = 2.0 * x / size - 1.5,  ci = 2.0 * y / size - 1.0
   - 50 iterations max; a point escapes when zr*zr + zi*zi > 4.0
   - rows are split interleaved: thread t does rows t, t+threads, t+2*threads, ...
   - each thread counts into its own variable; counts are added after join
   Prints the number of points that never escape. */
#include <inttypes.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define MAX_ITER 50

typedef struct {
    int size, threads, id;
    uint64_t count;
} Job;

static void *worker(void *arg) {
    Job *job = arg;
    int size = job->size;
    uint64_t count = 0;
    for (int y = job->id; y < size; y += job->threads) {
        double ci = 2.0 * y / size - 1.0;
        for (int x = 0; x < size; x++) {
            double cr = 2.0 * x / size - 1.5;
            double zr = 0.0, zi = 0.0;
            int inside = 1;
            for (int i = 0; i < MAX_ITER; i++) {
                double tr = zr * zr - zi * zi + cr;
                double ti = 2.0 * zr * zi + ci;
                zr = tr;
                zi = ti;
                if (zr * zr + zi * zi > 4.0) { inside = 0; break; }
            }
            count += (uint64_t)inside;
        }
    }
    job->count = count;
    return NULL;
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: mandelbrot <size> <threads>\n"); return 1; }
    int size = atoi(argv[1]);
    int threads = atoi(argv[2]);
    if (size < 1 || threads < 1) { fprintf(stderr, "size and threads must be >= 1\n"); return 1; }

    pthread_t *tids = malloc((size_t)threads * sizeof *tids);
    Job *jobs = malloc((size_t)threads * sizeof *jobs);
    if (!tids || !jobs) { fprintf(stderr, "out of memory\n"); return 1; }

    for (int t = 0; t < threads; t++) {
        jobs[t] = (Job){size, threads, t, 0};
        if (pthread_create(&tids[t], NULL, worker, &jobs[t]) != 0) {
            fprintf(stderr, "pthread_create failed\n");
            return 1;
        }
    }
    uint64_t total = 0;
    for (int t = 0; t < threads; t++) {
        pthread_join(tids[t], NULL);
        total += jobs[t].count;
    }
    printf("%" PRIu64 "\n", total);
    free(tids);
    free(jobs);
    return 0;
}
