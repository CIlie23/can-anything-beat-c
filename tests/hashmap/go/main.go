// Hand-written hash map: open addressing, linear probing, u64 keys/values.
// Same design as tests/hashmap/c/main.c (Go's built-in map is not used).
// Usage: hashmap <n>. Prints sum of found values.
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

type Map struct {
	keys   []uint64
	values []uint64
	count  uint64
	bits   uint
}

func newMap(bits uint) *Map {
	return &Map{
		keys:   make([]uint64, 1<<bits),
		values: make([]uint64, 1<<bits),
		bits:   bits,
	}
}

func (m *Map) slotOf(key uint64) uint64 {
	return (key * 11400714819323198485) >> (64 - m.bits)
}

func (m *Map) putNoGrow(key, value uint64) {
	mask := uint64(len(m.keys) - 1)
	s := m.slotOf(key)
	for m.keys[s] != 0 {
		if m.keys[s] == key {
			m.values[s] = value
			return
		}
		s = (s + 1) & mask
	}
	m.keys[s] = key
	m.values[s] = value
	m.count++
}

func (m *Map) grow() {
	bigger := newMap(m.bits + 1)
	for i, k := range m.keys {
		if k != 0 {
			bigger.putNoGrow(k, m.values[i])
		}
	}
	*m = *bigger
}

func (m *Map) Put(key, value uint64) {
	if (m.count+1)*2 > uint64(len(m.keys)) {
		m.grow()
	}
	m.putNoGrow(key, value)
}

func (m *Map) Get(key uint64) (uint64, bool) {
	mask := uint64(len(m.keys) - 1)
	s := m.slotOf(key)
	for m.keys[s] != 0 {
		if m.keys[s] == key {
			return m.values[s], true
		}
		s = (s + 1) & mask
	}
	return 0, false
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "usage: hashmap <n>")
		os.Exit(1)
	}
	n, _ := strconv.ParseUint(os.Args[1], 10, 64)

	inserted := make([]uint64, n)
	m := newMap(4)
	for i := uint64(0); i < n; i++ {
		k := rngNext()
		inserted[i] = k
		m.Put(k, i)
	}

	var sum uint64
	for _, k := range inserted {
		if v, ok := m.Get(k); ok {
			sum += v
		}
	}
	for i := uint64(0); i < n; i++ {
		if v, ok := m.Get(rngNext()); ok {
			sum += v
		}
	}
	fmt.Println(sum)
}
