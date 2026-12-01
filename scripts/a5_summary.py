#!/usr/bin/env python3
"""Turns the A5 Ready results pulled from the phone into the same files as
every other device: results/raw/<device>.csv, -sizes.csv and -summary.md.

On the PC, after the phone run:
    adb pull /data/local/tmp/bench/results build/a5/results
    python3 scripts/a5_summary.py            # device name defaults to a5-ready

Each program's output is checked against C's here (same rule as run.py: n-body
within 1e-8, everything else identical). A mismatch is listed and not counted.
"""

from __future__ import annotations

import argparse
import csv
import importlib.util
import json
import statistics
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("run", ROOT / "scripts" / "run.py")
run = importlib.util.module_from_spec(spec)
spec.loader.exec_module(run)  # reuse its output check, formatting and config reader

LANGS = ["c", "cpp", "rust", "zig", "go", "goose"]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--device", default="a5-ready")
    ap.add_argument("--bundle", default=str(ROOT / "build" / "a5"))
    a = ap.parse_args()

    bundle = Path(a.bundle)
    res = bundle / "results"
    if not (res / "json").is_dir():
        print(f"no results in {res}: adb pull /data/local/tmp/bench/results {res}")
        return 1
    cfg = run.tomllib.loads((ROOT / "config.toml").read_text())
    plan = [line.split(maxsplit=2) for line in (bundle / "plan.txt").read_text().splitlines()
            if line.strip()]
    conf = dict(l.split("=", 1) for l in (bundle / "run.conf").read_text().split() if "=" in l)

    rows, problems, summary, order = [], [], {}, []
    hv = "hyperfine ?"
    shown_args = {}
    for p in plan:
        t, size = p[0], p[1]
        order.append((t, size))
        shown_args[(t, size)] = p[2] if len(p) > 2 else ""
        ref_f = res / "out" / f"c_{t}_{size}.txt"
        ref = ref_f.read_text().strip() if ref_f.exists() else None
        if ref is None:
            problems.append(f"{t} {size}: no C output, nothing checked")
            continue
        for lang in LANGS:
            tag = f"{lang}_{t}_{size}"
            out_f, js = res / "out" / f"{tag}.txt", res / "json" / f"{tag}.json"
            if not out_f.exists():
                problems.append(f"{t}/{lang} {size}: did not run")
                continue
            out = out_f.read_text().strip()
            if not run.same_output(t, out, ref):
                problems.append(f"{t}/{lang} {size}: output {out!r} != C {ref!r}, not counted")
                rows.append([lang, t, size, a.device, "android", "", "", "", "false"])
                continue
            if not js.exists():
                problems.append(f"{t}/{lang} {size}: no timing (hyperfine failed)")
                continue
            r = json.loads(js.read_text())["results"][0]
            times = ([x * 1000 for x in r["times"]] if "times" in r else
                     [m["time_wall_clock"]["value"] * 1000 for m in r["measurements"]])
            mem_f = res / "mem" / f"{tag}.txt"
            mems = [int(x) for x in mem_f.read_text().split() if x.isdigit()] if mem_f.exists() else []
            mem = max(mems) if mems else None
            for i, tm in enumerate(times, 1):
                rows.append([lang, t, size, a.device, "android", i, f"{tm:.4f}",
                             mem if mem is not None else "", "true"])
            sd = statistics.stdev(times) if len(times) > 1 else 0.0
            summary.setdefault((t, size), {})[lang] = (statistics.mean(times), sd, mem)

    raw = ROOT / "results" / "raw"
    raw.mkdir(parents=True, exist_ok=True)
    with open(raw / f"{a.device}.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(cfg["csv"]["columns"].split(","))
        w.writerows(rows)
    size_rows = []
    for t in dict.fromkeys(p[0] for p in plan):
        for lang in LANGS:
            b = bundle / "bin" / f"{t}_{lang}"
            if b.exists():
                size_rows.append([lang, t, a.device, "android", b.stat().st_size])
    with open(raw / f"{a.device}-sizes.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["language", "test", "device", "os", "bytes"])
        w.writerows(size_rows)

    info = (bundle / "build-info.txt").read_text().strip().splitlines()
    md = [f"# Results: {a.device} (android, extra device)", "",
          f"- Summary made: {time.strftime('%Y-%m-%d %H:%M')}",
          "- Mandelbrot threads: 4",
          f"- Pause before each benchmark: {conf.get('COOLDOWN', '?')} s",
          f"- Warm-ups {conf.get('WARMUPS', '?')}, at least {conf.get('MIN_RUNS', '?')} runs",
          "- Ratio = language mean / C mean (below 1.00 is faster than C)", "",
          "Build:", ""] + [f"    {l}" for l in info] + [""]
    for t, size in order:
        resd = summary.get((t, size))
        if not resd:
            continue
        n = "" if t == "startup" else f" ({shown_args[(t, size)]})"   # what the phone ran
        md += [f"## {t} {'' if size == '-' else size}{n}", "",
               "| language | mean | spread | ratio to C | peak mem (KB) |",
               "|---|---|---|---|---|"]
        c_mean = resd.get("c", (None,))[0]
        for lang in LANGS:
            if lang in resd:
                m, sd, mem = resd[lang]
                ratio = f"{m / c_mean:.2f}" if c_mean else "-"
                md.append(f"| {lang} | {run.fmt(m)} | ±{sd / m * 100:.1f}% | {ratio} | "
                          f"{mem if mem is not None else '-'} |")
        md.append("")
    if size_rows:
        tests = list(dict.fromkeys(r[1] for r in size_rows))
        by = {(r[1], r[0]): r[4] for r in size_rows}
        md += ["## Binary size (bytes, not stripped, static)", "",
               "| test | " + " | ".join(LANGS) + " |", "|---" * (len(LANGS) + 1) + "|"]
        md += [f"| {t} | " + " | ".join(str(by.get((t, l), "-")) for l in LANGS) + " |"
               for t in tests]
        md.append("")
    if problems:
        md += ["## Skipped or failed", ""] + [f"- {p}" for p in problems] + [""]
    (raw / f"{a.device}-summary.md").write_text("\n".join(md))
    print(f"{sum(len(v) for v in summary.values())} benchmarks summarised, "
          f"{len(problems)} problems. Paste results/raw/{a.device}-summary.md into chat.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
