package Products {
    private import ScalarValues::*;
    doc /* Step seven products. All inputs are illustrative. Mirror selections
         * await the feature model in step two; no PLEML library is loaded.
         * Each configuration owns eight requirement usages and satisfy links.
         * Raw concept contracts are also claimed for diagnostic coverage when
         * unselected: their verdict never selects a concept. Selection and the
         * two use-case OR contracts determine the reported design support.
         * Failure modes retain installed structure and selections, reducing only
         * live counts. Inherited nominal requirements remain traceable; explicit
         * mode requirements provide their own tool rows. No test evidence exists.
         */
    metadata def productConfiguration {
        doc /* Selects the six concrete products for step-seven coverage rules. */
    }
    part def ConfiguredPerception :> SystemRequirements::Perception {
        doc /* Additional feature mirrors required by the complete plan selection. */
        attribute secondEye : Boolean { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute secondEar : Boolean { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute resolutionHigh : Boolean { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute resolutionLow : Boolean { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
    }

    part Human : ConfiguredPerception {
        @PLEML::FCFGB { featureConfiguration = "Human"; featureModel = "PerceptionFM"; }
        @productConfiguration;
        doc /* Nominal Human: selected features and physical source values. */
        part :>> head {
            :>> eyeCount = 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> earCount = 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> baseline = 65 [SI::mm] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> earDistance = 180 [SI::mm] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            part :>> eye[2] : Physical::EyeModule;
            part :>> ear[2] : Physical::EarModule;
            part :>> optics {
                :>> resolution = Physical::Resolution::high { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            }
        }
        :>> eyesAlive default 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> earsAlive default 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> secondEye = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> secondEar = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> resolutionHigh = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> resolutionLow = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByStereo = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByMotion = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByKnownSize = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> directionByItd = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> directionByHeadTurn = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> graspObject = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> orientToSound = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> sweepLength = 40 [SI::mm] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> sweepTime = 0.6 [SI::s] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        requirement nominalDepthStereo : SystemRequirements::DepthStereo;
        satisfy nominalDepthStereo;
        requirement nominalStereoSensors : SystemRequirements::StereoSensors;
        satisfy nominalStereoSensors;
        requirement nominalDepthMotion : SystemRequirements::DepthMotion;
        satisfy nominalDepthMotion;
        requirement nominalDepthSize : SystemRequirements::DepthSize;
        satisfy nominalDepthSize;
        requirement nominalDirectionItd : SystemRequirements::DirectionItd;
        satisfy nominalDirectionItd;
        requirement nominalDirectionTurn : SystemRequirements::DirectionTurn;
        satisfy nominalDirectionTurn;
        requirement nominalGraspHasDepth : SystemRequirements::GraspHasDepth;
        satisfy nominalGraspHasDepth;
        requirement nominalOrientHasBearing : SystemRequirements::OrientHasBearing;
        satisfy nominalOrientHasBearing;
    }

    part RobotMonoCam : ConfiguredPerception {
        @PLEML::FCFGB { featureConfiguration = "RobotMonoCam"; featureModel = "PerceptionFM"; }
        @productConfiguration;
        doc /* Nominal RobotMonoCam: selected features and physical source values. */
        part :>> head {
            :>> eyeCount = 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> earCount = 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> earDistance = 100 [SI::mm] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            part :>> eye[1] : Physical::CameraModule;
            part :>> ear[2] : Physical::MicrophoneModule;
            part :>> optics {
                :>> resolution = Physical::Resolution::low { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            }
        }
        :>> eyesAlive default 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> earsAlive default 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> secondEye = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> secondEar = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> resolutionHigh = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> resolutionLow = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByStereo = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByMotion = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByKnownSize = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> directionByItd = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> directionByHeadTurn = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> graspObject = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> orientToSound = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> sweepLength = 40 [SI::mm] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> sweepTime = 0.6 [SI::s] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> sizePriorError = 0.05 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        requirement nominalDepthStereo : SystemRequirements::DepthStereo;
        satisfy nominalDepthStereo;
        requirement nominalStereoSensors : SystemRequirements::StereoSensors;
        satisfy nominalStereoSensors;
        requirement nominalDepthMotion : SystemRequirements::DepthMotion;
        satisfy nominalDepthMotion;
        requirement nominalDepthSize : SystemRequirements::DepthSize;
        satisfy nominalDepthSize;
        requirement nominalDirectionItd : SystemRequirements::DirectionItd;
        satisfy nominalDirectionItd;
        requirement nominalDirectionTurn : SystemRequirements::DirectionTurn;
        satisfy nominalDirectionTurn;
        requirement nominalGraspHasDepth : SystemRequirements::GraspHasDepth;
        satisfy nominalGraspHasDepth;
        requirement nominalOrientHasBearing : SystemRequirements::OrientHasBearing;
        satisfy nominalOrientHasBearing;
    }

    part RobotStereoMono : ConfiguredPerception {
        @PLEML::FCFGB { featureConfiguration = "RobotStereoMono"; featureModel = "PerceptionFM"; }
        @productConfiguration;
        doc /* Nominal RobotStereoMono: selected features and physical source values. */
        part :>> head {
            :>> eyeCount = 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> earCount = 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            :>> baseline = 25 [SI::mm] { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            part :>> eye[2] : Physical::CameraModule;
            part :>> ear[1] : Physical::MicrophoneModule;
            part :>> optics {
                :>> resolution = Physical::Resolution::high { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
            }
        }
        :>> eyesAlive default 2 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> earsAlive default 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> secondEye = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> secondEar = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> resolutionHigh = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> resolutionLow = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByStereo = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByMotion = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> depthByKnownSize = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> directionByItd = false { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> directionByHeadTurn = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> graspObject = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        :>> orientToSound = true { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        requirement nominalDepthStereo : SystemRequirements::DepthStereo;
        satisfy nominalDepthStereo;
        requirement nominalStereoSensors : SystemRequirements::StereoSensors;
        satisfy nominalStereoSensors;
        requirement nominalDepthMotion : SystemRequirements::DepthMotion;
        satisfy nominalDepthMotion;
        requirement nominalDepthSize : SystemRequirements::DepthSize;
        satisfy nominalDepthSize;
        requirement nominalDirectionItd : SystemRequirements::DirectionItd;
        satisfy nominalDirectionItd;
        requirement nominalDirectionTurn : SystemRequirements::DirectionTurn;
        satisfy nominalDirectionTurn;
        requirement nominalGraspHasDepth : SystemRequirements::GraspHasDepth;
        satisfy nominalGraspHasDepth;
        requirement nominalOrientHasBearing : SystemRequirements::OrientHasBearing;
        satisfy nominalOrientHasBearing;
    }

    part HumanOneEyeFailed :> Human {
        @PLEML::FCFGB { featureConfiguration = "HumanOneEyeFailed"; featureModel = "PerceptionFM"; }
        @productConfiguration;
        doc /* Failure configuration specialised from Human; one live sensor remains. */
        :>> eyesAlive = 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        requirement failureDepthStereo : SystemRequirements::DepthStereo;
        satisfy failureDepthStereo;
        requirement failureStereoSensors : SystemRequirements::StereoSensors;
        satisfy failureStereoSensors;
        requirement failureDepthMotion : SystemRequirements::DepthMotion;
        satisfy failureDepthMotion;
        requirement failureDepthSize : SystemRequirements::DepthSize;
        satisfy failureDepthSize;
        requirement failureDirectionItd : SystemRequirements::DirectionItd;
        satisfy failureDirectionItd;
        requirement failureDirectionTurn : SystemRequirements::DirectionTurn;
        satisfy failureDirectionTurn;
        requirement failureGraspHasDepth : SystemRequirements::GraspHasDepth;
        satisfy failureGraspHasDepth;
        requirement failureOrientHasBearing : SystemRequirements::OrientHasBearing;
        satisfy failureOrientHasBearing;
    }

    part HumanOneEarFailed :> Human {
        @PLEML::FCFGB { featureConfiguration = "HumanOneEarFailed"; featureModel = "PerceptionFM"; }
        @productConfiguration;
        doc /* Failure configuration specialised from Human; one live sensor remains. */
        :>> earsAlive = 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        requirement failureDepthStereo : SystemRequirements::DepthStereo;
        satisfy failureDepthStereo;
        requirement failureStereoSensors : SystemRequirements::StereoSensors;
        satisfy failureStereoSensors;
        requirement failureDepthMotion : SystemRequirements::DepthMotion;
        satisfy failureDepthMotion;
        requirement failureDepthSize : SystemRequirements::DepthSize;
        satisfy failureDepthSize;
        requirement failureDirectionItd : SystemRequirements::DirectionItd;
        satisfy failureDirectionItd;
        requirement failureDirectionTurn : SystemRequirements::DirectionTurn;
        satisfy failureDirectionTurn;
        requirement failureGraspHasDepth : SystemRequirements::GraspHasDepth;
        satisfy failureGraspHasDepth;
        requirement failureOrientHasBearing : SystemRequirements::OrientHasBearing;
        satisfy failureOrientHasBearing;
    }

    part RobotStereoMonoOneEyeFailed :> RobotStereoMono {
        @PLEML::FCFGB { featureConfiguration = "RobotStereoMonoOneEyeFailed"; featureModel = "PerceptionFM"; }
        @productConfiguration;
        doc /* Failure configuration specialised from RobotStereoMono; one live sensor remains. */
        :>> eyesAlive = 1 { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        requirement failureDepthStereo : SystemRequirements::DepthStereo;
        satisfy failureDepthStereo;
        requirement failureStereoSensors : SystemRequirements::StereoSensors;
        satisfy failureStereoSensors;
        requirement failureDepthMotion : SystemRequirements::DepthMotion;
        satisfy failureDepthMotion;
        requirement failureDepthSize : SystemRequirements::DepthSize;
        satisfy failureDepthSize;
        requirement failureDirectionItd : SystemRequirements::DirectionItd;
        satisfy failureDirectionItd;
        requirement failureDirectionTurn : SystemRequirements::DirectionTurn;
        satisfy failureDirectionTurn;
        requirement failureGraspHasDepth : SystemRequirements::GraspHasDepth;
        satisfy failureGraspHasDepth;
        requirement failureOrientHasBearing : SystemRequirements::OrientHasBearing;
        satisfy failureOrientHasBearing;
    }
}
