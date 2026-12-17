# Post 2: the same five faults against three checks

Tool: syside 1.1.0 (f9f01450142498b765fa41242056a0c5439445b2); the counting and judging check use the Syside Python library (`checks/model_checks.py`).

- `syside check`: names and syntax only.
- counting: a link exists (use case to need, requirement to need, requirement to a verification case).
- judging: the link also points at the right level (a stakeholder need) and the right target (expected table).

| Id | Fault | syside check | counting | judging |
|---|---|---|---|---|
| M01 | use case DetectSound loses its link to a need | passes | caught | caught |
| M02 | two verification cases swap their requirements | passes | passes | caught |
| M03 | requirement DepthStereo loses its verification case | passes | caught | caught |
| M04 | GraspHasDepth is derived from the wrong need | passes | passes | caught |
| M05 | GraspHasDepth loses its derivation from ReachAndGrasp | passes | caught | caught |

Findings of the judging check:

- M01: use case DetectSound points to no need
- M02: StereoVerification verifies ['DepthMotion'], expected DepthStereo; MotionVerification verifies ['DepthStereo'], expected DepthMotion
- M03: requirement DepthStereo has no verification case
- M04: GraspHasDepth is derived from OrientToSound, expected ReachAndGrasp
- M05: requirement GraspHasDepth is derived from no need
