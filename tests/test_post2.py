"""Run with pytest, or directly: python tests/test_post2.py (needs SYSIDE and the syside Python library)."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
import run_post2

REPO = Path(__file__).resolve().parent.parent
EXPECT = {  # fault: (counting check catches it, judging check catches it); syside check catches none of them
    "M01": (True, True), "M02": (False, True), "M03": (True, True), "M04": (False, True), "M05": (True, True),
}

def test_faults():
    rows = {r[0]: r for r in run_post2.evaluate(REPO)}
    for mid, (counting, judging) in EXPECT.items():
        _, _, code, c, j = rows[mid]
        assert code == 0, f"{mid}: syside check was expected to pass"
        assert bool(c) == counting, f"{mid}: counting {c}"
        assert bool(j) == judging, f"{mid}: judging {j}"

if __name__ == "__main__":
    test_faults(); print("ok")
