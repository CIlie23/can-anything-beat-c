// Hand-written quicksort (Hoare, middle pivot) on int64. Usage: sort <n>.
// Prints "<sorted 1/0> <sum>".
package main

import (
	"fmt"
	"os"
	"strconv"
)

var rngState uint64 = 12345

func rngNext() uint64 {
	x := rngState
	x ^= x << 13
	x ^= x >> 7
	x ^= x << 17
	rngState = x
	return x
}

// quicksort sorts a[lo..hi] inclusive.
func quicksort(a []int64, lo, hi int) {
	if lo >= hi {
		return
	}
	pivot := a[lo+(hi-lo)/2]
	i := lo - 1
	j := hi + 1
	for {
		i++
		for a[i] < pivot {
			i++
		}
		j--
		for a[j] > pivot {
			j--
		}
		if i >= j {
			break
		}
		a[i], a[j] = a[j], a[i]
	}
	quicksort(a, lo, j)
	quicksort(a, j+1, hi)
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "usage: sort <n>")
		os.Exit(1)
	}
	n, _ := strconv.Atoi(os.Args[1])
	a := make([]int64, n)
	for i := range a {
		a[i] = int64(rngNext() % 1000000000)
	}

	quicksort(a, 0, n-1)

	sorted := 1
	var sum int64
	for i, v := range a {
		if i > 0 && a[i-1] > v {
			sorted = 0
		}
		sum += v
	}
	fmt.Printf("%d %d\n", sorted, sum)
}
