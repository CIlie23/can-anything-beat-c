// Binary trees. Usage: binary_trees <max_depth>. Prints total nodes checked.
// Every node is its own heap allocation (std::unique_ptr), like C's malloc per node.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <memory>

struct Node {
    std::unique_ptr<Node> left, right;
};

static std::unique_ptr<Node> build(int depth) {
    auto n = std::make_unique<Node>();
    if (depth > 0) {
        n->left = build(depth - 1);
        n->right = build(depth - 1);
    }
    return n;
}

static uint64_t check(const Node &n) {
    if (!n.left) return 1;
    return 1 + check(*n.left) + check(*n.right);
}

int main(int argc, char **argv) {
    if (argc < 2) { std::fprintf(stderr, "usage: binary_trees <max_depth>\n"); return 1; }
    const int min_depth = 4;
    int max_depth = std::atoi(argv[1]);
    if (max_depth < min_depth + 2) max_depth = min_depth + 2;

    uint64_t total = 0;

    {   // 1. stretch tree, freed at the end of this scope
        auto stretch = build(max_depth + 1);
        total += check(*stretch);
    }

    // 2. long-lived tree
    auto long_lived = build(max_depth);

    // 3. many short-lived trees
    for (int d = min_depth; d <= max_depth; d += 2) {
        uint64_t iterations = uint64_t{1} << (max_depth - d + min_depth);
        for (uint64_t i = 0; i < iterations; i++) {
            auto t = build(d);
            total += check(*t);
        }
    }

    total += check(*long_lived);
    long_lived.reset();

    std::printf("%llu\n", static_cast<unsigned long long>(total));
    return 0;
}
