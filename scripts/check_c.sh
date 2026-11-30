#!/usr/bin/env bash
# Builds every C reference program (release, gcc -O3) and runs each at a tiny size.
# usage: scripts/check_c.sh [threads]   (threads for mandelbrot, default 4)
cd "$(dirname "$0")/.." || exit 1
CC="${CC:-gcc}"
CFLAGS="-O3"
THREADS="${1:-4}"
T=tests
fail=0

build() { # test, extra libs
  mkdir -p $T/$1/c/bin
  if $CC $CFLAGS $T/$1/c/main.c -o $T/$1/c/bin/$1 $2 2>/tmp/c_$1.log; then return 0
  else echo "BUILD FAIL  $1  (log: /tmp/c_$1.log)"; fail=1; return 1; fi
}
run() { # test, args...
  local t=$1; shift
  printf "%-13s %-10s -> " "$t" "$*"
  $T/$t/c/bin/$t "$@" || { echo "RUN FAIL"; fail=1; }
}

build nbody -lm             && run nbody 1000
build sort                  && run sort 100000
build binary_trees          && run binary_trees 10
build hashmap               && run hashmap 100000
build mandelbrot -pthread   && run mandelbrot 200 "$THREADS"

[ $fail = 0 ] && echo "ALL OK" || echo "SOME FAILED"
exit $fail
