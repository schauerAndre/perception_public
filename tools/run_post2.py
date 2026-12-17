"""Post 2: faults M01 to M05 against three checks: `syside check` (names and syntax), a counting check and a judging check.
Needs the syside CLI (SYSIDE=...) and the syside Python library in the interpreter that runs this script.
Usage: SYSIDE=/path/to/syside python tools/run_post2.py [repo-dir]   (prints the table)"""
import os
import shutil
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parent / "checks"))
import model_checks as mc
import run_mutations as rm

FAULTS = ["M01", "M02", "M03", "M04", "M05"]

def apply(repo, mid, work):
    shutil.copytree(repo / "model", work / "model")
    for m, _, edits in rm.MUTATIONS:
        if m == mid:
            for name, old, new in edits:
                f = work / "model" / name
                text = f.read_text(encoding="utf-8")
                assert old in text, f"{mid}: text not found in {name}"
                f.write_text(text.replace(old, new, 1), encoding="utf-8", newline="\n")

def evaluate(repo, mids=FAULTS):
    """Return [(id, fault, syside check exit, counting findings, judging findings)]."""
    base = Path(tempfile.mkdtemp()).resolve()
    try:
        apply_base = base / "base"; shutil.copytree(repo / "model", apply_base / "model")
        code, out = rm.check(apply_base)
        if code != 0:
            sys.exit(f"Aborted: the unchanged model does not pass `syside check`: {out[:3]}")
        model = mc.load(apply_base / "model")
        if mc.counting_findings(model) or mc.judging_findings(model):
            sys.exit("Aborted: the unchanged model has findings from the counting or judging check")
        rows = []
        for mid in mids:
            work = base / mid; apply(repo, mid, work)
            code, _ = rm.check(work)
            if code not in (0, 1):
                sys.exit(f"Aborted at {mid}: syside exited with {code}")
            model = mc.load(work / "model") if code == 0 else None
            rows.append((mid, next(w for m, w, _ in rm.MUTATIONS if m == mid), code,
                         mc.counting_findings(model) if model else None, mc.judging_findings(model) if model else None))
        return rows
    finally:
        shutil.rmtree(base, ignore_errors=True)

def render(rows):
    import subprocess
    ver = subprocess.run([rm.SYSIDE, "--version"], capture_output=True, text=True, errors="replace").stdout.replace("\x00", "").strip()
    mark = lambda f: "-" if f is None else ("caught" if f else "passes")
    out = ["# Post 2: the same five faults against three checks\n",
           f"Tool: {ver}; the counting and judging check use the Syside Python library (`checks/model_checks.py`).\n",
           "- `syside check`: names and syntax only.",
           "- counting: a link exists (use case to need, requirement to need, requirement to a verification case).",
           "- judging: the link also points at the right level (a stakeholder need) and the right target (expected table).\n",
           "| Id | Fault | syside check | counting | judging |", "|---|---|---|---|---|"]
    for mid, what, code, c, j in rows:
        out.append(f"| {mid} | {what} | {'caught' if code == 1 else 'passes'} | {mark(c)} | {mark(j)} |")
    out.append("\nFindings of the judging check:\n")
    for mid, _, _, _, j in rows:
        out.append(f"- {mid}: " + ("; ".join(j) if j else "none"))
    return "\n".join(out) + "\n"

if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(render(evaluate(Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve())), end="")
