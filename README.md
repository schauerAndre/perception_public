# perception_public

Evidence for the LinkedIn series "When the model proof passes on a broken model" (post 1).

A small SysML v2 model of how a human sees and hears was broken on purpose, one fault at a time, and `syside check` was run after each fault. The check caught 3 of 15 faults; two of those 3 are controls (a misspelt name, a missing brace).

- [`mutation-run/results.md`](mutation-run/results.md): the full result table (syside 1.1.0, 2026-12-17).
- [`tools/run_mutations.py`](tools/run_mutations.py): applies the faults to a copy of the model and runs `syside check`.

```
python3 tools/run_mutations.py <path-to-model-repo>   # prints the result table
```

The script expects the model repository layout (`model/`, `lib/pleml-1.1.1`) and `syside` on the PATH (or `SYSIDE=/path/to/syside`). The model itself is not part of this repository yet.

The count depends on which faults one thinks of (15, all by one author). It is not a coverage metric. `syside check` checks syntax and references; the point is what a green result is allowed to mean.
