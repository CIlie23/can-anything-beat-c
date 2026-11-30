// Binary trees. Usage: binary_trees <max_depth>. Prints total nodes checked.
// Every node is its own allocation from the allocator main() is given
// (std.heap.smp_allocator in ReleaseFast), freed node by node.
const std = @import("std");
const Allocator = std.mem.Allocator;

const Node = struct {
    left: ?*Node = null,
    right: ?*Node = null,
};

fn build(gpa: Allocator, depth: u32) Allocator.Error!*Node {
    const n = try gpa.create(Node);
    n.* = .{};
    if (depth > 0) {
        n.left = try build(gpa, depth - 1);
        n.right = try build(gpa, depth - 1);
    }
    return n;
}

fn check(n: *const Node) u64 {
    const l = n.left orelse return 1;
    return 1 + check(l) + check(n.right.?);
}

fn destroy(gpa: Allocator, n: *Node) void {
    if (n.left) |l| {
        destroy(gpa, l);
        destroy(gpa, n.right.?);
    }
    gpa.destroy(n);
}

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 2) std.process.fatal("usage: binary_trees <max_depth>", .{});
    const min_depth: u32 = 4;
    const max_depth = @max(try std.fmt.parseInt(u32, args[1], 10), min_depth + 2);

    var total: u64 = 0;

    // 1. stretch tree
    const stretch = try build(gpa, max_depth + 1);
    total += check(stretch);
    destroy(gpa, stretch);

    // 2. long-lived tree
    const long_lived = try build(gpa, max_depth);

    // 3. many short-lived trees
    var d = min_depth;
    while (d <= max_depth) : (d += 2) {
        const iterations = @as(u64, 1) << @intCast(max_depth - d + min_depth);
        var i: u64 = 0;
        while (i < iterations) : (i += 1) {
            const t = try build(gpa, d);
            total += check(t);
            destroy(gpa, t);
        }
    }

    total += check(long_lived);
    destroy(gpa, long_lived);

    var buf: [64]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &buf);
    try out.interface.print("{d}\n", .{total});
    try out.interface.flush();
}
