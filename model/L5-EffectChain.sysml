package EffectChain {
    doc /* Level five: four sub-functions specialise existing level-three action
         * definitions. Chains carry typed items; no sensing concept is selected.
         */

    action def CaptureImage :> ProductUseCases::NoticeObject {
        doc /* Refine noticing an object into capture of a timestamped image. */
        @Profile::subFunction;
        in item light : FormalUseCases::IncidentLight;
        out item image : Data::ImageFrame;
    }
    action def EstimateDepth :> ProductUseCases::JudgeReach {
        doc /* Refine reach judgment with a depth signal. Fusion is purely
             * functional; stereo, motion and known-size choices are deferred.
             */
        @Profile::subFunction;
        in item image : Data::ImageFrame;
        out item depth : Data::DepthValue;
    }
    action def CaptureSound :> ProductUseCases::NoticeSound {
        doc /* Refine noticing sound into capture of a timestamped sound signal. */
        @Profile::subFunction;
        in item pressure : FormalUseCases::SoundPressure;
        out item sound : Data::SoundFrame;
    }
    action def EstimateBearing :> ProductUseCases::LocateSound {
        doc /* Refine locating a sound with a purely functional bearing estimate. */
        @Profile::subFunction;
        in item sound : Data::SoundFrame;
        out item bearing : Data::BearingValue;
    }

    action def SeeingChain {
        doc /* CaptureImage followed by EstimateDepth, exposing image and depth. */
        in item light : FormalUseCases::IncidentLight;
        out item image : Data::ImageFrame;
        out item depth : Data::DepthValue;
        first start;
        then action capture : CaptureImage;
        then action estimate : EstimateDepth;
        then done;
        bind capture.light = light;
        flow of Data::ImageFrame from capture.image to estimate.image;
        bind image = capture.image;
        bind depth = estimate.depth;
    }
    action def HearingChain {
        doc /* CaptureSound followed by EstimateBearing, exposing sound and bearing. */
        in item pressure : FormalUseCases::SoundPressure;
        out item sound : Data::SoundFrame;
        out item bearing : Data::BearingValue;
        first start;
        then action capture : CaptureSound;
        then action estimate : EstimateBearing;
        then done;
        bind capture.pressure = pressure;
        flow of Data::SoundFrame from capture.sound to estimate.sound;
        bind sound = capture.sound;
        bind bearing = estimate.bearing;
    }

    dependency seeingRefinesGrasp from SeeingChain to FormalUseCases::graspObject;
    dependency captureRefinesRecognition from CaptureImage to FormalUseCases::recogniseObject;
    dependency hearingRefinesOrientation from HearingChain to FormalUseCases::orientToCallingVoice;
    dependency captureRefinesDetection from CaptureSound to FormalUseCases::detectSound;
}
