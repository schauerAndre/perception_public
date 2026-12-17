# Mutation run: `syside check model` on the example model

Tool: syside 1.1.0 (f9f01450142498b765fa41242056a0c5439445b2). Command: `syside check model`. Caught = non-zero exit (1).

**3 of 15 faults caught; 12 passed.** Real faults caught: 1 of 13. M14 and M15 are controls.

| Id | Fault | Exit | First finding |
|---|---|---|---|
| M01 | use case DetectSound loses its link to a need | 0 |  |
| M02 | two verification cases swap their requirements | 0 |  |
| M03 | requirement DepthStereo loses its verification case | 0 |  |
| M04 | GraspHasDepth is derived from the wrong need | 0 |  |
| M05 | GraspHasDepth loses its derivation from ReachAndGrasp | 0 |  |
| M06 | depth limit multiplied by ten (10 mm to 100 mm) | 0 |  |
| M07 | Human eye distance 65 mm to 6.5 mm | 0 |  |
| M08 | Human eye distance given in seconds | 0 |  |
| M09 | stereo depth needs one sensor instead of two | 0 |  |
| M10 | Human declares three eyes | 0 |  |
| M11 | GraspHasDepth requires stereo AND motion instead of one of them | 0 |  |
| M12 | need ContinueWithOneEyeFailed loses its need mark | 0 |  |
| M13 | need ContinueWithOneEyeFailed deleted, links remain | 1 | model/Requirements.sysml:29:73: error (reference-error): No Element named 'ContinueWithOneEyeFailed' found. |
| M14 | control: reference to a name that does not exist | 1 | model/Verification.sysml:8:50: error (reference-error): No Type named 'DepthStereoX' found. |
| M15 | control: closing brace removed | 1 | model/Verification.sysml:17:1: error (syntax-error): Expected a token. Did you forget '}'? (no source underlining available since segment is out of bounds) |
