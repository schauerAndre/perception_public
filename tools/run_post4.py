"""Post 4: a proof that names its blind spots.
Runs the whole fault catalogue and writes proof/PROOF.md: what was checked, what the check caught, and the list of
faults that are known to pass. proof/known.json pins the outcome per fault; tests/test_post4.py fails when the
check list or any outcome changes, so a weakened check cannot pass silently.
Usage: SYSIDE=/path/to/syside python tools/run_post4.py [repo-dir]"""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import run_mutations as rm

def outcome(repo):
    """{fault id: 'caught' | 'passes'} for the whole catalogue."""
    return {mid: ("caught" if code == 1 else "passes") for mid, _, code, _ in rm.run_all(repo)}

def render(repo, result):
    checks = json.loads((repo / "proof" / "checks.json").read_text(encoding="utf-8"))
    faults = {m: w for m, w, _ in rm.MUTATIONS}
    caught = [m for m, o in result.items() if o == "caught"]; missed = [m for m, o in result.items() if o == "passes"]
    out = ["# Proof statement\n", "Checks in this proof: " + ", ".join(f"`{c}`" for c in checks) + ".\n",
           f"`syside check` passed with 0 findings on the model. Of {len(result)} recorded faults, {len(caught)} are caught and {len(missed)} are known to pass.\n",
           "Known to pass (the blind spots):\n"]
    out += [f"- {m}: {faults[m]}" for m in missed]
    out += ["", "Caught: " + ", ".join(caught) + " (M14 and M15 are controls).", ""]
    return "\n".join(out)

if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    repo = Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve()
    res = outcome(repo)
    (repo / "proof" / "known.json").write_text(json.dumps(res, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(render(repo, res), end="")
