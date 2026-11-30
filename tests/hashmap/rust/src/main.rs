// Hand-written hash map: open addressing, linear probing, u64 keys/values.
// Same design as tests/hashmap/c/main.c (std's HashMap is not used).
// Usage: hashmap <n>. Prints sum of found values.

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

struct Map {
    keys: Vec<u64>,
    values: Vec<u64>,
    count: usize,
    bits: u32,
}

impl Map {
    fn new(bits: u32) -> Self {
        Map { keys: vec![0; 1 << bits], values: vec![0; 1 << bits], count: 0, bits }
    }

    fn slot_of(&self, key: u64) -> usize {
        (key.wrapping_mul(11400714819323198485) >> (64 - self.bits)) as usize
    }

    fn put_no_grow(&mut self, key: u64, value: u64) {
        let mask = self.keys.len() - 1;
        let mut s = self.slot_of(key);
        while self.keys[s] != 0 {
            if self.keys[s] == key {
                self.values[s] = value;
                return;
            }
            s = (s + 1) & mask;
        }
        self.keys[s] = key;
        self.values[s] = value;
        self.count += 1;
    }

    fn grow(&mut self) {
        let mut bigger = Map::new(self.bits + 1);
        for (&k, &v) in self.keys.iter().zip(&self.values) {
            if k != 0 {
                bigger.put_no_grow(k, v);
            }
        }
        *self = bigger;
    }

    fn put(&mut self, key: u64, value: u64) {
        if (self.count + 1) * 2 > self.keys.len() {
            self.grow();
        }
        self.put_no_grow(key, value);
    }

    fn get(&self, key: u64) -> Option<u64> {
        let mask = self.keys.len() - 1;
        let mut s = self.slot_of(key);
        while self.keys[s] != 0 {
            if self.keys[s] == key {
                return Some(self.values[s]);
            }
            s = (s + 1) & mask;
        }
        None
    }
}

fn main() {
    let n: u64 = match std::env::args().nth(1).and_then(|s| s.parse().ok()) {
        Some(n) => n,
        None => {
            eprintln!("usage: hashmap <n>");
            std::process::exit(1);
        }
    };
    let mut rng = Rng(12345);
    let mut inserted = Vec::with_capacity(n as usize);
    let mut m = Map::new(4);
    for i in 0..n {
        let k = rng.next();
        inserted.push(k);
        m.put(k, i);
    }

    let mut sum: u64 = 0;
    for &k in &inserted {
        if let Some(v) = m.get(k) {
            sum = sum.wrapping_add(v);
        }
    }
    for _ in 0..n {
        if let Some(v) = m.get(rng.next()) {
            sum = sum.wrapping_add(v);
        }
    }
    println!("{sum}");
}
