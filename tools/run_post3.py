"""Post 3: fault M12 (a need loses its mark) against `syside check`, the mark-based selection and the ID-pattern net.
Usage: SYSIDE=/path/to/syside python tools/run_post3.py [repo-dir]"""
import shutil, sys, tempfile
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parent / "checks"))
import model_checks as mc, mark_checks as mk, run_mutations as rm, run_post2 as p2

def evaluate(repo):
    base = Path(tempfile.mkdtemp()).resolve()
    try:
        p2.apply(repo, "M12", base / "M12"); shutil.copytree(repo / "model", base / "ok" / "model")
        ok, bad = mc.load(base / "ok" / "model"), None
        code_ok, _ = rm.check(base / "ok"); code_bad, _ = rm.check(base / "M12")
        if code_ok != 0: sys.exit("Aborted: the unchanged model does not pass `syside check`")
        if code_bad not in (0, 1): sys.exit(f"Aborted: syside exited with {code_bad}")
        bad = mc.load(base / "M12" / "model")
        return {"syside_ok": code_ok, "syside_m12": code_bad,
                "seen_ok": mk.needs_seen_by_mark(ok), "seen_m12": mk.needs_seen_by_mark(bad),
                "net_ok": mk.unmarked_needs(ok), "net_m12": mk.unmarked_needs(bad)}
    finally:
        shutil.rmtree(base, ignore_errors=True)

def render(r):
    return "\n".join(["# Post 3: the mark nobody wrote (fault M12)\n",
        "| | unchanged model | M12: need loses its mark |", "|---|---|---|",
        f"| `syside check` | exit {r['syside_ok']} | exit {r['syside_m12']} |",
        f"| needs a mark-based check judges | {len(r['seen_ok'])} | {len(r['seen_m12'])} (no finding, no warning) |",
        f"| ID-pattern net (`N-` must carry the mark) | {len(r['net_ok'])} findings | {len(r['net_m12'])} finding |", "",
        "Finding of the net: " + ("; ".join(r["net_m12"]) or "none"), ""])

if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(render(evaluate(Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve())), end="")
