// Binary trees. Usage: binary_trees <max_depth>. Prints total nodes checked.
//
// Goose has no heap, so (as the project plan states) each tree's nodes live in
// a node pool: a grow-only array owned by the function that builds the tree,
// linked by 4-byte self-relative references. The whole tree is freed in one
// step when that owner's scope ends, instead of node by node as in C.

import std;
import os;

struct Node { left: Node&<u32>?, right: Node&<u32>? }

recursive fn build(nodes: Node[>..]&, depth: i64) -> Node& {
    let node .= nodes.push(Node { .. });
    if depth > 0 {
        node.left .= build(nodes, depth - 1);
        node.right .= build(nodes, depth - 1);
    }
    return node;
}

recursive fn check(n: Node&) -> u64 {
    var total: u64 = 1;
    let l = n.left;
    if l { total += check(l); }
    let r = n.right;
    if r { total += check(r); }
    return total;
}

// Builds one tree in its own pool, checks it, frees it on return.
fn build_and_check(depth: i64) -> u64 {
    var nodes: Node[>..] = [];
    let root .= build(nodes, depth);
    return check(root);
}

fn main() {
    let args = args();
    guard args.len >= 2 else { write_stderr("usage: binary_trees <max_depth>\n"); exit(1); }
    let arg, ok = parse_int(args[1]);
    guard ok else { write_stderr("usage: binary_trees <max_depth>\n"); exit(1); }
    let min_depth = 4;
    let max_depth = max(arg, min_depth + 2);

    var total: u64 = 0;

    // 1. stretch tree
    total += build_and_check(max_depth + 1);

    // 2. long-lived tree, its pool kept until the end of main
    var long_nodes: Node[>..] = [];
    let long_lived .= build(long_nodes, max_depth);

    // 3. many short-lived trees
    var d = min_depth;
    while d <= max_depth {
        let iterations = 1 << (max_depth - d + min_depth);
        for i in iterations { total += build_and_check(d); }
        d += 2;
    }

    total += check(long_lived);
    print(total);
}
