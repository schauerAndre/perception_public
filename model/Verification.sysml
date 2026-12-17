package Verification {
    private import ScalarValues::*;
    private import SystemRequirements::*;

    doc /* Planned verification definitions, not executed verification cases or
         * evidence. Scalar examples evaluate the illustrative arithmetic without
         * constructing products, modes or satisfy usages. They reuse the same
         * calculation definitions as the black-box contract. A true example
         * constraint is not proof that a product meets a requirement.
         */

    attribute exampleDistance : ISQ::LengthValue = 0.8 [SI::m]
        { @Origin { kind = OriginKind::assumed; } }
    part sensorSpecifications {
        doc /* Shared physical specifications for scalar analysis, not a product. */
        part optics : Physical::OpticalSpecification;
        part acoustics : Physical::AcousticSpecification;
    }
    attribute exampleDisparityError : ISQ::LengthValue = sensorSpecifications.optics.dispErr;
    attribute exampleFocal : ISQ::LengthValue = sensorSpecifications.optics.focal;
    attribute exampleEyesAlive : Integer = 2
        { @Origin { kind = OriginKind::assumed; } }
    attribute exampleEarsAlive : Integer = 2
        { @Origin { kind = OriginKind::assumed; } }
    attribute exampleStereoCount : Integer = Concepts::seeingChain.stereo.sensorsNeeded;
    attribute exampleMonoCount : Integer = Concepts::seeingChain.motion.sensorsNeeded;
    attribute exampleSizeCount : Integer = Concepts::seeingChain.knownSize.sensorsNeeded;
    attribute exampleItdCount : Integer = Concepts::hearingChain.itd.sensorsNeeded;
    attribute exampleTurnCount : Integer = Concepts::hearingChain.headTurn.sensorsNeeded;
    attribute exampleDepthLimit : ISQ::LengthValue = 10 [SI::mm]
        { @Origin { kind = OriginKind::assumed; } }

    verification def DepthStereoVerification {
        doc /* Planned analysis of nominal stereo depth; no execution or evidence. */
        objective { verify requirement checked : DepthStereo; }
    }
    verification def StereoSensorsVerification {
        doc /* Planned live-count review; no execution or evidence. */
        objective { verify requirement checked : StereoSensors; }
    }
    verification def DepthMotionVerification {
        doc /* Planned degraded-depth and sweep-latency analysis; no evidence. */
        objective { verify requirement checked : DepthMotion; }
    }
    verification def DepthSizeVerification {
        doc /* Planned coarse-depth analysis; no execution or evidence. */
        objective { verify requirement checked : DepthSize; }
    }
    verification def DirectionItdVerification {
        doc /* Planned front-direction analysis; no execution or evidence. */
        objective { verify requirement checked : DirectionItd; }
    }
    verification def DirectionTurnVerification {
        doc /* Planned degraded-orientation analysis; no execution or evidence. */
        objective { verify requirement checked : DirectionTurn; }
    }
    verification def GraspHasDepthVerification {
        doc /* Planned feature-selection and depth-contract review; no evidence. */
        objective { verify requirement checked : GraspHasDepth; }
    }
    verification def OrientHasBearingVerification {
        doc /* Planned feature-selection and bearing-contract review; no evidence. */
        objective { verify requirement checked : OrientHasBearing; }
    }

    package DepthStereoExample {
        doc /* Planned nominal depth analysis. Evaluate both published baseline
             * examples; no sampled or observed sensor data are present. */
        attribute humanBaseline : ISQ::LengthValue = 65 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute robotBaseline : ISQ::LengthValue = 25 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute humanError : ISQ::LengthValue = DepthErrorFromParallax(
            exampleDistance, exampleDisparityError, exampleFocal, humanBaseline);
        attribute robotError : ISQ::LengthValue = DepthErrorFromParallax(
            exampleDistance, exampleDisparityError, exampleFocal, robotBaseline);
        constraint humanExample {
            exampleEyesAlive >= exampleStereoCount and humanError <= exampleDepthLimit
        }
        constraint robotExample {
            exampleEyesAlive >= exampleStereoCount and robotError <= exampleDepthLimit
        }
    }

    package StereoSensorsExample {
        doc /* Planned check of the stereo two-of-two live-sensor role. */
        constraint example { exampleEyesAlive >= exampleStereoCount }
    }

    package DepthMotionExample {
        doc /* Planned degraded-depth analysis with one live eye and a sweep. */
        attribute eyesAlive : Integer = 1 { @Origin { kind = OriginKind::assumed; } }
        attribute sweepLength : ISQ::LengthValue = 40 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute sweepTime : ISQ::TimeValue = 0.6 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        attribute latencyLimit : ISQ::TimeValue = 1.0 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        attribute depthError : ISQ::LengthValue = DepthErrorFromParallax(
            exampleDistance, exampleDisparityError, exampleFocal, sweepLength);
        attribute latency : ISQ::TimeValue = sweepTime;
        constraint example {
            eyesAlive >= exampleMonoCount and depthError <= exampleDepthLimit
                and sweepTime <= latencyLimit
        }
    }

    package DepthSizeExample {
        doc /* Planned coarse degraded-depth analysis with a relative size prior. */
        attribute eyesAlive : Integer = 1 { @Origin { kind = OriginKind::assumed; } }
        attribute sizePriorError : Real = 0.05 { @Origin { kind = OriginKind::assumed; } }
        attribute depthLimit : ISQ::LengthValue = 50 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute depthError : ISQ::LengthValue = DepthErrorFromSize(exampleDistance, sizePriorError);
        constraint example { eyesAlive >= exampleSizeCount and depthError <= depthLimit }
    }

    package DirectionItdExample {
        doc /* Planned front-direction analysis for the two published ear spacings. */
        attribute soundSpeed : ISQ::SpeedValue = 343 [SI::m / SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        attribute timeResolution : ISQ::TimeValue = sensorSpecifications.acoustics.timeResolution;
        attribute humanEarDistance : ISQ::LengthValue = 180 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute robotEarDistance : ISQ::LengthValue = 100 [SI::mm]
            { @Origin { kind = OriginKind::assumed; } }
        attribute directionLimit : ISQ::AngularMeasureValue = 0.05 [SI::rad]
            { @Origin { kind = OriginKind::assumed; } }
        attribute humanError : ISQ::AngularMeasureValue = DirectionErrorFromItd(
            soundSpeed, timeResolution, humanEarDistance);
        attribute robotError : ISQ::AngularMeasureValue = DirectionErrorFromItd(
            soundSpeed, timeResolution, robotEarDistance);
        constraint humanExample {
            exampleEarsAlive >= exampleItdCount and humanError <= directionLimit
        }
        constraint robotExample {
            exampleEarsAlive >= exampleItdCount and robotError <= directionLimit
        }
    }

    package DirectionTurnExample {
        doc /* Planned degraded-orientation analysis with one ear and head motion. */
        attribute earsAlive : Integer = 1 { @Origin { kind = OriginKind::assumed; } }
        attribute directionError : ISQ::AngularMeasureValue = 0.17 [SI::rad]
            { @Origin { kind = OriginKind::assumed; } }
        attribute latency : ISQ::TimeValue = 2 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        attribute directionLimit : ISQ::AngularMeasureValue = 0.2 [SI::rad]
            { @Origin { kind = OriginKind::assumed; } }
        attribute latencyLimit : ISQ::TimeValue = 3 [SI::s]
            { @Origin { kind = OriginKind::assumed; } }
        constraint example {
            earsAlive >= exampleTurnCount and directionError <= directionLimit and latency <= latencyLimit
        }
    }

    package GraspHasDepthExample {
        doc /* Planned feature-OR analysis. A selected depth concept must pass
             * its numerical contract, not merely have its Boolean set. */
        attribute graspObject : Boolean = true { @Origin { kind = OriginKind::assumed; } }
        attribute depthByStereo : Boolean = true { @Origin { kind = OriginKind::assumed; } }
        attribute depthByMotion : Boolean = true { @Origin { kind = OriginKind::assumed; } }
        attribute depthByKnownSize : Boolean = false { @Origin { kind = OriginKind::assumed; } }
        constraint example {
            graspObject implies
                ((depthByStereo and DepthStereoExample::humanExample) or
                 (depthByMotion and DepthMotionExample::example) or
                 (depthByKnownSize and DepthSizeExample::example))
        }
    }

    package OrientHasBearingExample {
        doc /* Planned feature-OR analysis using the illustrative ITD and turn contracts. */
        attribute orientToSound : Boolean = true { @Origin { kind = OriginKind::assumed; } }
        attribute directionByItd : Boolean = true { @Origin { kind = OriginKind::assumed; } }
        attribute directionByHeadTurn : Boolean = true { @Origin { kind = OriginKind::assumed; } }
        constraint example {
            orientToSound implies
                ((directionByItd and DirectionItdExample::humanExample) or
                 (directionByHeadTurn and DirectionTurnExample::example))
        }
    }

    package CountGuardExample {
        doc /* Scalar short-circuit proof only, not a product or failure mode.
             * Baseline and ear distance deliberately have no value. A false
             * live-count guard must stop evaluation before either is read.
             */
        attribute liveCount : Integer = 1 { @Origin { kind = OriginKind::assumed; } }
        attribute absentBaseline : ISQ::LengthValue;
        attribute absentEarDistance : ISQ::LengthValue;
        constraint stereoGuard {
            liveCount >= exampleStereoCount and DepthErrorFromParallax(
                exampleDistance, exampleDisparityError, exampleFocal, absentBaseline) <= exampleDepthLimit
        }
        constraint itdGuard {
            liveCount >= exampleItdCount and DirectionErrorFromItd(
                DirectionItdExample::soundSpeed, DirectionItdExample::timeResolution,
                absentEarDistance) <= DirectionItdExample::directionLimit
        }
    }
}
