package FormalUseCases {
    doc /* Level four: one formal part per product use case. Availability is
         * behavioural only; product values and satisfaction belong to step seven.
         * Physical input types are local additions; Data remains unchanged.
         */
    private import ScalarValues::*;

    item def IncidentLight {
        doc /* Physical scene light arriving at an eye or camera; no encoding. */
    }
    item def SoundPressure {
        doc /* Physical acoustic pressure arriving at an ear or microphone. */
    }
    port def LightPort {
        doc /* Producer-facing physical light interface. */
        out item light : IncidentLight;
    }
    port def PressurePort {
        doc /* Producer-facing physical acoustic interface, distinct from SoundFrame. */
        out item pressure : SoundPressure;
    }

    state def SensorAvailability {
        doc /* Two-channel reference behaviour: Nominal means both active,
             * Degraded means one active, Lost means none active. The live count
             * is an external input, not a product assignment or verdict.
             * Startup assumes both active; recovery is explicitly modelled.
             */
        in attribute sensorsAlive : Integer;
        entry;
        then Nominal;
        state Nominal;
        state Degraded;
        state Lost;
        transition first Nominal accept when sensorsAlive == 1 then Degraded;
        transition first Nominal accept when sensorsAlive == 0 then Lost;
        transition first Degraded accept when sensorsAlive == 0 then Lost;
        transition first Degraded accept when sensorsAlive == 2 then Nominal;
        transition first Lost accept when sensorsAlive == 1 then Degraded;
        transition first Lost accept when sensorsAlive == 2 then Nominal;
    }

    part def SeeingUseCase {
        doc /* Shared vision boundary and availability; depth is optional by use case. */
        port lightIn : ~LightPort;
        port imageOut : Data::ImagePort;
        exhibit state availability : SensorAvailability;
    }
    part def HearingUseCase {
        doc /* Shared hearing boundary: soundIn carries physical pressure. */
        port soundIn : ~PressurePort;
        port soundOut : Data::SoundPort;
        exhibit state availability : SensorAvailability;
    }

    part graspObject : SeeingUseCase {
        doc /* Formal grasp boundary; degraded depth remains conditional on a later concept. */
        @Profile::fUC;
        port depthOut : Data::DepthPort;
    }
    part recogniseObject : SeeingUseCase {
        doc /* Formal recognition boundary; image only, without depth. */
        @Profile::fUC;
    }
    part orientToCallingVoice : HearingUseCase {
        doc /* Formal orientation boundary; degraded bearing needs a later concept. */
        @Profile::fUC;
        port bearingOut : Data::BearingPort;
    }
    part detectSound : HearingUseCase {
        doc /* Formal sound-detection boundary; sound signal only, without bearing. */
        @Profile::fUC;
    }

    dependency formalGrasp from graspObject to ProductUseCases::GraspObject;
    dependency formalRecognition from recogniseObject to ProductUseCases::RecogniseObject;
    dependency formalOrientation from orientToCallingVoice to ProductUseCases::OrientToCallingVoice;
    dependency formalDetection from detectSound to ProductUseCases::DetectSound;
}
