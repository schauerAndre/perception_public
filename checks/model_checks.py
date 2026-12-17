"""Two kinds of check over the example model, written with the Syside Python library.

counting_findings(): only asks whether a link exists (every use case points somewhere, every requirement is
derived from something, every requirement has a verification case).
judging_findings():  also asks whether the link is the right one: its target level (a stakeholder need) and
its target (the one the expected table names).

Neither is `syside check`; that one only resolves names and syntax."""
import syside
from pathlib import Path

# What "right" means. The model itself does not say it, so the table has to (see README).
EXPECTED = {
    "derives": {  # source of a dependency -> the need it must point at
        "GraspObject": "ReachAndGrasp", "DetectSound": "OrientToSound",
        "GraspHasDepth": "ReachAndGrasp", "DepthStereo": "ReachAndGrasp", "DepthMotion": "ReachAndGrasp",
        "DepthWithOneEye": "ContinueWithOneEyeFailed",
    },
    "verifies": {  # verification case -> the requirement it must verify
        "GraspVerification": "GraspHasDepth", "StereoVerification": "DepthStereo",
        "MotionVerification": "DepthMotion", "OneEyeVerification": "DepthWithOneEye",
    },
}
# Requirements that are system requirements (R-...) and use cases: what must be linked and verified.
def _all(it):
    return list(it.collect()) if hasattr(it, "collect") else list(it)

def load(model_dir):
    model, diags = syside.try_load_model(sorted(Path(model_dir).rglob("*.sysml")))
    if diags.contains_errors():
        raise ValueError("the model has errors; run `syside check` first")
    return model

def facts(model):
    reqs = {r.name: r for r in model.nodes(syside.RequirementDefinition)}
    needs = {n for n, r in reqs.items() if "stakeholderNeed" in {t.name for m in _all(r.metadata) for t in _all(m.types)}}
    deps = [(c.name, s.name) for d in model.nodes(syside.Dependency) for c in _all(d.clients) for s in _all(d.suppliers)]
    ver = {}
    for v in model.nodes(syside.VerificationCaseDefinition):
        ver[v.name] = [_all(f.types)[0].name for f in _all(v.objective_requirement.owned_features)]
    use_cases = [u.name for u in model.nodes(syside.UseCaseDefinition)]
    return {"reqs": reqs, "needs": needs, "deps": deps, "ver": ver, "use_cases": use_cases}

def counting_findings(model):
    f, out = facts(model), []
    system_reqs = [n for n in f["reqs"] if n not in f["needs"]]
    for u in f["use_cases"]:
        if not any(c == u for c, _ in f["deps"]): out.append(f"use case {u} points to no need")
    for r in system_reqs:
        if not any(c == r for c, _ in f["deps"]): out.append(f"requirement {r} is derived from no need")
    verified = {t for ts in f["ver"].values() for t in ts}
    for r in system_reqs:
        if r not in verified: out.append(f"requirement {r} has no verification case")
    return out

def judging_findings(model):
    f, out = facts(model), counting_findings(model)
    for c, s in f["deps"]:
        if s not in f["needs"]: out.append(f"{c} points at {s}, which is not a stakeholder need")
        elif c in EXPECTED["derives"] and EXPECTED["derives"][c] != s:
            out.append(f"{c} is derived from {s}, expected {EXPECTED['derives'][c]}")
    for case, ts in f["ver"].items():
        want = EXPECTED["verifies"].get(case)
        if want and ts != [want]: out.append(f"{case} verifies {ts}, expected {want}")
    return out
