// Hand-written quicksort (Hoare, middle pivot) on i64. Usage: sort <n>.
// Prints "<sorted 1/0> <sum>".
const std = @import("std");

var rng_state: u64 = 12345;

fn rngNext() u64 {
    var x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

/// Sorts a[lo..hi] inclusive. Indices are signed so j can reach lo - 1, as in C.
fn quicksort(a: []i64, lo: isize, hi: isize) void {
    if (lo >= hi) return;
    const pivot = a[@intCast(lo + @divTrunc(hi - lo, 2))];
    var i = lo - 1;
    var j = hi + 1;
    while (true) {
        i += 1;
        while (a[@intCast(i)] < pivot) i += 1;
        j -= 1;
        while (a[@intCast(j)] > pivot) j -= 1;
        if (i >= j) break;
        std.mem.swap(i64, &a[@intCast(i)], &a[@intCast(j)]);
    }
    quicksort(a, lo, j);
    quicksort(a, j + 1, hi);
}

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 2) std.process.fatal("usage: sort <n>", .{});
    const n = try std.fmt.parseInt(usize, args[1], 10);

    const a = try init.gpa.alloc(i64, n);
    defer init.gpa.free(a);
    for (a) |*v| v.* = @intCast(rngNext() % 1000000000);

    quicksort(a, 0, @as(isize, @intCast(n)) - 1);

    var sorted: u8 = 1;
    var sum: i64 = 0;
    for (a, 0..) |v, i| {
        if (i > 0 and a[i - 1] > v) sorted = 0;
        sum += v;
    }

    var buf: [64]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &buf);
    try out.interface.print("{d} {d}\n", .{ sorted, sum });
    try out.interface.flush();
}
