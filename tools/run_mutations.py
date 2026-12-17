"""Apply one deliberate fault at a time to a copy of the model and run `syside check model`.
A fault is "caught" when `syside check` exits with 1 (findings). M14 and M15 are controls and must be caught.
The run is aborted if the unchanged model does not exit 0, or if the tool fails in another way (for example a
licence error, exit 2): that is never counted as caught.
Usage: SYSIDE=/path/to/syside python tools/run_mutations.py [repo-dir]   (prints the result table)"""
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

SYSIDE = os.environ.get("SYSIDE", "syside")

def check(work):
    """Return (exit code, output lines) of `syside check model` in work."""
    p = subprocess.run([SYSIDE, "check", "model"], cwd=work, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return p.returncode, (p.stdout + p.stderr).replace("\x00", "").strip().splitlines()

NEED_N3 = """    requirement def <'N-3'> ContinueWithOneEyeFailed {
        doc /* I keep acting when one eye fails. */
        @stakeholderNeed;
    }
"""
DETECT_DEP = "    dependency detectAddressesSound from DetectSound to Needs::OrientToSound;\n"
GRASP_DEP = "    dependency graspRuleDerivedFromReach from GraspHasDepth to Needs::ReachAndGrasp;\n"
STEREO_VER = """    verification def StereoVerification {
        objective { verify requirement checked : DepthStereo; }
    }
"""
# (id, what is broken, [(file, old, new)]); each edit replaces the first match only
MUTATIONS = [
    ("M01", "use case DetectSound loses its link to a need", [("UseCases.sysml", DETECT_DEP, "")]),
    ("M02", "two verification cases swap their requirements",
     [("Verification.sysml", "checked : DepthStereo;", "checked : @@;"),
      ("Verification.sysml", "checked : DepthMotion;", "checked : DepthStereo;"),
      ("Verification.sysml", "checked : @@;", "checked : DepthMotion;")]),
    ("M03", "requirement DepthStereo loses its verification case", [("Verification.sysml", STEREO_VER, "")]),
    ("M04", "GraspHasDepth is derived from the wrong need",
     [("Requirements.sysml", "from GraspHasDepth to Needs::ReachAndGrasp;", "from GraspHasDepth to Needs::OrientToSound;")]),
    ("M05", "GraspHasDepth loses its derivation from ReachAndGrasp", [("Requirements.sysml", GRASP_DEP, "")]),
    ("M06", "depth limit multiplied by ten (10 mm to 100 mm)",
     [("Requirements.sysml", "default 10 [mm]", "default 100 [mm]")]),
    ("M07", "Human eye distance 65 mm to 6.5 mm", [("Human.sysml", ":>> baseline = 65 [mm]", ":>> baseline = 6.5 [mm]")]),
    ("M08", "Human eye distance given in seconds", [("Human.sysml", ":>> baseline = 65 [mm]", ":>> baseline = 65 [SI::s]")]),
    ("M09", "stereo depth needs one sensor instead of two",
     [("Human.sysml", "sensorsNeeded : Integer = 2", "sensorsNeeded : Integer = 1")]),
    ("M10", "Human declares three eyes", [("Human.sysml", ":>> eyeCount = 2", ":>> eyeCount = 3")]),
    ("M11", "GraspHasDepth requires stereo AND motion instead of one of them",
     [("Requirements.sysml", "p.eyeCount == p.sensorsNeeded) or p.depthByMotion", "p.eyeCount == p.sensorsNeeded) and p.depthByMotion")]),
    ("M12", "need ContinueWithOneEyeFailed loses its need mark",
     [("Needs.sysml", "doc /* I keep acting when one eye fails. */\n        @stakeholderNeed;", "doc /* I keep acting when one eye fails. */")]),
    ("M13", "need ContinueWithOneEyeFailed deleted, links remain", [("Needs.sysml", NEED_N3, "")]),
    ("M14", "control: reference to a name that does not exist",
     [("Verification.sysml", "checked : DepthStereo;", "checked : DepthStereoX;")]),
    ("M15", "control: closing brace removed",
     [("Verification.sysml", "objective { verify requirement checked : DepthMotion; }", "objective { verify requirement checked : DepthMotion;")]),
]

def run_all(repo):
    base = Path(tempfile.mkdtemp()).resolve()
    try:
        shutil.copytree(repo / "model", base / "base" / "model")
        code, out = check(base / "base")
        if code != 0:
            sys.exit(f"Aborted: the unchanged model does not pass (exit {code}): {out[:3]}")
        rows = []
        for mid, what, edits in MUTATIONS:
            work = base / mid
            shutil.copytree(repo / "model", work / "model")
            for name, old, new in edits:
                f = work / "model" / name
                text = f.read_text(encoding="utf-8")
                assert old in text, f"{mid}: text not found in {name}: {old!r}"
                f.write_text(text.replace(old, new, 1), encoding="utf-8", newline="\n")
            code, out = check(work)
            if code not in (0, 1):
                sys.exit(f"Aborted at {mid}: syside exited with {code}: {out[:2]}")
            first = out[0].replace(work.as_posix() + "/", "").replace("|", "\\|")[:160] if code else ""
            rows.append((mid, what, code, first))
        return rows
    finally:
        shutil.rmtree(base, ignore_errors=True)

def render(rows):
    ver = subprocess.run([SYSIDE, "--version"], capture_output=True, text=True, errors="replace").stdout.replace("\x00", "").strip()
    caught = sum(1 for r in rows if r[2] == 1)
    controls = sum(1 for r in rows if r[0] in ("M14", "M15") and r[2] == 1)
    real = len(rows) - 2
    out = ["# Mutation run: `syside check model` on the example model\n",
           f"Tool: {ver}. Command: `syside check model`. Caught = non-zero exit (1).\n",
           f"**{caught} of {len(rows)} faults caught; {len(rows) - caught} passed.** Real faults caught: {caught - controls} of {real}. M14 and M15 are controls.\n",
           "| Id | Fault | Exit | First finding |", "|---|---|---|---|"]
    out += [f"| {m} | {w} | {c} | {f} |" for m, w, c, f in rows]
    return "\n".join(out) + "\n"

if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    repo = Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve()
    print(render(run_all(repo)), end="")
