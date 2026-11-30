// Hand-written quicksort (Hoare, middle pivot) on i64. Usage: sort <n>.
// Prints "<sorted 1/0> <sum>".

import std;
import os;

var rng_state: u64 = 12345;

fn rng_next() -> u64 {
    var x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

// Sorts a[lo..hi] inclusive.
recursive fn quicksort(a: i64[:], lo: i64, hi: i64) {
    if lo >= hi { return; }
    let pivot = a[lo + (hi - lo) / 2];
    var i = lo - 1;
    var j = hi + 1;
    loop {
        i++;
        while a[i] < pivot { i++; }
        j--;
        while a[j] > pivot { j--; }
        if i >= j { break; }
        let t = a[i];
        a[i] = a[j];
        a[j] = t;
    }
    quicksort(a, lo, j);
    quicksort(a, j + 1, hi);
}

fn main() {
    let args = args();
    guard args.len >= 2 else { write_stderr("usage: sort <n>\n"); exit(1); }
    let n, ok = parse_int(args[1]);
    guard ok else { write_stderr("usage: sort <n>\n"); exit(1); }

    var a: i64[>..] = [];
    a.resize(n, 0);
    for &v in a { v = (rng_next() % 1000000000) as i64; }

    quicksort(a, 0, n - 1);

    var sorted = 1;
    var sum = 0;
    for i in n {
        if i > 0 && a[i - 1] > a[i] { sorted = 0; }
        sum += a[i];
    }
    print(sorted, " ", sum);
}
