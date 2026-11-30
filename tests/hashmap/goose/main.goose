// Hand-written hash map: open addressing, linear probing, u64 keys/values.
// Same design as tests/hashmap/c/main.c (Goose's dictionary is not used).
// Usage: hashmap <n>. Prints sum of found values.
//
// One difference forced by Goose's memory model: there is no heap to allocate
// a second, bigger table in and then free the old one. To grow, the map copies
// its current entries to a temporary, doubles its own arrays in place (they are
// the top of their own data stacks, so they never move) and re-inserts. Same
// growth rule, hash and probing as C.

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

root struct Map {
    count: i64 = 0,
    bits: i64 = 4,
    keys: u64[>..] = [],
    values: u64[>..] = [],
}

fn slot_of(m: Map&, key: u64) -> i64 {
    return ((key * 11400714819323198485) >> ((64 - m.bits) as u64)) as i64;
}

fn put_no_grow(m: Map&, key: u64, value: u64) {
    let mask = m.keys.len - 1;
    var s = slot_of(m, key);
    while m.keys[s] != 0 {
        if m.keys[s] == key { m.values[s] = value; return; }
        s = (s + 1) & mask;
    }
    m.keys[s] = key;
    m.values[s] = value;
    m.count += 1;
}

fn grow(m: Map&) {
    let old_keys = copy(m.keys);
    let old_values = copy(m.values);
    m.bits += 1;
    fill(m.keys, 0);
    m.keys.resize(1 << m.bits, 0);
    fill(m.values, 0);
    m.values.resize(1 << m.bits, 0);
    m.count = 0;
    for i in old_keys.len {
        if old_keys[i] != 0 { put_no_grow(m, old_keys[i], old_values[i]); }
    }
}

fn put(m: Map&, key: u64, value: u64) {
    if (m.count + 1) * 2 > m.keys.len { grow(m); }
    put_no_grow(m, key, value);
}

fn get(m: Map&, key: u64) -> u64, bool {
    let mask = m.keys.len - 1;
    var s = slot_of(m, key);
    while m.keys[s] != 0 {
        if m.keys[s] == key { return m.values[s], true; }
        s = (s + 1) & mask;
    }
    return 0, false;
}

fn main() {
    let args = args();
    guard args.len >= 2 else { write_stderr("usage: hashmap <n>\n"); exit(1); }
    let n, ok = parse_int(args[1]);
    guard ok else { write_stderr("usage: hashmap <n>\n"); exit(1); }

    var m = Map { .. };
    m.keys.resize(1 << m.bits, 0);
    m.values.resize(1 << m.bits, 0);

    var inserted: u64[>..] = [];
    for i in n {
        let k = rng_next();
        inserted.push(k);
        put(m, k, i as u64);
    }

    var sum: u64 = 0;
    for k in inserted {
        let v, found = get(m, k);
        if found { sum += v; }
    }
    for i in n {
        let v, found = get(m, rng_next());
        if found { sum += v; }
    }
    print(sum);
}
