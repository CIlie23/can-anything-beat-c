#!/usr/bin/env bash
# Times every C reference program with hyperfine and saves one JSON per test.
# usage: scripts/time_c.sh <device> <small|medium|large> <threads>
#   e.g. scripts/time_c.sh ryzen-win large 16
# Sizes below are PROVISIONAL (picked so "large" takes ~1 s on a laptop).
# Final sizes go in config.toml after timing C on the A5 Ready.
cd "$(dirname "$0")/.." || exit 1
DEV="${1:?usage: time_c.sh <device> <small|medium|large> <threads>}"
SIZE="${2:?size label: small, medium or large}"
THREADS="${3:?threads for mandelbrot}"
EXT=""; case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) EXT=".exe";; esac

case "$SIZE" in
  small)  NBODY=1000000;  SORT=1000000;  TREES=14; HMAP=500000;  MANDEL=1000 ;;
  medium) NBODY=5000000;  SORT=3000000;  TREES=16; HMAP=1500000; MANDEL=4000 ;;
  large)  NBODY=20000000; SORT=10000000; TREES=18; HMAP=5000000; MANDEL=8000 ;;
  *) echo "size must be small, medium or large"; exit 1 ;;
esac

scripts/check_c.sh "$THREADS" || { echo "check failed, not timing"; exit 1; }
OUT=results/raw/$DEV; mkdir -p "$OUT"
bin() { echo "tests/$1/c/bin/$1$EXT"; }

# startup is built by check_startup.sh's layout; build it here too
mkdir -p tests/startup/c/bin
gcc -O3 tests/startup/c/main.c -o tests/startup/c/bin/startup$EXT

time_one() { # test, args...
  local t=$1; shift
  hyperfine -N --warmup 3 --runs 10 \
    --export-json "$OUT/c_${t}_${SIZE}.json" "$(bin "$t") $*"
}

time_one startup                                   # same for every size label
time_one nbody        $NBODY
time_one sort         $SORT
time_one binary_trees $TREES
time_one hashmap      $HMAP
time_one mandelbrot   $MANDEL $THREADS

echo; echo "Binary sizes (bytes, not stripped):"
for t in startup nbody sort binary_trees hashmap mandelbrot; do
  printf "  %-13s %s\n" "$t" "$(wc -c < "$(bin $t)")"
done
echo "JSON saved in $OUT/"
