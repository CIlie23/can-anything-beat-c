#!/usr/bin/env python3
"""Builds, checks and times every benchmark on this device, unattended.

Run from anywhere (it moves to the repo root itself):
    python scripts/run.py --device ryzen-win --threads 16

What it does, in order:
  1. builds every test in every language that exists (release flags from config.toml)
  2. checks each program's output against C's; a mismatch is never timed
  3. times each test x size x language with hyperfine -N (warm-ups / runs from config.toml)
  4. peak memory, 3 runs each (Linux and Android only; ru_maxrss, same as /usr/bin/time -v)
  5. binary sizes (not stripped)
  6. compile time with a clean build before each run (laptops only; skip with --no-compile-time)

Missing languages, toolchains or programs are skipped and listed at the end;
one failure never stops the whole run.

Output, all in results/raw/:
  <device>.csv               every timed run (the plan's CSV columns)
  <device>-compile.csv       compile times
  <device>-sizes.csv         binary sizes
  <device>-summary.md        means, spread and ratio to C: paste this one into chat
  <device>/json/*.json       raw hyperfine exports
"""

from __future__ import annotations

import argparse
import csv
import json
import os
import platform
import shutil
import statistics
import subprocess
import sys
import time
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TESTS = ["startup", "nbody", "sort", "binary_trees", "hashmap", "mandelbrot"]
LANGS = ["c", "cpp", "rust", "zig", "go", "goose"]
SOURCES = {"c": "main.c", "cpp": "main.cpp", "rust": "Cargo.toml",
           "zig": "main.zig", "go": "main.go", "goose": "main.goose"}

SYSTEM = platform.system()
WINDOWS = SYSTEM.startswith(("MSYS", "MINGW", "CYGWIN", "Windows"))
ANDROID = "ANDROID_ROOT" in os.environ or "TERMUX_VERSION" in os.environ
OS_NAME = "windows" if WINDOWS else "android" if ANDROID else "linux"
EXE = ".exe" if WINDOWS else ""

problems: list[str] = []


def log(msg: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {msg}", flush=True)


def problem(msg: str) -> None:
    problems.append(msg)
    log("SKIP  " + msg)


def native(path) -> str:
    """Path as the native hyperfine.exe on Windows understands it (D:/x/y)."""
    p = str(path)
    if WINDOWS and p.startswith("/") and shutil.which("cygpath"):
        return subprocess.run(["cygpath", "-m", p], capture_output=True,
                              text=True).stdout.strip()
    return p


def quote(s: str) -> str:
    return f'"{s}"' if " " in s else s


def cmdline(parts) -> str:
    return " ".join(quote(native(p)) for p in parts)


# ---------------------------------------------------------------- languages

def goose_bin() -> Path | None:
    if os.environ.get("GOOSE_BIN"):
        return Path(os.environ["GOOSE_BIN"])
    base = Path(os.environ.get("GOOSE_DIR", Path.home() / "goose"))
    b = base / "build" / ("goose" + EXE)
    return b if b.exists() else None


def toolchain_ok(lang: str) -> bool:
    need = {"c": ["gcc"], "cpp": ["g++"], "rust": ["cargo"], "zig": ["zig"],
            "go": ["go"], "goose": ["gcc"]}[lang]
    if lang == "goose" and goose_bin() is None:
        return False
    return all(shutil.which(t) for t in need)


class Build:
    """How to build one test in one language."""

    def __init__(self, lang: str, test: str):
        self.lang, self.test = lang, test
        self.dir = ROOT / "tests" / test / lang
        self.bindir = self.dir / "bin"
        self.env = dict(os.environ)
        if lang == "go":
            self.env["GOCACHE"] = str(self.dir / ".gocache")

    def exists(self) -> bool:
        return (self.dir / SOURCES[self.lang]).exists()

    @property
    def binary(self) -> Path:
        if self.lang == "rust":
            with open(self.dir / "Cargo.toml", "rb") as f:
                name = tomllib.load(f)["package"]["name"]
            return self.dir / "target" / "release" / (name + EXE)
        return self.bindir / (self.test + EXE)

    def steps(self) -> list[tuple[str, list[str], list[str] | None]]:
        """(step name, build command, clean command or None)."""
        d, out = self.dir, self.bindir / (self.test + EXE)
        py = [sys.executable, str(ROOT / "scripts" / "run.py"), "--clean"]
        L = self.lang
        if L == "c":
            return [("build", ["gcc", "-O3", str(d / "main.c"), "-o", str(out),
                               "-lm", "-pthread"], None)]
        if L == "cpp":
            return [("build", ["g++", "-O3", str(d / "main.cpp"), "-o", str(out),
                               "-lm", "-pthread"], None)]
        if L == "rust":
            m = str(d / "Cargo.toml")
            return [("build", ["cargo", "build", "--release", "--quiet",
                               "--manifest-path", m],
                     ["cargo", "clean", "--quiet", "--manifest-path", m])]
        if L == "zig":
            cache = d / ".zig-cache"
            return [("build", ["zig", "build-exe", str(d / "main.zig"), "-O",
                               "ReleaseFast", f"-femit-bin={out}",
                               "--cache-dir", str(cache)],
                     py + [str(cache)])]
        if L == "go":
            return [("build", ["go", "build", "-o", str(out), str(d / "main.go")],
                     py + [str(d / ".gocache")])]
        if L == "goose":
            c_file = self.bindir / (self.test + ".c")
            return [("translate", [str(goose_bin()), "-o", str(c_file),
                                   "--standalone", str(d / "main.goose")], None),
                    ("cc", ["gcc", "-O3", str(c_file), "-o", str(out),
                            "-lm", "-pthread"], None)]
        raise ValueError(L)

    def build(self) -> bool:
        self.bindir.mkdir(parents=True, exist_ok=True)
        for name, cmd, _ in self.steps():
            r = subprocess.run(cmd, capture_output=True, text=True, env=self.env)
            if r.returncode != 0:
                logf = ROOT / "results" / "raw" / f"build_{self.test}_{self.lang}.log"
                logf.write_text(r.stdout + r.stderr)
                problem(f"{self.test}/{self.lang}: build failed ({name}), see {logf.name}")
                return False
        return True


# ---------------------------------------------------------------- measuring

def args_for(test: str, size: int | None, threads: int) -> list[str]:
    if test == "startup":
        return []
    if test == "mandelbrot":
        return [str(size), str(threads)]
    return [str(size)]


def output_of(cmd: list[str]) -> str | None:
    r = subprocess.run(cmd, capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else None


def same_output(test: str, a: str, ref: str) -> bool:
    if test == "nbody":  # fixed number of digits (plan); same device should match exactly
        try:
            return abs(float(a) - float(ref)) < 1e-8
        except ValueError:
            return False
    return a == ref


PEAKMEM = ROOT / "scripts" / "bin" / "peakmem"


def build_peakmem() -> bool:
    """Tiny C helper, like /usr/bin/time -v; Python itself would inflate ru_maxrss."""
    if WINDOWS:
        return False
    PEAKMEM.parent.mkdir(exist_ok=True)
    cc = shutil.which("gcc") or shutil.which("cc") or shutil.which("clang")
    r = subprocess.run([cc, "-O2", str(ROOT / "scripts" / "peakmem.c"), "-o", str(PEAKMEM)],
                       capture_output=True, text=True) if cc else None
    if not r or r.returncode != 0:
        problem("peak memory: could not build scripts/peakmem.c, memory not measured")
        return False
    return True


def peak_mem_kb(cmd: list[str], runs: int = 3) -> int | None:
    if WINDOWS or not PEAKMEM.exists():
        return None
    peaks = []
    for _ in range(runs):
        r = subprocess.run([str(PEAKMEM)] + cmd, capture_output=True, text=True)
        if r.returncode != 0:
            return None
        peaks.append(int(r.stdout.strip().splitlines()[-1]))  # KB on Linux and Android
    return max(peaks)


def hyperfine(command: str, json_path: Path, cfg: dict, prepare: str | None = None,
              env: dict | None = None, compile_time: bool = False) -> list[float] | None:
    run = cfg["run"]
    if compile_time:
        counts = ["--warmup", str(run.get("compile_warmups", 1)),
                  "--runs", str(run.get("compile_runs", 5))]
    else:
        counts = ["--warmup", str(run["warmups"]), "--min-runs", str(run["min_runs"])]
    cmd = ["hyperfine", "-N", "--style", "basic", *counts,
           "--export-json", native(json_path)]
    if prepare:
        cmd += ["--prepare", prepare]
    cmd.append(command)
    r = subprocess.run(cmd, env=env)
    if r.returncode != 0 or not json_path.exists():
        return None
    res = json.loads(json_path.read_text())["results"][0]
    if "times" in res:  # hyperfine 1.x
        return [t * 1000.0 for t in res["times"]]
    return [m["time_wall_clock"]["value"] * 1000.0  # hyperfine 2.x
            for m in res["measurements"]]


def fmt(ms: float) -> str:
    return f"{ms / 1000:.3f} s" if ms >= 1000 else f"{ms:.1f} ms"


# ---------------------------------------------------------------- main

def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--device", help="device name, e.g. ryzen-win, ryzen-ubuntu, nord4")
    ap.add_argument("--threads", type=int, default=os.cpu_count(),
                    help="mandelbrot threads (fixed per device; default: all logical cores)")
    ap.add_argument("--sizes", default="small,medium,large")
    ap.add_argument("--tests", default=",".join(TESTS))
    ap.add_argument("--langs", default=",".join(LANGS))
    ap.add_argument("--pin", help="Linux/Android: taskset CPU list, e.g. 0-5")
    ap.add_argument("--cooldown", type=float, default=None,
                    help="seconds to pause before each benchmark (default 5; 30 on Android)")
    ap.add_argument("--no-compile-time", action="store_true")
    ap.add_argument("--clean", nargs="+", help=argparse.SUPPRESS)
    a = ap.parse_args()

    if a.clean:  # used by hyperfine --prepare
        for p in a.clean:
            shutil.rmtree(p, ignore_errors=True)
        return 0
    if not a.device:
        ap.error("--device is required")

    os.chdir(ROOT)
    cfg = tomllib.loads((ROOT / "config.toml").read_text())
    sizes = [s for s in a.sizes.split(",") if s]
    tests = [t for t in a.tests.split(",") if t]
    langs = [l for l in a.langs.split(",") if l]
    if "c" not in langs:
        langs.insert(0, "c")  # C is the reference for every check
    compile_time = not a.no_compile_time and not ANDROID
    if a.cooldown is None:
        a.cooldown = 30.0 if ANDROID else 5.0
    pin = ["taskset", "-c", a.pin] if a.pin and not WINDOWS else []

    if not shutil.which("hyperfine"):
        print("hyperfine not found on PATH")
        return 1
    hv = subprocess.run(["hyperfine", "--version"], capture_output=True, text=True).stdout
    log(f"device={a.device} os={OS_NAME} threads={a.threads} sizes={sizes} {hv.strip()}")

    raw = ROOT / "results" / "raw"
    jdir = raw / a.device / "json"
    jdir.mkdir(parents=True, exist_ok=True)
    main_csv = raw / f"{a.device}.csv"
    rows, comp_rows, size_rows = [], [], []
    summary: dict = {}  # (test, size) -> {lang: (mean, sd, mem)}
    comp_summary: dict = {}

    if not WINDOWS:
        build_peakmem()
    ready = {l: toolchain_ok(l) for l in langs}
    for l, ok in ready.items():
        if not ok:
            problem(f"{l}: toolchain not found, skipping the language")

    # ---- 1-2. build and check
    built: dict[tuple[str, str], Build] = {}
    for test in tests:
        for lang in langs:
            if not ready[lang]:
                continue
            b = Build(lang, test)
            if not b.exists():
                problem(f"{test}/{lang}: no implementation yet")
                continue
            log(f"build {test}/{lang}")
            if b.build():
                built[(test, lang)] = b

    checked: dict[tuple[str, str, str], bool] = {}
    for test in tests:
        c = built.get((test, "c"))
        for size in (["-"] if test == "startup" else sizes):
            n = None if test == "startup" else cfg["sizes"][test][size]
            args = args_for(test, n, a.threads)
            ref = output_of([str(c.binary)] + args) if c else None
            if ref is None:
                problem(f"{test} {size}: no C reference output, nothing checked")
                continue
            for lang in langs:
                b = built.get((test, lang))
                if not b:
                    continue
                out = output_of([str(b.binary)] + args)
                ok = out is not None and same_output(test, out, ref)
                checked[(test, size, lang)] = ok
                if not ok:
                    problem(f"{test}/{lang} {size}: output {out!r} != C {ref!r}, not timed")
                    rows.append([lang, test, size, a.device, OS_NAME, "", "", "", "false"])
    log("checks done: {} ok, {} mismatched".format(
        sum(checked.values()), sum(not v for v in checked.values())))

    # ---- 3-4. timing and memory
    todo = sum(1 for v in checked.values() if v)
    done = 0
    log(f"timing {todo} benchmarks, {a.cooldown:g} s pause before each")
    for test in tests:
        for size in (["-"] if test == "startup" else sizes):
            n = None if test == "startup" else cfg["sizes"][test][size]
            args = args_for(test, n, a.threads)
            for lang in langs:
                if not checked.get((test, size, lang)):
                    continue
                b = built[(test, lang)]
                run_cmd = pin + [str(b.binary)] + args
                done += 1
                if a.cooldown:
                    time.sleep(a.cooldown)
                log(f"[{done}/{todo}] time {test}/{lang} {size} {' '.join(args)}")
                times = hyperfine(cmdline(run_cmd),
                                  jdir / f"{lang}_{test}_{size}.json", cfg)
                if times is None:
                    problem(f"{test}/{lang} {size}: hyperfine failed")
                    continue
                mem = peak_mem_kb(run_cmd)
                for i, t in enumerate(times, 1):
                    rows.append([lang, test, size, a.device, OS_NAME, i,
                                 f"{t:.4f}", mem if mem is not None else "", "true"])
                sd = statistics.stdev(times) if len(times) > 1 else 0.0
                summary.setdefault((test, size), {})[lang] = (
                    statistics.mean(times), sd, mem)
                with open(main_csv, "w", newline="") as f:  # save as we go
                    w = csv.writer(f)
                    w.writerow(cfg["csv"]["columns"].split(","))
                    w.writerows(rows)

    # ---- 5. binary sizes
    for (test, lang), b in built.items():
        size_rows.append([lang, test, a.device, OS_NAME, b.binary.stat().st_size])

    # ---- 6. compile time
    if compile_time:
        py_ok = True
        for (test, lang), b in built.items():
            for step, cmd, clean in b.steps():
                log(f"compile time {test}/{lang} ({step})")
                times = hyperfine(cmdline(cmd), jdir / f"compile_{lang}_{test}_{step}.json",
                                  cfg, prepare=cmdline(clean) if clean else None, env=b.env,
                                  compile_time=True)
                if times is None:
                    problem(f"{test}/{lang}: compile-time run failed ({step})")
                    continue
                for i, t in enumerate(times, 1):
                    comp_rows.append([lang, test, step, a.device, OS_NAME, i, f"{t:.4f}"])
                m = statistics.mean(times)
                comp_summary[(test, lang)] = comp_summary.get((test, lang), 0.0) + m
            b.build()  # leave a normal build behind

    # ---- write everything
    with open(main_csv, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(cfg["csv"]["columns"].split(","))
        w.writerows(rows)
    with open(raw / f"{a.device}-sizes.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["language", "test", "device", "os", "bytes"])
        w.writerows(size_rows)
    if comp_rows:
        with open(raw / f"{a.device}-compile.csv", "w", newline="") as f:
            w = csv.writer(f)
            w.writerow(["language", "test", "step", "device", "os", "run", "time_ms"])
            w.writerows(comp_rows)

    md = [f"# Results: {a.device} ({OS_NAME})", "",
          f"- Date: {time.strftime('%Y-%m-%d %H:%M')}",
          f"- Mandelbrot threads: {a.threads}" + (f", pinned to CPUs {a.pin}" if pin else ""),
          f"- Pause before each benchmark: {a.cooldown:g} s",
          f"- {hv.strip()}, warm-ups {cfg['run']['warmups']}, "
          f"at least {cfg['run']['min_runs']} runs",
          "- Ratio = language mean / C mean (below 1.00 is faster than C)", ""]
    for test in tests:
        for size in (["-"] if test == "startup" else sizes):
            res = summary.get((test, size))
            if not res:
                continue
            n = "" if test == "startup" else f" ({cfg['sizes'][test][size]})"
            md += [f"## {test} {'' if size == '-' else size}{n}", "",
                   "| language | mean | spread | ratio to C | peak mem (KB) |",
                   "|---|---|---|---|---|"]
            c_mean = res.get("c", (None,))[0]
            for lang in langs:
                if lang not in res:
                    continue
                m, sd, mem = res[lang]
                ratio = f"{m / c_mean:.2f}" if c_mean else "-"
                md.append(f"| {lang} | {fmt(m)} | ±{sd / m * 100:.1f}% | {ratio} | "
                          f"{mem if mem is not None else '-'} |")
            md.append("")
    if size_rows:
        md += ["## Binary size (bytes, not stripped)", "",
               "| test | " + " | ".join(langs) + " |", "|---" * (len(langs) + 1) + "|"]
        by = {(r[1], r[0]): r[4] for r in size_rows}
        for test in tests:
            md.append(f"| {test} | " + " | ".join(str(by.get((test, l), "-")) for l in langs) + " |")
        md.append("")
    if comp_summary:
        md += ["## Compile time (clean build, mean)", "",
               "Clean = the program's own build output and caches deleted first. Zig and Go",
               "then also recompile the parts of their standard library the program uses;",
               "C, C++ and Rust link a precompiled one. Goose = translate + gcc.", "",
               "| test | " + " | ".join(langs) + " |", "|---" * (len(langs) + 1) + "|"]
        for test in tests:
            md.append(f"| {test} | " + " | ".join(
                fmt(comp_summary[(test, l)]) if (test, l) in comp_summary else "-"
                for l in langs) + " |")
        md.append("")
    if problems:
        md += ["## Skipped or failed", ""] + [f"- {p}" for p in problems] + [""]
    (raw / f"{a.device}-summary.md").write_text("\n".join(md))

    log(f"done. Paste results/raw/{a.device}-summary.md into chat.")
    if problems:
        log(f"{len(problems)} things were skipped or failed, listed in the summary.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
