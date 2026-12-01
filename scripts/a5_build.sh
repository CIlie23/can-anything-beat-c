#!/usr/bin/env bash
# Cross-compiles every test in every language for the Allview A5 Ready
# (32-bit ARMv7, Android 6) and packages everything in build/a5/ for `adb push`.
# Run on the Linux PC, from anywhere:   scripts/a5_build.sh
#
# Needs on the PC (once):
#   sudo apt install gcc-arm-linux-gnueabihf g++-arm-linux-gnueabihf
#   rustup target add armv7-unknown-linux-musleabihf
#   tests/*/goose/translated.c   (python3 scripts/run.py --translate-goose)
#
# Every binary is static (no libraries needed on the phone) and targets the
# same CPU level: ARMv7-A, VFPv3-D16, Thumb-2, no NEON. That is the default of
# gcc's armhf cross compiler, Rust's armv7 target and Go's GOARM=7; Zig is told
# to match it, since its own default would add NEON.
#
# A5_CC=zig scripts/a5_build.sh   uses zig cc instead of gcc for C, C++ and Goose
# (only if the gcc cross compiler can't be installed; say so in the paper).

set -u
cd "$(dirname "$0")/.." || exit 1
OUT=build/a5
rm -rf "$OUT" && mkdir -p "$OUT/bin"
TESTS="startup nbody sort binary_trees hashmap mandelbrot"
ARM_FLAGS="-march=armv7-a -mfpu=vfpv3-d16 -mfloat-abi=hard -mthumb"
ZIG_CPU="generic+v7a+vfp3d16+thumb2-neon"
RUST_TARGET=armv7-unknown-linux-musleabihf
HYPERFINE_VERSION=1.19.0          # same version as the UNO Q
# Goose reserves 2 GB of address space per data stack by default; the hash map
# uses 7 stacks, far more than a 32-bit process has. 256 MB each fits (< 1.8 GB)
# and is still larger than any array the A5 sizes need. (goose --stack-reserve
# writes this same C macro.)
GOOSE_RESERVE="(256ull<<20)"
fails=()
built=0

say()  { printf '%s\n' "$*"; }
fail() { fails+=("$1"); say "FAIL  $1  (log: $OUT/logs/$2.log)"; }
mkdir -p "$OUT/logs"

# ---- C compiler for C, C++ and Goose
if [ "${A5_CC:-gcc}" = zig ]; then
  CC=(zig cc -target arm-linux-musleabihf -mcpu="$ZIG_CPU")
  CXX=(zig c++ -target arm-linux-musleabihf -mcpu="$ZIG_CPU")
  CC_NAME="zig cc $(zig version) (clang, musl)"
elif command -v arm-linux-gnueabihf-gcc >/dev/null && command -v arm-linux-gnueabihf-g++ >/dev/null; then
  CC=(arm-linux-gnueabihf-gcc -static $ARM_FLAGS)
  CXX=(arm-linux-gnueabihf-g++ -static $ARM_FLAGS)
  CC_NAME="$(arm-linux-gnueabihf-gcc --version | head -1) (static glibc)"
else
  say "arm-linux-gnueabihf-gcc not found. Install it with:"
  say "  sudo apt install gcc-arm-linux-gnueabihf g++-arm-linux-gnueabihf"
  exit 1
fi

check_binary() { # name, path: must be a static 32-bit ARM executable
  local info; info=$(file -b "$2")
  case "$info" in
    *"32-bit"*ARM*static*) built=$((built + 1)); say "ok    $1" ;;
    *) fail "$1" "$1"; say "      not a static 32-bit ARM binary: $info" ;;
  esac
}

for t in $TESTS; do
  d=tests/$t
  # C
  if "${CC[@]}" -O3 "$d/c/main.c" -o "$OUT/bin/${t}_c" -lm -pthread >"$OUT/logs/${t}_c.log" 2>&1
  then check_binary "${t}_c" "$OUT/bin/${t}_c"; else fail "${t}_c" "${t}_c"; fi
  # C++
  if "${CXX[@]}" -O3 "$d/cpp/main.cpp" -o "$OUT/bin/${t}_cpp" -lm -pthread >"$OUT/logs/${t}_cpp.log" 2>&1
  then check_binary "${t}_cpp" "$OUT/bin/${t}_cpp"; else fail "${t}_cpp" "${t}_cpp"; fi
  # Goose: the C that goose -o produced on the PC
  if [ ! -f "$d/goose/translated.c" ]; then
    fails+=("${t}_goose"); say "FAIL  ${t}_goose  (no translated.c: run python3 scripts/run.py --translate-goose)"
  elif "${CC[@]}" -O3 -DGS_STACK_RESERVE="$GOOSE_RESERVE" "$d/goose/translated.c" -o "$OUT/bin/${t}_goose" -lm -pthread >"$OUT/logs/${t}_goose.log" 2>&1
  then check_binary "${t}_goose" "$OUT/bin/${t}_goose"; else fail "${t}_goose" "${t}_goose"; fi
  # Zig
  if zig build-exe "$d/zig/main.zig" -O ReleaseFast -target arm-linux-musleabihf -mcpu="$ZIG_CPU" \
       -femit-bin="$OUT/bin/${t}_zig" --cache-dir "$OUT/.zig-cache" >"$OUT/logs/${t}_zig.log" 2>&1
  then check_binary "${t}_zig" "$OUT/bin/${t}_zig"; else fail "${t}_zig" "${t}_zig"; fi
  rm -f "$OUT/bin/${t}_zig.o"
  # Go
  if (cd "$d/go" && CGO_ENABLED=0 GOOS=linux GOARCH=arm GOARM=7 \
        go build -o "$OLDPWD/$OUT/bin/${t}_go" main.go) >"$OUT/logs/${t}_go.log" 2>&1
  then check_binary "${t}_go" "$OUT/bin/${t}_go"; else fail "${t}_go" "${t}_go"; fi
  # Rust: musl target is self-contained; link with Rust's own lld, else the gcc cross linker
  m=$d/rust/Cargo.toml
  name=$(sed -n 's/^name *= *"\(.*\)"/\1/p' "$m" | head -1)
  rbin=$d/rust/target/$RUST_TARGET/release/$name
  rok=0
  for linker in rust-lld arm-linux-gnueabihf-gcc; do
    if CARGO_TARGET_ARMV7_UNKNOWN_LINUX_MUSLEABIHF_LINKER=$linker \
         cargo build --release --quiet --target $RUST_TARGET --manifest-path "$m" \
         >>"$OUT/logs/${t}_rust.log" 2>&1; then rok=1; echo "linker: $linker" >>"$OUT/logs/${t}_rust.log"; break; fi
  done
  if [ $rok = 1 ]; then cp "$rbin" "$OUT/bin/${t}_rust" && check_binary "${t}_rust" "$OUT/bin/${t}_rust"
  else fail "${t}_rust" "${t}_rust"; fi
done
rm -rf "$OUT/.zig-cache"

# ---- peak-memory helper and hyperfine for the phone
if "${CC[@]}" -O2 scripts/peakmem.c -o "$OUT/peakmem" >"$OUT/logs/peakmem.log" 2>&1
then check_binary peakmem "$OUT/peakmem"; built=$((built - 1)); else fail peakmem peakmem; fi
hf=hyperfine-v$HYPERFINE_VERSION-arm-unknown-linux-musleabihf
if curl -sSfL -o "$OUT/hf.tgz" "https://github.com/sharkdp/hyperfine/releases/download/v$HYPERFINE_VERSION/$hf.tar.gz" \
   && tar -xzf "$OUT/hf.tgz" -C "$OUT" && mv "$OUT/$hf/hyperfine" "$OUT/hyperfine"; then
  say "ok    hyperfine $HYPERFINE_VERSION (ARM)"
else
  fails+=(hyperfine); say "FAIL  hyperfine download"
fi
rm -rf "$OUT/hf.tgz" "$OUT/$hf"

cp config.toml "$OUT/"
cp scripts/a5_run.sh "$OUT/"
# What the phone runs: one line per test and size (sizes from config.toml).
# A5_SIZES=small,medium,large scripts/a5_build.sh   to try large too (1 GB RAM!)
if ! python3 - "${A5_SIZES:-small,medium}" > "$OUT/plan.txt" <<'EOF'
import sys
try:
    import tomllib
except ModuleNotFoundError:
    import tomli as tomllib
cfg = tomllib.load(open("config.toml", "rb"))
print("startup - ")
for t in ["nbody", "sort", "binary_trees", "hashmap", "mandelbrot"]:
    for s in sys.argv[1].split(","):
        n = cfg["sizes"][t][s]
        print(t, s, f"{n} 4" if t == "mandelbrot" else n)   # A5: 4 cores
print(f"WARMUPS={cfg['run']['warmups']}\nMIN_RUNS={cfg['run']['min_runs']}\nCOOLDOWN=30",
      file=open("build/a5/run.conf", "w"))
EOF
then
  fails+=(plan); say "FAIL  plan.txt (python3 with tomllib or python3-tomli needed)"
fi
{
  echo "A5 Ready bundle built $(date '+%Y-%m-%d %H:%M') on $(uname -n)"
  echo "C / C++ / Goose: $CC_NAME, flags: -O3 ${CC[*]:1}"
  echo "Rust: $(rustc --version), target $RUST_TARGET (static musl)"
  echo "Zig: $(zig version), -target arm-linux-musleabihf -mcpu=$ZIG_CPU (static musl)"
  echo "Go: $(go version), GOARCH=arm GOARM=7 CGO_ENABLED=0 (static)"
  echo "hyperfine: $HYPERFINE_VERSION (prebuilt arm-unknown-linux-musleabihf)"
  echo "Goose: tests/*/goose/translated.c, compiled with the C compiler above,"
  echo "       -DGS_STACK_RESERVE=$GOOSE_RESERVE (256 MB per data stack instead of 2 GB: 32-bit address space)"
  echo "Binaries are not stripped (same as every other device)."
  echo "Sizes: ${A5_SIZES:-small,medium}; Mandelbrot 4 threads; 30 s pause."
} > "$OUT/build-info.txt"

say ""
say "$built of 36 programs built."
if [ ${#fails[@]} -gt 0 ]; then
  say "Failed: ${fails[*]}"
  say "Logs are in $OUT/logs/. Fix these before copying to the phone."
  exit 1
fi
say "Bundle ready in $OUT/ ($(du -sh "$OUT" | cut -f1)). Details in $OUT/build-info.txt"
