package Concepts {
    private import ScalarValues::*;
    doc /* Level seven: five alternative concepts on two sensor chains. The
         * Detect usages are abstract sensor paths, not installed products.
         * Feature names in the docs reserve the future PLEML FB bindings;
         * step two and its library remain deferred. No Provide aggregate is
         * needed because every chain ends in functional depth or bearing data.
         */

    part def StereoDepth {
        @PLEML::FB { featureName = "depthByStereo"; featureModel = "PerceptionFM"; }
        doc /* depthByStereo realises EstimateDepth using two eyeSensors, a
             * known baseline, synchronised frames and rectification/matching
             * fusion. With two available eyes the second is required (2 of 2).
             * Simultaneity implementation and its contract belong to step six.
             */
        @Profile::conceptComponent;
        attribute sensorsNeeded : Integer = 2
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute baseline : ISQ::LengthValue;
        port imageIn : ~Data::ImagePort;
        port depthOut : Data::DepthPort;
        part control : Aggregates::EstimateDepthAgg;
        bind control.imageIn.image = imageIn.image;
        bind depthOut.depth = control.depthOut.depth;
    }
    part def MotionDepth {
        @PLEML::FB { featureName = "depthByMotion"; featureModel = "PerceptionFM"; }
        doc /* depthByMotion realises EstimateDepth using one eyeSensor over a
             * known head-motion sweep. A second available eye is spare (1 of 2).
             * The sweep supplies temporal parallax and incurs sweepTime latency.
             */
        @Profile::conceptComponent;
        attribute sensorsNeeded : Integer = 1
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute sweepLength : ISQ::LengthValue;
        attribute sweepTime : ISQ::TimeValue;
        port imageIn : ~Data::ImagePort;
        port depthOut : Data::DepthPort;
        part control : Aggregates::EstimateDepthAgg;
        bind control.imageIn.image = imageIn.image;
        bind depthOut.depth = control.depthOut.depth;
    }
    part def KnownSizeDepth {
        @PLEML::FB { featureName = "depthByKnownSize"; featureModel = "PerceptionFM"; }
        doc /* depthByKnownSize realises EstimateDepth using one eyeSensor and
             * an object-size prior. A second available eye is spare (1 of 2).
             * sizePriorError describes the relative uncertainty of that prior.
             */
        @Profile::conceptComponent;
        attribute sensorsNeeded : Integer = 1
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute sizePriorError : Real;
        port imageIn : ~Data::ImagePort;
        port depthOut : Data::DepthPort;
        part control : Aggregates::EstimateDepthAgg;
        bind control.imageIn.image = imageIn.image;
        bind depthOut.depth = control.depthOut.depth;
    }
    part def ItdBearing {
        @PLEML::FB { featureName = "directionByItd"; featureModel = "PerceptionFM"; }
        doc /* directionByItd realises EstimateBearing from the interaural time
             * difference of two earSensors, known ear distance and adequate time
             * resolution. With two available ears the second is required (2 of 2).
             */
        @Profile::conceptComponent;
        attribute sensorsNeeded : Integer = 2
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute earDistance : ISQ::LengthValue;
        attribute timeResolution : ISQ::TimeValue;
        port soundIn : ~Data::SoundPort;
        port bearingOut : Data::BearingPort;
        part control : Aggregates::EstimateBearingAgg;
        bind control.soundIn.sound = soundIn.sound;
        bind bearingOut.bearing = control.bearingOut.bearing;
    }
    part def HeadTurnBearing {
        @PLEML::FB { featureName = "directionByHeadTurn"; featureModel = "PerceptionFM"; }
        doc /* directionByHeadTurn realises EstimateBearing from the amplitude
             * sweep of one earSensor during head motion. A second available ear
             * is spare (1 of 2). Head motion and its latency are prerequisites;
             * no actuator, physical head or software implementation is selected.
             */
        @Profile::conceptComponent;
        attribute sensorsNeeded : Integer = 1
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        port soundIn : ~Data::SoundPort;
        port bearingOut : Data::BearingPort;
        part control : Aggregates::EstimateBearingAgg;
        bind control.soundIn.sound = soundIn.sound;
        bind bearingOut.bearing = control.bearingOut.bearing;
    }

    part seeingChain {
        doc /* Alternative depth paths over one or two level-six eye/camera
             * Detect aggregates. A flow denotes a typed frame path; multiplicity
             * is not a frame-pairing, scheduling or feature-selection algorithm.
             */
        @Profile::conceptAggregate;
        part eyeSensor[1..2] : Aggregates::CaptureImageAgg;
        part stereo : StereoDepth;
        part motion : MotionDepth;
        part knownSize : KnownSizeDepth;
        flow of Data::ImageFrame from eyeSensor.imageOut to stereo.imageIn;
        flow of Data::ImageFrame from eyeSensor.imageOut to motion.imageIn;
        flow of Data::ImageFrame from eyeSensor.imageOut to knownSize.imageIn;
    }
    part hearingChain {
        doc /* Alternative bearing paths over one or two level-six ear/microphone
             * Detect aggregates. The alternatives do not assert concurrent use.
             */
        @Profile::conceptAggregate;
        part earSensor[1..2] : Aggregates::CaptureSoundAgg;
        part itd : ItdBearing;
        part headTurn : HeadTurnBearing;
        flow of Data::SoundFrame from earSensor.soundOut to itd.soundIn;
        flow of Data::SoundFrame from earSensor.soundOut to headTurn.soundIn;
    }

    dependency stereoRealises from StereoDepth to EffectChain::EstimateDepth;
    dependency motionRealises from MotionDepth to EffectChain::EstimateDepth;
    dependency knownSizeRealises from KnownSizeDepth to EffectChain::EstimateDepth;
    dependency itdRealises from ItdBearing to EffectChain::EstimateBearing;
    dependency headTurnRealises from HeadTurnBearing to EffectChain::EstimateBearing;

    dependency stereoFeatureMirror from StereoDepth to SystemRequirements::Perception::depthByStereo;
    dependency motionFeatureMirror from MotionDepth to SystemRequirements::Perception::depthByMotion;
    dependency sizeFeatureMirror from KnownSizeDepth to SystemRequirements::Perception::depthByKnownSize;
    dependency itdFeatureMirror from ItdBearing to SystemRequirements::Perception::directionByItd;
    dependency turnFeatureMirror from HeadTurnBearing to SystemRequirements::Perception::directionByHeadTurn;

    package TwoSensorRoles {
        doc /* Scalar illustration of spare = available - sensorsNeeded, not a
             * product configuration or a structural multiplicity measurement.
             */
        attribute sensorsAvailable : Integer = 2
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute stereoSpare : Integer = sensorsAvailable - seeingChain.stereo.sensorsNeeded;
        attribute motionSpare : Integer = sensorsAvailable - seeingChain.motion.sensorsNeeded;
        attribute knownSizeSpare : Integer = sensorsAvailable - seeingChain.knownSize.sensorsNeeded;
        attribute itdSpare : Integer = sensorsAvailable - hearingChain.itd.sensorsNeeded;
        attribute headTurnSpare : Integer = sensorsAvailable - hearingChain.headTurn.sensorsNeeded;
    }
}
