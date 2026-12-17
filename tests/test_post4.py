"""Fails when the check list or the outcome of any recorded fault changes. Run with pytest or directly."""
import json, sys
from pathlib import Path
REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO / "tools"))
import run_post4

def test_check_list_is_pinned():
    assert json.loads((REPO / "proof" / "checks.json").read_text(encoding="utf-8")) == ["syside check model"]

def test_known_blind_spots_are_unchanged():
    known = json.loads((REPO / "proof" / "known.json").read_text(encoding="utf-8"))
    assert run_post4.outcome(REPO) == known

if __name__ == "__main__":
    test_check_list_is_pinned(); test_known_blind_spots_are_unchanged(); print("ok")
