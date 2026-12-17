package SystemRequirements {
    private import ScalarValues::*;
    doc /* SYS.2 black-box quantities and requirements. All numbers are
         * illustrative. No product configuration or satisfaction is declared.
         * Boolean attributes mirror future feature selections; they do not
         * import or claim consistency with a feature library.
         */

    enum def OriginKind { assumed; }
    metadata def Origin {
        doc /* Provenance of an illustrative engineering input or limit. */
        attribute kind : OriginKind;
    }

    calc def DepthErrorFromParallax {
        doc /* First-order depth error; distance, sensor disparity error,
             * focal length and the effective baseline are all lengths.
             */
        in workDistance : ISQ::LengthValue;
        in dispErr : ISQ::LengthValue;
        in focal : ISQ::LengthValue;
        in baseline : ISQ::LengthValue;
        return depthError : ISQ::LengthValue =
            workDistance * workDistance * dispErr / (focal * baseline);
    }

    calc def DepthErrorFromSize {
        doc /* Relative size-prior error multiplied by working distance. */
        in workDistance : ISQ::LengthValue;
        in sizePriorError : Real;
        return depthError : ISQ::LengthValue = workDistance * sizePriorError;
    }

    calc def DirectionErrorFromItd {
        doc /* Front-direction approximation. The length ratio is dimensionless;
             * multiplication by one radian expresses the angular result.
             */
        in soundSpeed : ISQ::SpeedValue;
        in timeResolution : ISQ::TimeValue;
        in earDistance : ISQ::LengthValue;
        return directionError : ISQ::AngularMeasureValue =
            (soundSpeed * timeResolution / earDistance) * 1 [SI::rad];
    }

    part def Perception {
        doc /* Black-box contract with an unconfigured physical input source.
             * Counts are stated inputs, not inferred from part multiplicity.
             * Missing baseline or ear distance must remain missing; the count
             * guard precedes any error expression in every requirement.
             * Nominal products in step seven must use default for live counts
             * so specialised failure modes can change them.
             */
        part head : Physical::HeadFrame;
        attribute eyeCount : Integer = head.eyeCount;
        attribute earCount : Integer = head.earCount;
        attribute eyesAlive : Integer { @Origin { kind = OriginKind::assumed; } }
        attribute earsAlive : Integer { @Origin { kind = OriginKind::assumed; } }
        attribute baseline : ISQ::LengthValue = head.baseline;
        attribute earDistance : ISQ::LengthValue = head.earDistance;
        attribute focal : ISQ::LengthValue = head.optics.focal;
        attribute dispErr : ISQ::LengthValue = head.optics.dispErr;
        attribute workDistance : ISQ::LengthValue default 0.8 [SI::m]
            { @Origin { kind = OriginKind::assumed; } }
        attribute sweepLength : ISQ::LengthValue { @Origin { kind = OriginKind::assumed; } }
        attribute sweepTime : ISQ::TimeValue { @Origin { kind = OriginKind::assumed; } }
        attribute sizePriorError : Real { @Origin { kind = OriginKind::assumed; } }
        attribute timeResolution : ISQ::TimeValue = head.acoustics.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue default 343 [SI::m / SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        attribute dirErrTurn : ISQ::AngularMeasureValue default 0.17 [SI::rad]
            { @Origin { kind = OriginKind::assumed; } }
        attribute turnLatency : ISQ::TimeValue default 2 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }

        attribute depthByStereo : Boolean { @Origin { kind = OriginKind::assumed; } }
        attribute depthByMotion : Boolean { @Origin { kind = OriginKind::assumed; } }
        attribute depthByKnownSize : Boolean { @Origin { kind = OriginKind::assumed; } }
        attribute directionByItd : Boolean { @Origin { kind = OriginKind::assumed; } }
        attribute directionByHeadTurn : Boolean { @Origin { kind = OriginKind::assumed; } }
        attribute graspObject : Boolean { @Origin { kind = OriginKind::assumed; } }
        attribute orientToSound : Boolean { @Origin { kind = OriginKind::assumed; } }

        attribute stereoSensorsNeeded : Integer = Concepts::seeingChain.stereo.sensorsNeeded;
        attribute monoSensorsNeeded : Integer = Concepts::seeingChain.motion.sensorsNeeded;
        attribute sizeSensorsNeeded : Integer = Concepts::seeingChain.knownSize.sensorsNeeded;
        attribute itdSensorsNeeded : Integer = Concepts::hearingChain.itd.sensorsNeeded;
        attribute turnSensorsNeeded : Integer = Concepts::hearingChain.headTurn.sensorsNeeded;
        attribute depthLimit : ISQ::LengthValue default 10 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute sizeDepthLimit : ISQ::LengthValue default 50 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute motionLatencyLimit : ISQ::TimeValue default 1.0 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        attribute itdDirectionLimit : ISQ::AngularMeasureValue default 0.05 [SI::rad]
            { @Origin { kind = OriginKind::assumed; } }
        attribute turnDirectionLimit : ISQ::AngularMeasureValue default 0.2 [SI::rad]
            { @Origin { kind = OriginKind::assumed; } }
        attribute turnLatencyLimit : ISQ::TimeValue default 3 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }

        attribute depthErrStereo : ISQ::LengthValue =
            DepthErrorFromParallax(workDistance, dispErr, focal, baseline);
        attribute depthErrMotion : ISQ::LengthValue =
            DepthErrorFromParallax(workDistance, dispErr, focal, sweepLength);
        attribute motionLatency : ISQ::TimeValue = sweepTime;
        attribute depthErrSize : ISQ::LengthValue =
            DepthErrorFromSize(workDistance, sizePriorError);
        attribute dirErrItd : ISQ::AngularMeasureValue =
            DirectionErrorFromItd(soundSpeed, timeResolution, earDistance);

        attribute stereoAcceptable : Boolean = eyesAlive >= stereoSensorsNeeded
            and depthErrStereo <= depthLimit;
        attribute motionAcceptable : Boolean = eyesAlive >= monoSensorsNeeded
            and depthErrMotion <= depthLimit and sweepTime <= motionLatencyLimit;
        attribute sizeAcceptable : Boolean = eyesAlive >= sizeSensorsNeeded
            and depthErrSize <= sizeDepthLimit;
        attribute itdAcceptable : Boolean = earsAlive >= itdSensorsNeeded
            and dirErrItd <= itdDirectionLimit;
        attribute turnAcceptable : Boolean = earsAlive >= turnSensorsNeeded
            and dirErrTurn <= turnDirectionLimit and turnLatency <= turnLatencyLimit;
    }

    requirement def <'REQ-DEPTH-STEREO'> DepthStereo {
        doc /* Nominal grasp: at least two live eyes and depth error at most 10 mm.
             * The live-count guard is evaluated first. */
        subject p : Perception;
        require constraint {
            p.eyesAlive >= p.stereoSensorsNeeded and p.depthErrStereo <= p.depthLimit
        }
    }
    requirement def <'REQ-STEREO-SENSORS'> StereoSensors {
        doc /* Stereo has the two-of-two live-sensor role. */
        subject p : Perception;
        require constraint { p.eyesAlive >= p.stereoSensorsNeeded }
    }
    requirement def <'REQ-DEPTH-MOTION'> DepthMotion {
        doc /* Degraded grasp with one live eye: depth error at most 10 mm
             * and sweep latency at most one second; count guard first. */
        subject p : Perception;
        require constraint {
            p.eyesAlive >= p.monoSensorsNeeded and p.depthErrMotion <= p.depthLimit
                and p.sweepTime <= p.motionLatencyLimit
        }
    }
    requirement def <'REQ-DEPTH-SIZE'> DepthSize {
        doc /* Coarse degraded grasp with one live eye: depth error at most
             * 50 mm; count guard first. */
        subject p : Perception;
        require constraint {
            p.eyesAlive >= p.sizeSensorsNeeded and p.depthErrSize <= p.sizeDepthLimit
        }
    }
    requirement def <'REQ-DIR-ITD'> DirectionItd {
        doc /* At least two live ears and front-direction error at most
             * 0.05 rad; count guard first. */
        subject p : Perception;
        require constraint {
            p.earsAlive >= p.itdSensorsNeeded and p.dirErrItd <= p.itdDirectionLimit
        }
    }
    requirement def <'REQ-DIR-TURN'> DirectionTurn {
        doc /* Degraded orientation with one live ear: error at most 0.2 rad
             * and latency at most three seconds; count guard first. */
        subject p : Perception;
        require constraint {
            p.earsAlive >= p.turnSensorsNeeded and p.dirErrTurn <= p.turnDirectionLimit
                and p.turnLatency <= p.turnLatencyLimit
        }
    }
    requirement def <'R-GRASP-HAS-DEPTH'> GraspHasDepth {
        doc /* When grasp is selected, at least one selected depth concept
             * must meet its count, accuracy and applicable latency contract.
             * The Boolean selections are mirrors awaiting step two. */
        subject p : Perception;
        require constraint {
            p.graspObject implies
                ((p.depthByStereo and p.stereoAcceptable) or
                 (p.depthByMotion and p.motionAcceptable) or
                 (p.depthByKnownSize and p.sizeAcceptable))
        }
    }
    requirement def <'R-ORIENT-HAS-BEARING'> OrientHasBearing {
        doc /* When orientation is selected, at least one selected bearing
             * concept must meet its count, accuracy and latency contract.
             * The Boolean selections are mirrors awaiting step two. */
        subject p : Perception;
        require constraint {
            p.orientToSound implies
                ((p.directionByItd and p.itdAcceptable) or
                 (p.directionByHeadTurn and p.turnAcceptable))
        }
    }

    dependency stereoDerivedFromReach from DepthStereo to StakeholderNeeds::ReachAndGrasp;
    dependency stereoCountDerivedFromReach from StereoSensors to StakeholderNeeds::ReachAndGrasp;
    dependency motionDerivedFromReach from DepthMotion to StakeholderNeeds::ReachAndGrasp;
    dependency motionDerivedFromEyeFailure from DepthMotion to StakeholderNeeds::ContinueWithOneEyeFailed;
    dependency sizeDerivedFromReach from DepthSize to StakeholderNeeds::ReachAndGrasp;
    dependency sizeDerivedFromEyeFailure from DepthSize to StakeholderNeeds::ContinueWithOneEyeFailed;
    dependency itdDerivedFromOrientation from DirectionItd to StakeholderNeeds::OrientToSound;
    dependency turnDerivedFromOrientation from DirectionTurn to StakeholderNeeds::OrientToSound;
    dependency turnDerivedFromEarFailure from DirectionTurn to StakeholderNeeds::ContinueWithOneEarFailed;
    dependency graspRuleDerivedFromReach from GraspHasDepth to StakeholderNeeds::ReachAndGrasp;
    dependency graspRuleDerivedFromEyeFailure from GraspHasDepth to StakeholderNeeds::ContinueWithOneEyeFailed;
    dependency orientRuleDerivedFromOrientation from OrientHasBearing to StakeholderNeeds::OrientToSound;
    dependency orientRuleDerivedFromEarFailure from OrientHasBearing to StakeholderNeeds::ContinueWithOneEarFailed;
}
