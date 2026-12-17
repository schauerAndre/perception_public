package Verification {
    private import SystemRequirements::*;
    doc /* One verification case per requirement. Planned, no execution. */
    verification def GraspVerification {
        objective { verify requirement checked : GraspHasDepth; }
    }
    verification def StereoVerification {
        objective { verify requirement checked : DepthStereo; }
    }
    verification def MotionVerification {
        objective { verify requirement checked : DepthMotion; }
    }
    verification def OneEyeVerification {
        objective { verify requirement checked : DepthWithOneEye; }
    }
}
