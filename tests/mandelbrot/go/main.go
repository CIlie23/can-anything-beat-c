// Parallel Mandelbrot. Usage: mandelbrot <size> <threads>. Prints points inside.
// One goroutine per thread, rows interleaved; per-goroutine counters summed after Wait.
package main

import (
	"fmt"
	"os"
	"strconv"
	"sync"
)

const maxIter = 50

func countRows(size, threads, id int) uint64 {
	var count uint64
	for y := id; y < size; y += threads {
		ci := 2.0*float64(y)/float64(size) - 1.0
		for x := 0; x < size; x++ {
			cr := 2.0*float64(x)/float64(size) - 1.5
			zr, zi := 0.0, 0.0
			inside := true
			for i := 0; i < maxIter; i++ {
				tr := zr*zr - zi*zi + cr
				ti := 2.0*zr*zi + ci
				zr, zi = tr, ti
				if zr*zr+zi*zi > 4.0 {
					inside = false
					break
				}
			}
			if inside {
				count++
			}
		}
	}
	return count
}

func main() {
	if len(os.Args) < 3 {
		fmt.Fprintln(os.Stderr, "usage: mandelbrot <size> <threads>")
		os.Exit(1)
	}
	size, _ := strconv.Atoi(os.Args[1])
	threads, _ := strconv.Atoi(os.Args[2])
	if size < 1 || threads < 1 {
		fmt.Fprintln(os.Stderr, "size and threads must be >= 1")
		os.Exit(1)
	}

	counts := make([]uint64, threads)
	var wg sync.WaitGroup
	for t := 0; t < threads; t++ {
		wg.Add(1)
		go func(t int) {
			defer wg.Done()
			counts[t] = countRows(size, threads, t)
		}(t)
	}
	wg.Wait()

	var total uint64
	for _, c := range counts {
		total += c
	}
	fmt.Println(total)
}
