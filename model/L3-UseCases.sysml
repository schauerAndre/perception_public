package ProductUseCases {
    doc /* Level three: externally meaningful product behaviours, each expressed
         * as a sequence of action usages typed by action definitions.
         * The sequences describe intent without selecting a sensing concept.
         * Failure-continuity needs are traced here; their modes, conditions and
         * evidence belong to later steps and are not established by these traces.
         */

    action def NoticeObject {
        doc /* Notice an object in the visible scene. */
    }
    action def JudgeReach {
        doc /* Judge whether the observed object is within reach. */
    }
    action def GraspTarget {
        doc /* Reach for and grasp the observed object. */
    }
    action def RecogniseTarget {
        doc /* Recognise the observed object without needing depth. */
    }
    action def NoticeSound {
        doc /* Notice an external sound, including a calling voice. */
    }
    action def LocateSound {
        doc /* Determine the direction toward the calling voice. */
    }
    action def TurnTowardSound {
        doc /* Turn toward the calling voice. */
    }
    action def ListenForSound {
        doc /* Attend to the surrounding sounds without requiring direction. */
    }

    use case def <'UC-GRASP'> GraspObject {
        @PLEML::FB { featureName = "graspObject"; featureModel = "PerceptionFM"; }
        doc /* Grasp a visible object within reach, in the object and scene-light
             * context. Continued action after an eye failure is a stakeholder
             * intent whose feasibility remains to be judged in later steps.
             */
        @Profile::productUseCase;
        first start;
        then action notice : NoticeObject;
        then action judgeReach : JudgeReach;
        then action grasp : GraspTarget;
        then done;
    }
    use case def <'UC-RECOGNISE'> RecogniseObject {
        @PLEML::FB { featureName = "vision"; featureModel = "PerceptionFM"; }
        doc /* Recognise an object in the visible scene; depth is not needed. */
        @Profile::productUseCase;
        first start;
        then action notice : NoticeObject;
        then action recognise : RecogniseTarget;
        then done;
    }
    use case def <'UC-ORIENT'> OrientToCallingVoice {
        @PLEML::FB { featureName = "orientToSound"; featureModel = "PerceptionFM"; }
        doc /* Notice the operator's calling voice through the room acoustics
             * and turn toward its source. Continued orientation after an ear
             * failure remains an intent for later assessment.
             */
        @Profile::productUseCase;
        first start;
        then action notice : NoticeSound;
        then action locate : LocateSound;
        then action turn : TurnTowardSound;
        then done;
    }
    use case def <'UC-DETECT-SOUND'> DetectSound {
        @PLEML::FB { featureName = "hearing"; featureModel = "PerceptionFM"; }
        doc /* Notice a sound from the external source; direction is not needed. */
        @Profile::productUseCase;
        first start;
        then action listen : ListenForSound;
        then action notice : NoticeSound;
        then done;
    }

    dependency graspAddressesReach
        from GraspObject to StakeholderNeeds::ReachAndGrasp;
    dependency graspAddressesEyeFailure
        from GraspObject to StakeholderNeeds::ContinueWithOneEyeFailed;
    dependency recognitionAddressesReach
        from RecogniseObject to StakeholderNeeds::ReachAndGrasp;
    dependency orientationAddressesSound
        from OrientToCallingVoice to StakeholderNeeds::OrientToSound;
    dependency orientationAddressesEarFailure
        from OrientToCallingVoice to StakeholderNeeds::ContinueWithOneEarFailed;
    dependency detectionAddressesSound
        from DetectSound to StakeholderNeeds::OrientToSound;
}
