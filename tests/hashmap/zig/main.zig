// Hand-written hash map: open addressing, linear probing, u64 keys/values.
// Same design as tests/hashmap/c/main.c (std's HashMap is not used).
// Usage: hashmap <n>. Prints sum of found values.
const std = @import("std");
const Allocator = std.mem.Allocator;

var rng_state: u64 = 12345;

fn rngNext() u64 {
    var x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

const Map = struct {
    keys: []u64,
    values: []u64,
    count: usize = 0,
    bits: u6,

    fn init(gpa: Allocator, bits: u6) !Map {
        const cap = @as(usize, 1) << @intCast(bits);
        const keys = try gpa.alloc(u64, cap);
        @memset(keys, 0);
        const values = try gpa.alloc(u64, cap);
        @memset(values, 0);
        return .{ .keys = keys, .values = values, .bits = bits };
    }

    fn deinit(m: *Map, gpa: Allocator) void {
        gpa.free(m.keys);
        gpa.free(m.values);
    }

    fn slotOf(m: *const Map, key: u64) usize {
        return @intCast((key *% 11400714819323198485) >> @intCast(64 - @as(u7, m.bits)));
    }

    fn putNoGrow(m: *Map, key: u64, value: u64) void {
        const mask = m.keys.len - 1;
        var s = m.slotOf(key);
        while (m.keys[s] != 0) : (s = (s + 1) & mask) {
            if (m.keys[s] == key) {
                m.values[s] = value;
                return;
            }
        }
        m.keys[s] = key;
        m.values[s] = value;
        m.count += 1;
    }

    fn grow(m: *Map, gpa: Allocator) !void {
        var bigger = try Map.init(gpa, m.bits + 1);
        for (m.keys, m.values) |k, v| {
            if (k != 0) bigger.putNoGrow(k, v);
        }
        m.deinit(gpa);
        m.* = bigger;
    }

    fn put(m: *Map, gpa: Allocator, key: u64, value: u64) !void {
        if ((m.count + 1) * 2 > m.keys.len) try m.grow(gpa);
        m.putNoGrow(key, value);
    }

    fn get(m: *const Map, key: u64) ?u64 {
        const mask = m.keys.len - 1;
        var s = m.slotOf(key);
        while (m.keys[s] != 0) : (s = (s + 1) & mask) {
            if (m.keys[s] == key) return m.values[s];
        }
        return null;
    }
};

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 2) std.process.fatal("usage: hashmap <n>", .{});
    const n = try std.fmt.parseInt(usize, args[1], 10); // a count: usize also on 32-bit ARM

    const inserted = try gpa.alloc(u64, n);
    defer gpa.free(inserted);
    var m = try Map.init(gpa, 4);
    defer m.deinit(gpa);
    for (inserted, 0..) |*slot, i| {
        const k = rngNext();
        slot.* = k;
        try m.put(gpa, k, i);
    }

    var sum: u64 = 0;
    for (inserted) |k| {
        if (m.get(k)) |v| sum +%= v;
    }
    var i: u64 = 0;
    while (i < n) : (i += 1) {
        if (m.get(rngNext())) |v| sum +%= v;
    }

    var buf: [64]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &buf);
    try out.interface.print("{d}\n", .{sum});
    try out.interface.flush();
}
