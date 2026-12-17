"""Apply one deliberate fault at a time to a copy of perception_trial and run `syside check`.

A mutation is "caught" when `syside check` exits non-zero. Controls (M14, M15) are expected to be caught.
Used by build_facts.py; `python3 run_mutations.py [repo]` prints the result table.
"""
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

CONTROLS = {"M14", "M15"}
SYSIDE = os.environ.get("SYSIDE", "syside")
CHECK = [SYSIDE, "check", "model", "lib/pleml-1.1.1"]

NEED_N_V3 = """    requirement def <'N-V3'> ContinueWithOneEyeFailed {
        doc /* I keep acting when one eye fails. */
        @Profile::stakeholderNeed;
    }
"""
DETECT_DEP = """    dependency detectionAddressesSound
        from DetectSound to StakeholderNeeds::OrientToSound;
"""
GRASP_DEP = "    dependency graspRuleDerivedFromReach from GraspHasDepth to StakeholderNeeds::ReachAndGrasp;\n"
SIZE_VER = """    verification def DepthSizeVerification {
        doc /* Planned coarse-depth analysis; no execution or evidence. */
        objective { verify requirement checked : DepthSize; }
    }
"""

# (id, what is broken, [(file, old, new)]); each edit replaces the first match only
MUTATIONS = [
    ("M01", "use case DetectSound loses its link to a need",
     [("L3-UseCases.sysml", DETECT_DEP, "")]),
    ("M02", "two verification cases swap their requirements",
     [("Verification.sysml", "checked : DepthStereo;", "checked : @@;"),
      ("Verification.sysml", "checked : DepthMotion;", "checked : DepthStereo;"),
      ("Verification.sysml", "checked : @@;", "checked : DepthMotion;")]),
    ("M03", "requirement DepthSize loses its verification case",
     [("Verification.sysml", SIZE_VER, "")]),
    ("M04", "GraspHasDepth is derived from the wrong need",
     [("L-Requirements.sysml", "from GraspHasDepth to StakeholderNeeds::ReachAndGrasp;",
       "from GraspHasDepth to StakeholderNeeds::OrientToSound;")]),
    ("M05", "GraspHasDepth loses its derivation from ReachAndGrasp",
     [("L-Requirements.sysml", GRASP_DEP, "")]),
    ("M06", "depth limit multiplied by ten (10 mm to 100 mm)",
     [("L-Requirements.sysml", "depthLimit : ISQ::LengthValue default 10 [SI::mm]",
       "depthLimit : ISQ::LengthValue default 100 [SI::mm]")]),
    ("M07", "Human eye distance 65 mm to 6.5 mm",
     [("P-Products.sysml", ":>> baseline = 65 [SI::mm]", ":>> baseline = 6.5 [SI::mm]")]),
    ("M08", "Human eye distance given in seconds",
     [("P-Products.sysml", ":>> baseline = 65 [SI::mm]", ":>> baseline = 65 [SI::s]")]),
    ("M09", "stereo depth needs one sensor instead of two",
     [("L7-Concept.sysml", "sensorsNeeded : Integer = 2", "sensorsNeeded : Integer = 1")]),
    ("M10", "Human declares three eyes",
     [("P-Products.sysml", ":>> eyeCount = 2", ":>> eyeCount = 3")]),
    ("M11", "GraspHasDepth requires stereo AND motion instead of one of them",
     [("L-Requirements.sysml", "(p.depthByStereo and p.stereoAcceptable) or",
       "(p.depthByStereo and p.stereoAcceptable) and")]),
    ("M12", "need ContinueWithOneEyeFailed loses its need mark",
     [("L1-Stakeholder.sysml",
       "doc /* I keep acting when one eye fails. */\n        @Profile::stakeholderNeed;",
       "doc /* I keep acting when one eye fails. */")]),
    ("M13", "need ContinueWithOneEyeFailed deleted, links remain",
     [("L1-Stakeholder.sysml", NEED_N_V3, "")]),
    ("M14", "control: reference to a name that does not exist",
     [("Verification.sysml", "checked : DepthSize;", "checked : DepthSizeX;")]),
    ("M15", "control: closing brace removed",
     [("Verification.sysml", "objective { verify requirement checked : DepthMotion; }",
       "objective { verify requirement checked : DepthMotion;")]),
]


def run(workdir):
    p = subprocess.run(CHECK, cwd=workdir, capture_output=True, text=True)
    return p.returncode, (p.stdout + p.stderr).strip().splitlines()


def run_all(repo):
    """Return [(id, fault, exit code, first finding)] for every mutation."""
    base = Path(tempfile.mkdtemp()).resolve()
    rows = []
    for mid, what, edits in MUTATIONS:
        work = base / mid
        shutil.copytree(repo, work, ignore=shutil.ignore_patterns(".git", "mock"))
        for name, old, new in edits:
            f = work / "model" / name
            text = f.read_text(encoding="utf-8")
            assert old in text, f"{mid}: text not found in {name}: {old!r}"
            f.write_text(text.replace(old, new, 1), encoding="utf-8")
        code, out = run(work)
        first = out[0].replace(str(work) + "/", "").replace("|", "\\|")[:160] if code else ""
        rows.append((mid, what, code, first))
    shutil.rmtree(base)
    return rows


def render(rows, repo):
    ver = subprocess.run([SYSIDE, "--version"], capture_output=True, text=True).stdout.strip()
    rev = subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=repo, capture_output=True,
                         text=True).stdout.strip()
    caught = sum(1 for r in rows if r[2])
    out = [f"# Mutation run: `syside check` on perception_trial @ {rev}\n",
           f"Tool: {ver}. Command: `syside {' '.join(CHECK[1:])}`. Caught = non-zero exit.\n",
           f"**{caught} of {len(rows)} faults caught; {len(rows) - caught} passed.**\n",
           "Generated by `tools/build_facts.py`; do not edit.\n",
           "| Id | Fault | Exit | First finding |\n|---|---|---|---|"]
    out += [f"| {m} | {w} | {c} | {f} |" for m, w, c, f in rows]
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    repo = Path(sys.argv[1] if len(sys.argv) > 1 else "../perception_trial").resolve()
    print(render(run_all(repo), repo), end="")
