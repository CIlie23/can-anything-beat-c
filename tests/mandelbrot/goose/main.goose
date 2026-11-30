// Parallel Mandelbrot. Usage: mandelbrot <size> <threads>. Prints points inside.
//
// Goose threads share no memory: each worker gets (size, threads, id) as
// arguments, counts its interleaved rows, and sends its count back through
// the typed queue for Count. Main adds the counts after all workers finish.

import std;
import os;

let MAX_ITER = 50;

struct Count { n: u64 }

fn count_rows(size: i64, threads: i64, id: i64) -> u64 {
    var count: u64 = 0;
    let fsize = size as f64;
    var y = id;
    while y < size {
        let ci = 2.0 * y / fsize - 1.0;
        for x in size {
            let cr = 2.0 * x / fsize - 1.5;
            var zr = 0.0;
            var zi = 0.0;
            var inside = true;
            for i in MAX_ITER {
                let tr = zr * zr - zi * zi + cr;
                let ti = 2.0 * zr * zi + ci;
                zr = tr;
                zi = ti;
                if zr * zr + zi * zi > 4.0 { inside = false; break; }
            }
            if inside { count += 1; }
        }
        y += threads;
    }
    return count;
}

thread_fn worker(size: i64, threads: i64, id: i64) {
    qput(Count { n: count_rows(size, threads, id) });
}

fn main() {
    let args = args();
    guard args.len >= 3 else { write_stderr("usage: mandelbrot <size> <threads>\n"); exit(1); }
    let size, ok1 = parse_int(args[1]);
    let threads, ok2 = parse_int(args[2]);
    guard ok1 && ok2 && size >= 1 && threads >= 1 else {
        write_stderr("size and threads must be >= 1\n");
        exit(1);
    }

    var ids: i64[>..] = [];
    for t in threads { ids.push(thread_spawn(worker, size, threads, t)); }
    var total: u64 = 0;
    for t in threads { total += qget<Count>().n; }
    for id in ids { thread_wait(id); }
    print(total);
}
