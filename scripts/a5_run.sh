#!/system/bin/sh
# Runs on the Allview A5 Ready, inside the bundle that scripts/a5_build.sh made.
# Copied to the phone with:  adb push build/a5 /data/local/tmp/bench
# Started with:              adb shell "cd /data/local/tmp/bench && sh a5_run.sh"
#
# For every line of plan.txt (test, size, arguments) and every language it:
#   1. runs the program once and keeps its output (checked against C on the PC),
#   2. waits COOLDOWN seconds,
#   3. times it with hyperfine -N (WARMUPS warm-ups, at least MIN_RUNS runs),
#   4. measures peak memory 3 times with the peakmem helper.
# Nothing is skipped because of a bad output: the PC decides what counts.
# A failure in one program never stops the rest. Everything lands in results/.
# Plain sh only (Android 6 has a minimal shell and toybox).

cd "$(dirname "$0")" || exit 1
. ./run.conf                       # WARMUPS, MIN_RUNS, COOLDOWN
LANGS="c cpp rust zig go goose"
LOG=results/log.txt
mkdir -p results/json results/out results/mem
chmod 755 hyperfine peakmem bin/* 2>/dev/null

say() { echo "$*"; echo "$*" >> "$LOG"; }

lines=0
while read -r t size args; do lines=$((lines + 1)); done < plan.txt
total=$((lines * 6))
n=0
say "start $(date) on $(getprop ro.product.model 2>/dev/null) cooldown=${COOLDOWN}s warmups=$WARMUPS min_runs=$MIN_RUNS"

while read -r t size args; do
  for l in $LANGS; do
    n=$((n + 1))
    b=bin/${t}_$l
    tag=${l}_${t}_${size}
    if [ ! -f "$b" ]; then say "SKIP [$n/$total] $tag: no binary"; continue; fi
    # 1. output for the check
    if ! ./$b $args > results/out/$tag.txt 2>&1 < /dev/null; then
      say "FAIL [$n/$total] $tag: program exited with an error"
      continue
    fi
    # 2. pause
    sleep "$COOLDOWN"
    # 3. timing
    say "[$n/$total] time $t/$l $size $args"
    if ! ./hyperfine -N --style basic --warmup "$WARMUPS" --min-runs "$MIN_RUNS" \
         --export-json results/json/$tag.json "./$b $args" < /dev/null >> "$LOG" 2>&1; then
      say "FAIL [$n/$total] $tag: hyperfine failed"
    fi
    # 4. peak memory, 3 runs
    : > results/mem/$tag.txt
    for i in 1 2 3; do
      ./peakmem ./$b $args >> results/mem/$tag.txt 2>> "$LOG" < /dev/null
    done
  done
done < plan.txt

say "done $(date)"
