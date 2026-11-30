// Parallel Mandelbrot. Usage: mandelbrot <size> <threads>. Prints points inside.
// std.Thread per worker, rows interleaved; per-thread counts summed after join.
const std = @import("std");

const max_iter = 50;

fn countRows(size: usize, threads: usize, id: usize, result: *u64) void {
    var count: u64 = 0;
    const fsize: f64 = @floatFromInt(size);
    var y = id;
    while (y < size) : (y += threads) {
        const ci = 2.0 * @as(f64, @floatFromInt(y)) / fsize - 1.0;
        for (0..size) |x| {
            const cr = 2.0 * @as(f64, @floatFromInt(x)) / fsize - 1.5;
            var zr: f64 = 0.0;
            var zi: f64 = 0.0;
            var inside = true;
            for (0..max_iter) |_| {
                const tr = zr * zr - zi * zi + cr;
                const ti = 2.0 * zr * zi + ci;
                zr = tr;
                zi = ti;
                if (zr * zr + zi * zi > 4.0) {
                    inside = false;
                    break;
                }
            }
            count += @intFromBool(inside);
        }
    }
    result.* = count;
}

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 3) std.process.fatal("usage: mandelbrot <size> <threads>", .{});
    const size = try std.fmt.parseInt(usize, args[1], 10);
    const threads = try std.fmt.parseInt(usize, args[2], 10);
    if (size < 1 or threads < 1) std.process.fatal("size and threads must be >= 1", .{});

    const counts = try gpa.alloc(u64, threads);
    defer gpa.free(counts);
    const handles = try gpa.alloc(std.Thread, threads);
    defer gpa.free(handles);

    for (handles, 0..) |*h, t| {
        h.* = try std.Thread.spawn(.{}, countRows, .{ size, threads, t, &counts[t] });
    }
    var total: u64 = 0;
    for (handles, counts) |h, *c| {
        h.join();
        total += c.*;
    }

    var buf: [64]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &buf);
    try out.interface.print("{d}\n", .{total});
    try out.interface.flush();
}
