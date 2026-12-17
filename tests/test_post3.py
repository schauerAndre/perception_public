"""Run with pytest or directly (needs SYSIDE and the syside Python library)."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
import run_post3

def test_forgotten_mark():
    r = run_post3.evaluate(Path(__file__).resolve().parent.parent)
    assert r["syside_m12"] == 0                              # syside check cannot see it
    assert len(r["seen_ok"]) == 3 and len(r["seen_m12"]) == 2  # the mark-based check judges one element fewer
    assert r["net_ok"] == [] and len(r["net_m12"]) == 1        # the second net reports it

if __name__ == "__main__":
    test_forgotten_mark(); print("ok")
