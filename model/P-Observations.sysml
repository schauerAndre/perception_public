package ProductObservations {
    private import ScalarValues::*;
    doc /* Read-only observations for eval --spec. Values are aliases to each
         * concrete product, including deliberate absent unselected inputs.
         * Bare JSON numbers use the canonical units of the declared quantities.
         * Live counts do not constitute a recognition/detection requirement or
         * prove execution of the level-four state machine or sensor algorithms.
         */
    part Human {
        doc /* Tool-readable values of Products::Human; no new inputs. */
        attribute eyesAlive : Integer = Products::Human.eyesAlive;
        attribute earsAlive : Integer = Products::Human.earsAlive;
        attribute eyeCount : Integer = Products::Human.eyeCount;
        attribute earCount : Integer = Products::Human.earCount;
        attribute secondEye : Boolean = Products::Human.secondEye;
        attribute secondEar : Boolean = Products::Human.secondEar;
        attribute resolutionHigh : Boolean = Products::Human.resolutionHigh;
        attribute resolutionLow : Boolean = Products::Human.resolutionLow;
        attribute depthByStereo : Boolean = Products::Human.depthByStereo;
        attribute depthByMotion : Boolean = Products::Human.depthByMotion;
        attribute depthByKnownSize : Boolean = Products::Human.depthByKnownSize;
        attribute directionByItd : Boolean = Products::Human.directionByItd;
        attribute directionByHeadTurn : Boolean = Products::Human.directionByHeadTurn;
        attribute graspObject : Boolean = Products::Human.graspObject;
        attribute orientToSound : Boolean = Products::Human.orientToSound;
        attribute baseline : ISQ::LengthValue = Products::Human.baseline;
        attribute earDistance : ISQ::LengthValue = Products::Human.earDistance;
        attribute focal : ISQ::LengthValue = Products::Human.focal;
        attribute dispErr : ISQ::LengthValue = Products::Human.dispErr;
        attribute workDistance : ISQ::LengthValue = Products::Human.workDistance;
        attribute sweepLength : ISQ::LengthValue = Products::Human.sweepLength;
        attribute sweepTime : ISQ::TimeValue = Products::Human.sweepTime;
        attribute sizePriorError : Real = Products::Human.sizePriorError;
        attribute timeResolution : ISQ::TimeValue = Products::Human.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue = Products::Human.soundSpeed;
        attribute depthErrStereo : ISQ::LengthValue = Products::Human.depthErrStereo;
        attribute depthErrMotion : ISQ::LengthValue = Products::Human.depthErrMotion;
        attribute depthErrSize : ISQ::LengthValue = Products::Human.depthErrSize;
        attribute dirErrItd : ISQ::AngularMeasureValue = Products::Human.dirErrItd;
        attribute dirErrTurn : ISQ::AngularMeasureValue = Products::Human.dirErrTurn;
        attribute turnLatency : ISQ::TimeValue = Products::Human.turnLatency;
        attribute stereoAcceptable : Boolean = Products::Human.stereoAcceptable;
        attribute motionAcceptable : Boolean = Products::Human.motionAcceptable;
        attribute sizeAcceptable : Boolean = Products::Human.sizeAcceptable;
        attribute itdAcceptable : Boolean = Products::Human.itdAcceptable;
        attribute turnAcceptable : Boolean = Products::Human.turnAcceptable;
    }
    part RobotMonoCam {
        doc /* Tool-readable values of Products::RobotMonoCam; no new inputs. */
        attribute eyesAlive : Integer = Products::RobotMonoCam.eyesAlive;
        attribute earsAlive : Integer = Products::RobotMonoCam.earsAlive;
        attribute eyeCount : Integer = Products::RobotMonoCam.eyeCount;
        attribute earCount : Integer = Products::RobotMonoCam.earCount;
        attribute secondEye : Boolean = Products::RobotMonoCam.secondEye;
        attribute secondEar : Boolean = Products::RobotMonoCam.secondEar;
        attribute resolutionHigh : Boolean = Products::RobotMonoCam.resolutionHigh;
        attribute resolutionLow : Boolean = Products::RobotMonoCam.resolutionLow;
        attribute depthByStereo : Boolean = Products::RobotMonoCam.depthByStereo;
        attribute depthByMotion : Boolean = Products::RobotMonoCam.depthByMotion;
        attribute depthByKnownSize : Boolean = Products::RobotMonoCam.depthByKnownSize;
        attribute directionByItd : Boolean = Products::RobotMonoCam.directionByItd;
        attribute directionByHeadTurn : Boolean = Products::RobotMonoCam.directionByHeadTurn;
        attribute graspObject : Boolean = Products::RobotMonoCam.graspObject;
        attribute orientToSound : Boolean = Products::RobotMonoCam.orientToSound;
        attribute baseline : ISQ::LengthValue = Products::RobotMonoCam.baseline;
        attribute earDistance : ISQ::LengthValue = Products::RobotMonoCam.earDistance;
        attribute focal : ISQ::LengthValue = Products::RobotMonoCam.focal;
        attribute dispErr : ISQ::LengthValue = Products::RobotMonoCam.dispErr;
        attribute workDistance : ISQ::LengthValue = Products::RobotMonoCam.workDistance;
        attribute sweepLength : ISQ::LengthValue = Products::RobotMonoCam.sweepLength;
        attribute sweepTime : ISQ::TimeValue = Products::RobotMonoCam.sweepTime;
        attribute sizePriorError : Real = Products::RobotMonoCam.sizePriorError;
        attribute timeResolution : ISQ::TimeValue = Products::RobotMonoCam.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue = Products::RobotMonoCam.soundSpeed;
        attribute depthErrStereo : ISQ::LengthValue = Products::RobotMonoCam.depthErrStereo;
        attribute depthErrMotion : ISQ::LengthValue = Products::RobotMonoCam.depthErrMotion;
        attribute depthErrSize : ISQ::LengthValue = Products::RobotMonoCam.depthErrSize;
        attribute dirErrItd : ISQ::AngularMeasureValue = Products::RobotMonoCam.dirErrItd;
        attribute dirErrTurn : ISQ::AngularMeasureValue = Products::RobotMonoCam.dirErrTurn;
        attribute turnLatency : ISQ::TimeValue = Products::RobotMonoCam.turnLatency;
        attribute stereoAcceptable : Boolean = Products::RobotMonoCam.stereoAcceptable;
        attribute motionAcceptable : Boolean = Products::RobotMonoCam.motionAcceptable;
        attribute sizeAcceptable : Boolean = Products::RobotMonoCam.sizeAcceptable;
        attribute itdAcceptable : Boolean = Products::RobotMonoCam.itdAcceptable;
        attribute turnAcceptable : Boolean = Products::RobotMonoCam.turnAcceptable;
    }
    part RobotStereoMono {
        doc /* Tool-readable values of Products::RobotStereoMono; no new inputs. */
        attribute eyesAlive : Integer = Products::RobotStereoMono.eyesAlive;
        attribute earsAlive : Integer = Products::RobotStereoMono.earsAlive;
        attribute eyeCount : Integer = Products::RobotStereoMono.eyeCount;
        attribute earCount : Integer = Products::RobotStereoMono.earCount;
        attribute secondEye : Boolean = Products::RobotStereoMono.secondEye;
        attribute secondEar : Boolean = Products::RobotStereoMono.secondEar;
        attribute resolutionHigh : Boolean = Products::RobotStereoMono.resolutionHigh;
        attribute resolutionLow : Boolean = Products::RobotStereoMono.resolutionLow;
        attribute depthByStereo : Boolean = Products::RobotStereoMono.depthByStereo;
        attribute depthByMotion : Boolean = Products::RobotStereoMono.depthByMotion;
        attribute depthByKnownSize : Boolean = Products::RobotStereoMono.depthByKnownSize;
        attribute directionByItd : Boolean = Products::RobotStereoMono.directionByItd;
        attribute directionByHeadTurn : Boolean = Products::RobotStereoMono.directionByHeadTurn;
        attribute graspObject : Boolean = Products::RobotStereoMono.graspObject;
        attribute orientToSound : Boolean = Products::RobotStereoMono.orientToSound;
        attribute baseline : ISQ::LengthValue = Products::RobotStereoMono.baseline;
        attribute earDistance : ISQ::LengthValue = Products::RobotStereoMono.earDistance;
        attribute focal : ISQ::LengthValue = Products::RobotStereoMono.focal;
        attribute dispErr : ISQ::LengthValue = Products::RobotStereoMono.dispErr;
        attribute workDistance : ISQ::LengthValue = Products::RobotStereoMono.workDistance;
        attribute sweepLength : ISQ::LengthValue = Products::RobotStereoMono.sweepLength;
        attribute sweepTime : ISQ::TimeValue = Products::RobotStereoMono.sweepTime;
        attribute sizePriorError : Real = Products::RobotStereoMono.sizePriorError;
        attribute timeResolution : ISQ::TimeValue = Products::RobotStereoMono.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue = Products::RobotStereoMono.soundSpeed;
        attribute depthErrStereo : ISQ::LengthValue = Products::RobotStereoMono.depthErrStereo;
        attribute depthErrMotion : ISQ::LengthValue = Products::RobotStereoMono.depthErrMotion;
        attribute depthErrSize : ISQ::LengthValue = Products::RobotStereoMono.depthErrSize;
        attribute dirErrItd : ISQ::AngularMeasureValue = Products::RobotStereoMono.dirErrItd;
        attribute dirErrTurn : ISQ::AngularMeasureValue = Products::RobotStereoMono.dirErrTurn;
        attribute turnLatency : ISQ::TimeValue = Products::RobotStereoMono.turnLatency;
        attribute stereoAcceptable : Boolean = Products::RobotStereoMono.stereoAcceptable;
        attribute motionAcceptable : Boolean = Products::RobotStereoMono.motionAcceptable;
        attribute sizeAcceptable : Boolean = Products::RobotStereoMono.sizeAcceptable;
        attribute itdAcceptable : Boolean = Products::RobotStereoMono.itdAcceptable;
        attribute turnAcceptable : Boolean = Products::RobotStereoMono.turnAcceptable;
    }
    part HumanOneEyeFailed {
        doc /* Tool-readable values of Products::HumanOneEyeFailed; no new inputs. */
        attribute eyesAlive : Integer = Products::HumanOneEyeFailed.eyesAlive;
        attribute earsAlive : Integer = Products::HumanOneEyeFailed.earsAlive;
        attribute eyeCount : Integer = Products::HumanOneEyeFailed.eyeCount;
        attribute earCount : Integer = Products::HumanOneEyeFailed.earCount;
        attribute secondEye : Boolean = Products::HumanOneEyeFailed.secondEye;
        attribute secondEar : Boolean = Products::HumanOneEyeFailed.secondEar;
        attribute resolutionHigh : Boolean = Products::HumanOneEyeFailed.resolutionHigh;
        attribute resolutionLow : Boolean = Products::HumanOneEyeFailed.resolutionLow;
        attribute depthByStereo : Boolean = Products::HumanOneEyeFailed.depthByStereo;
        attribute depthByMotion : Boolean = Products::HumanOneEyeFailed.depthByMotion;
        attribute depthByKnownSize : Boolean = Products::HumanOneEyeFailed.depthByKnownSize;
        attribute directionByItd : Boolean = Products::HumanOneEyeFailed.directionByItd;
        attribute directionByHeadTurn : Boolean = Products::HumanOneEyeFailed.directionByHeadTurn;
        attribute graspObject : Boolean = Products::HumanOneEyeFailed.graspObject;
        attribute orientToSound : Boolean = Products::HumanOneEyeFailed.orientToSound;
        attribute baseline : ISQ::LengthValue = Products::HumanOneEyeFailed.baseline;
        attribute earDistance : ISQ::LengthValue = Products::HumanOneEyeFailed.earDistance;
        attribute focal : ISQ::LengthValue = Products::HumanOneEyeFailed.focal;
        attribute dispErr : ISQ::LengthValue = Products::HumanOneEyeFailed.dispErr;
        attribute workDistance : ISQ::LengthValue = Products::HumanOneEyeFailed.workDistance;
        attribute sweepLength : ISQ::LengthValue = Products::HumanOneEyeFailed.sweepLength;
        attribute sweepTime : ISQ::TimeValue = Products::HumanOneEyeFailed.sweepTime;
        attribute sizePriorError : Real = Products::HumanOneEyeFailed.sizePriorError;
        attribute timeResolution : ISQ::TimeValue = Products::HumanOneEyeFailed.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue = Products::HumanOneEyeFailed.soundSpeed;
        attribute depthErrStereo : ISQ::LengthValue = Products::HumanOneEyeFailed.depthErrStereo;
        attribute depthErrMotion : ISQ::LengthValue = Products::HumanOneEyeFailed.depthErrMotion;
        attribute depthErrSize : ISQ::LengthValue = Products::HumanOneEyeFailed.depthErrSize;
        attribute dirErrItd : ISQ::AngularMeasureValue = Products::HumanOneEyeFailed.dirErrItd;
        attribute dirErrTurn : ISQ::AngularMeasureValue = Products::HumanOneEyeFailed.dirErrTurn;
        attribute turnLatency : ISQ::TimeValue = Products::HumanOneEyeFailed.turnLatency;
        attribute stereoAcceptable : Boolean = Products::HumanOneEyeFailed.stereoAcceptable;
        attribute motionAcceptable : Boolean = Products::HumanOneEyeFailed.motionAcceptable;
        attribute sizeAcceptable : Boolean = Products::HumanOneEyeFailed.sizeAcceptable;
        attribute itdAcceptable : Boolean = Products::HumanOneEyeFailed.itdAcceptable;
        attribute turnAcceptable : Boolean = Products::HumanOneEyeFailed.turnAcceptable;
    }
    part HumanOneEarFailed {
        doc /* Tool-readable values of Products::HumanOneEarFailed; no new inputs. */
        attribute eyesAlive : Integer = Products::HumanOneEarFailed.eyesAlive;
        attribute earsAlive : Integer = Products::HumanOneEarFailed.earsAlive;
        attribute eyeCount : Integer = Products::HumanOneEarFailed.eyeCount;
        attribute earCount : Integer = Products::HumanOneEarFailed.earCount;
        attribute secondEye : Boolean = Products::HumanOneEarFailed.secondEye;
        attribute secondEar : Boolean = Products::HumanOneEarFailed.secondEar;
        attribute resolutionHigh : Boolean = Products::HumanOneEarFailed.resolutionHigh;
        attribute resolutionLow : Boolean = Products::HumanOneEarFailed.resolutionLow;
        attribute depthByStereo : Boolean = Products::HumanOneEarFailed.depthByStereo;
        attribute depthByMotion : Boolean = Products::HumanOneEarFailed.depthByMotion;
        attribute depthByKnownSize : Boolean = Products::HumanOneEarFailed.depthByKnownSize;
        attribute directionByItd : Boolean = Products::HumanOneEarFailed.directionByItd;
        attribute directionByHeadTurn : Boolean = Products::HumanOneEarFailed.directionByHeadTurn;
        attribute graspObject : Boolean = Products::HumanOneEarFailed.graspObject;
        attribute orientToSound : Boolean = Products::HumanOneEarFailed.orientToSound;
        attribute baseline : ISQ::LengthValue = Products::HumanOneEarFailed.baseline;
        attribute earDistance : ISQ::LengthValue = Products::HumanOneEarFailed.earDistance;
        attribute focal : ISQ::LengthValue = Products::HumanOneEarFailed.focal;
        attribute dispErr : ISQ::LengthValue = Products::HumanOneEarFailed.dispErr;
        attribute workDistance : ISQ::LengthValue = Products::HumanOneEarFailed.workDistance;
        attribute sweepLength : ISQ::LengthValue = Products::HumanOneEarFailed.sweepLength;
        attribute sweepTime : ISQ::TimeValue = Products::HumanOneEarFailed.sweepTime;
        attribute sizePriorError : Real = Products::HumanOneEarFailed.sizePriorError;
        attribute timeResolution : ISQ::TimeValue = Products::HumanOneEarFailed.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue = Products::HumanOneEarFailed.soundSpeed;
        attribute depthErrStereo : ISQ::LengthValue = Products::HumanOneEarFailed.depthErrStereo;
        attribute depthErrMotion : ISQ::LengthValue = Products::HumanOneEarFailed.depthErrMotion;
        attribute depthErrSize : ISQ::LengthValue = Products::HumanOneEarFailed.depthErrSize;
        attribute dirErrItd : ISQ::AngularMeasureValue = Products::HumanOneEarFailed.dirErrItd;
        attribute dirErrTurn : ISQ::AngularMeasureValue = Products::HumanOneEarFailed.dirErrTurn;
        attribute turnLatency : ISQ::TimeValue = Products::HumanOneEarFailed.turnLatency;
        attribute stereoAcceptable : Boolean = Products::HumanOneEarFailed.stereoAcceptable;
        attribute motionAcceptable : Boolean = Products::HumanOneEarFailed.motionAcceptable;
        attribute sizeAcceptable : Boolean = Products::HumanOneEarFailed.sizeAcceptable;
        attribute itdAcceptable : Boolean = Products::HumanOneEarFailed.itdAcceptable;
        attribute turnAcceptable : Boolean = Products::HumanOneEarFailed.turnAcceptable;
    }
    part RobotStereoMonoOneEyeFailed {
        doc /* Tool-readable values of Products::RobotStereoMonoOneEyeFailed; no new inputs. */
        attribute eyesAlive : Integer = Products::RobotStereoMonoOneEyeFailed.eyesAlive;
        attribute earsAlive : Integer = Products::RobotStereoMonoOneEyeFailed.earsAlive;
        attribute eyeCount : Integer = Products::RobotStereoMonoOneEyeFailed.eyeCount;
        attribute earCount : Integer = Products::RobotStereoMonoOneEyeFailed.earCount;
        attribute secondEye : Boolean = Products::RobotStereoMonoOneEyeFailed.secondEye;
        attribute secondEar : Boolean = Products::RobotStereoMonoOneEyeFailed.secondEar;
        attribute resolutionHigh : Boolean = Products::RobotStereoMonoOneEyeFailed.resolutionHigh;
        attribute resolutionLow : Boolean = Products::RobotStereoMonoOneEyeFailed.resolutionLow;
        attribute depthByStereo : Boolean = Products::RobotStereoMonoOneEyeFailed.depthByStereo;
        attribute depthByMotion : Boolean = Products::RobotStereoMonoOneEyeFailed.depthByMotion;
        attribute depthByKnownSize : Boolean = Products::RobotStereoMonoOneEyeFailed.depthByKnownSize;
        attribute directionByItd : Boolean = Products::RobotStereoMonoOneEyeFailed.directionByItd;
        attribute directionByHeadTurn : Boolean = Products::RobotStereoMonoOneEyeFailed.directionByHeadTurn;
        attribute graspObject : Boolean = Products::RobotStereoMonoOneEyeFailed.graspObject;
        attribute orientToSound : Boolean = Products::RobotStereoMonoOneEyeFailed.orientToSound;
        attribute baseline : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.baseline;
        attribute earDistance : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.earDistance;
        attribute focal : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.focal;
        attribute dispErr : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.dispErr;
        attribute workDistance : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.workDistance;
        attribute sweepLength : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.sweepLength;
        attribute sweepTime : ISQ::TimeValue = Products::RobotStereoMonoOneEyeFailed.sweepTime;
        attribute sizePriorError : Real = Products::RobotStereoMonoOneEyeFailed.sizePriorError;
        attribute timeResolution : ISQ::TimeValue = Products::RobotStereoMonoOneEyeFailed.timeResolution;
        attribute soundSpeed : ISQ::SpeedValue = Products::RobotStereoMonoOneEyeFailed.soundSpeed;
        attribute depthErrStereo : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.depthErrStereo;
        attribute depthErrMotion : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.depthErrMotion;
        attribute depthErrSize : ISQ::LengthValue = Products::RobotStereoMonoOneEyeFailed.depthErrSize;
        attribute dirErrItd : ISQ::AngularMeasureValue = Products::RobotStereoMonoOneEyeFailed.dirErrItd;
        attribute dirErrTurn : ISQ::AngularMeasureValue = Products::RobotStereoMonoOneEyeFailed.dirErrTurn;
        attribute turnLatency : ISQ::TimeValue = Products::RobotStereoMonoOneEyeFailed.turnLatency;
        attribute stereoAcceptable : Boolean = Products::RobotStereoMonoOneEyeFailed.stereoAcceptable;
        attribute motionAcceptable : Boolean = Products::RobotStereoMonoOneEyeFailed.motionAcceptable;
        attribute sizeAcceptable : Boolean = Products::RobotStereoMonoOneEyeFailed.sizeAcceptable;
        attribute itdAcceptable : Boolean = Products::RobotStereoMonoOneEyeFailed.itdAcceptable;
        attribute turnAcceptable : Boolean = Products::RobotStereoMonoOneEyeFailed.turnAcceptable;
    }
}
