// Binary trees. Usage: binary_trees <max_depth>. Prints total nodes checked.
// Every node is its own allocation; Go's garbage collector frees them.
package main

import (
	"fmt"
	"os"
	"strconv"
)

type Node struct {
	left, right *Node
}

func build(depth int) *Node {
	if depth > 0 {
		return &Node{build(depth - 1), build(depth - 1)}
	}
	return &Node{}
}

func (n *Node) check() uint64 {
	if n.left == nil {
		return 1
	}
	return 1 + n.left.check() + n.right.check()
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "usage: binary_trees <max_depth>")
		os.Exit(1)
	}
	const minDepth = 4
	maxDepth, _ := strconv.Atoi(os.Args[1])
	if maxDepth < minDepth+2 {
		maxDepth = minDepth + 2
	}

	var total uint64

	// 1. stretch tree
	total += build(maxDepth + 1).check()

	// 2. long-lived tree
	longLived := build(maxDepth)

	// 3. many short-lived trees
	for d := minDepth; d <= maxDepth; d += 2 {
		iterations := uint64(1) << uint(maxDepth-d+minDepth)
		for i := uint64(0); i < iterations; i++ {
			total += build(d).check()
		}
	}

	total += longLived.check()

	fmt.Println(total)
}
