# Proof statement

Checks in this proof: `syside check model`.

`syside check` passed with 0 findings on the model. Of 15 recorded faults, 3 are caught and 12 are known to pass.

Known to pass (the blind spots):

- M01: use case DetectSound loses its link to a need
- M02: two verification cases swap their requirements
- M03: requirement DepthStereo loses its verification case
- M04: GraspHasDepth is derived from the wrong need
- M05: GraspHasDepth loses its derivation from ReachAndGrasp
- M06: depth limit multiplied by ten (10 mm to 100 mm)
- M07: Human eye distance 65 mm to 6.5 mm
- M08: Human eye distance given in seconds
- M09: stereo depth needs one sensor instead of two
- M10: Human declares three eyes
- M11: GraspHasDepth requires stereo AND motion instead of one of them
- M12: need ContinueWithOneEyeFailed loses its need mark

Caught: M13, M14, M15 (M14 and M15 are controls).
