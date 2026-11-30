// Parallel Mandelbrot. Usage: mandelbrot <size> <threads>. Prints points inside.
// Scoped threads, rows interleaved; per-thread counts summed after join.
use std::thread;

const MAX_ITER: u32 = 50;

fn count_rows(size: usize, threads: usize, id: usize) -> u64 {
    let mut count = 0u64;
    for y in (id..size).step_by(threads) {
        let ci = 2.0 * y as f64 / size as f64 - 1.0;
        for x in 0..size {
            let cr = 2.0 * x as f64 / size as f64 - 1.5;
            let (mut zr, mut zi) = (0.0f64, 0.0f64);
            let mut inside = true;
            for _ in 0..MAX_ITER {
                let tr = zr * zr - zi * zi + cr;
                let ti = 2.0 * zr * zi + ci;
                zr = tr;
                zi = ti;
                if zr * zr + zi * zi > 4.0 {
                    inside = false;
                    break;
                }
            }
            count += inside as u64;
        }
    }
    count
}

fn main() {
    let args: Vec<usize> = std::env::args().skip(1).filter_map(|s| s.parse().ok()).collect();
    if args.len() < 2 || args[0] < 1 || args[1] < 1 {
        eprintln!("usage: mandelbrot <size> <threads>   (both >= 1)");
        std::process::exit(1);
    }
    let (size, threads) = (args[0], args[1]);

    let total: u64 = thread::scope(|s| {
        let handles: Vec<_> = (0..threads)
            .map(|t| s.spawn(move || count_rows(size, threads, t)))
            .collect();
        handles.into_iter().map(|h| h.join().unwrap()).sum()
    });
    println!("{total}");
}
