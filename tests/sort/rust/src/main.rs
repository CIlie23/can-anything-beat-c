// Hand-written quicksort (Hoare, middle pivot) on i64. Usage: sort <n>.
// Prints "<sorted 1/0> <sum>".

struct Rng(u64);

impl Rng {
    fn next(&mut self) -> u64 {
        let mut x = self.0;
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        self.0 = x;
        x
    }
}

/// Sorts a[lo..=hi]. Indices are signed so j can reach lo - 1, as in the C version.
fn quicksort(a: &mut [i64], lo: isize, hi: isize) {
    if lo >= hi {
        return;
    }
    let pivot = a[(lo + (hi - lo) / 2) as usize];
    let mut i = lo - 1;
    let mut j = hi + 1;
    loop {
        i += 1;
        while a[i as usize] < pivot {
            i += 1;
        }
        j -= 1;
        while a[j as usize] > pivot {
            j -= 1;
        }
        if i >= j {
            break;
        }
        a.swap(i as usize, j as usize);
    }
    quicksort(a, lo, j);
    quicksort(a, j + 1, hi);
}

fn main() {
    let n: usize = match std::env::args().nth(1).and_then(|s| s.parse().ok()) {
        Some(n) => n,
        None => {
            eprintln!("usage: sort <n>");
            std::process::exit(1);
        }
    };
    let mut rng = Rng(12345);
    let mut a: Vec<i64> = (0..n).map(|_| (rng.next() % 1_000_000_000) as i64).collect();

    quicksort(&mut a, 0, n as isize - 1);

    let sorted = a.windows(2).all(|w| w[0] <= w[1]);
    let sum: i64 = a.iter().sum();
    println!("{} {}", sorted as i32, sum);
}
