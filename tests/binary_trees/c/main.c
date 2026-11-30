/* Binary trees (benchmarks-game shape, single-threaded).
   Usage: binary_trees <max_depth>
   Every node is a separate malloc/free in C. Prints the total number of
   nodes visited by all checks. */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    struct Node *left, *right;
} Node;

static Node *build(int depth) {
    Node *n = malloc(sizeof *n);
    if (!n) { fprintf(stderr, "out of memory\n"); exit(1); }
    if (depth > 0) {
        n->left = build(depth - 1);
        n->right = build(depth - 1);
    } else {
        n->left = n->right = NULL;
    }
    return n;
}

static uint64_t check(const Node *n) {
    if (!n->left) return 1;
    return 1 + check(n->left) + check(n->right);
}

static void destroy(Node *n) {
    if (n->left) {
        destroy(n->left);
        destroy(n->right);
    }
    free(n);
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: binary_trees <max_depth>\n"); return 1; }
    const int min_depth = 4;
    int max_depth = atoi(argv[1]);
    if (max_depth < min_depth + 2) max_depth = min_depth + 2;

    uint64_t total = 0;

    /* 1. stretch tree */
    Node *stretch = build(max_depth + 1);
    total += check(stretch);
    destroy(stretch);

    /* 2. long-lived tree, kept until the end */
    Node *long_lived = build(max_depth);

    /* 3. many short-lived trees */
    for (int d = min_depth; d <= max_depth; d += 2) {
        uint64_t iterations = (uint64_t)1 << (max_depth - d + min_depth);
        for (uint64_t i = 0; i < iterations; i++) {
            Node *t = build(d);
            total += check(t);
            destroy(t);
        }
    }

    total += check(long_lived);
    destroy(long_lived);

    printf("%" PRIu64 "\n", total);
    return 0;
}
