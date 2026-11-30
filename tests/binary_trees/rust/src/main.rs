// Binary trees. Usage: binary_trees <max_depth>. Prints total nodes checked.
// Every node is its own heap allocation (Box), freed when its tree is dropped.

struct Node {
    children: Option<(Box<Node>, Box<Node>)>,
}

fn build(depth: u32) -> Box<Node> {
    if depth > 0 {
        Box::new(Node { children: Some((build(depth - 1), build(depth - 1))) })
    } else {
        Box::new(Node { children: None })
    }
}

fn check(n: &Node) -> u64 {
    match &n.children {
        Some((l, r)) => 1 + check(l) + check(r),
        None => 1,
    }
}

fn main() {
    let arg: u32 = match std::env::args().nth(1).and_then(|s| s.parse().ok()) {
        Some(n) => n,
        None => {
            eprintln!("usage: binary_trees <max_depth>");
            std::process::exit(1);
        }
    };
    let min_depth = 4;
    let max_depth = arg.max(min_depth + 2);

    let mut total: u64 = 0;

    // 1. stretch tree, dropped right after checking
    total += check(&build(max_depth + 1));

    // 2. long-lived tree
    let long_lived = build(max_depth);

    // 3. many short-lived trees
    for d in (min_depth..=max_depth).step_by(2) {
        let iterations = 1u64 << (max_depth - d + min_depth);
        for _ in 0..iterations {
            total += check(&build(d));
        }
    }

    total += check(&long_lived);
    drop(long_lived);

    println!("{total}");
}
