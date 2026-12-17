package SystemRequirements {
    private import ISQ::LengthValue;
    private import SI::mm;
    private import Human::Perception;
    private import Needs::*;
    doc /* System requirements, each derived from a need. */
    requirement def <'R-1'> GraspHasDepth {
        doc /* A grasp needs a depth estimate, by stereo or by motion. */
        subject p : Perception;
        require constraint { (p.depthByStereo and p.eyeCount == p.sensorsNeeded) or p.depthByMotion }
    }
    requirement def <'R-2'> DepthStereo {
        doc /* Stereo depth error stays below the depth limit. */
        subject p : Perception;
        attribute depthLimit : LengthValue default 10 [mm];
        require constraint { p.depthError <= depthLimit }
    }
    requirement def <'R-3'> DepthMotion {
        doc /* Depth from motion is available. */
        subject p : Perception;
        require constraint { p.depthByMotion }
    }
    requirement def <'R-4'> DepthWithOneEye {
        doc /* With one eye failed, depth from motion remains available. */
        subject p : Perception;
        require constraint { p.depthByMotion }
    }
    dependency stereoRuleDerivedFromReach from DepthStereo to Needs::ReachAndGrasp;
    dependency motionRuleDerivedFromReach from DepthMotion to Needs::ReachAndGrasp;
    dependency graspRuleDerivedFromReach from GraspHasDepth to Needs::ReachAndGrasp;
    dependency oneEyeRuleDerivedFromNeed from DepthWithOneEye to Needs::ContinueWithOneEyeFailed;
}
