# perception_public

Evidence for the LinkedIn series "When the model proof passes on a broken model" (post 1).

A small SysML v2 model of how a human sees and hears was broken on purpose, one fault at a time, and `syside check` was run after each fault. The check caught 3 of 15 faults; two of those 3 are controls (a misspelt name, a missing brace), the third is a deleted need that is still referenced.

- [`mutation-run/results.md`](mutation-run/results.md): the full result table (syside 1.1.0).
- [`model/`](model/): the example model, five small SysML v2 files: three stakeholder needs, two use cases, a human with two eyes and a 65 mm eye distance, four requirements and four verification cases. All numbers are illustrative. Variants and product lines are deliberately left out.
- [`tools/run_mutations.py`](tools/run_mutations.py): applies the 15 faults one at a time to a copy of the model and runs `syside check model`. It stops if the unchanged model does not pass or if syside fails for another reason (for example a licence error), so that a broken run is never counted as "caught".

```
SYSIDE=/path/to/syside python tools/run_mutations.py .   # prints the result table
```

The count depends on which faults one thinks of (15, all by one author). It is not a coverage metric. `syside check` checks syntax and references; the point is what a green result is allowed to mean.

## Post 2 (branch `post-2`): a check that counts is not a check that judges

The same model, the first five faults (M01 to M05), three checks:

| Fault | `syside check` | counting | judging |
|---|---|---|---|
| M01 use case loses its link to a need | passes | caught | caught |
| M02 two verification cases swap their requirements | passes | passes | caught |
| M03 requirement loses its verification case | passes | caught | caught |
| M04 requirement derived from the wrong need | passes | passes | caught |
| M05 requirement loses its derivation from a need | passes | caught | caught |

- `checks/model_checks.py`: both checks, written with the Syside Python library. *Counting* asks whether a link exists. *Judging* also asks whether it points at a stakeholder need and at the expected one.
- `tools/run_post2.py` prints the table, `mutation-run/post2.md` is its output, `tests/test_post2.py` asserts it.
- Limit: the model does not say what "right" means, so the judging check needs the `EXPECTED` table in `checks/model_checks.py`. Without that information no tool can judge it.

```
SYSIDE=/path/to/syside python tools/run_post2.py .
```

## Post 3 (branch `post-3`): the mark nobody wrote

Fault M12: a need loses its `@stakeholderNeed` mark. `syside check` still exits 0, and a check that selects needs by that mark now judges 2 needs instead of 3, with no finding and no warning. The second net (`checks/mark_checks.py`): every element whose ID starts with `N-` must carry the mark. It reports the forgotten mark as a finding.

- `tools/run_post3.py` prints the table, `mutation-run/post3.md` is its output, `tests/test_post3.py` asserts it.
- Limit: an ID convention is itself hand-written; the net only moves the trust to the naming convention.

## Post 4 (branch `post-4`): what a green proof may claim

`proof/PROOF.md` is the proof statement: the list of checks, "0 findings", and the faults that are known to pass (12 of 15). `proof/checks.json` pins the check list and `proof/known.json` the outcome per fault; `tests/test_post4.py` fails when either changes, so a weakened check cannot pass silently and a check that stops catching a fault is noticed.

- `python tools/run_post4.py .` rewrites the statement and the pinned outcomes.
- Limit: this is a regression pin on this catalogue of 15 faults, not a coverage claim. The table of use cases per configuration from the post (24 cells: holds, violated, no verdict) belongs to the variant model and is not part of this repository yet.
