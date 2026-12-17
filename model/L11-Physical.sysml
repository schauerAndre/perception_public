package Physical {
    private import ScalarValues::*;
    doc /* Level eleven: an unconfigured head and sensor module definitions.
         * Ordinary specialisation keeps biological modules abstract; the example
         * hardware links are integration surrogates. Native variant selection is
         * isolated in finding F-step6-2; no product or failure mode is selected.
         */
    enum def Resolution { high; low; }
    part def OpticalSpecification {
        @PLEML::FB { featureName = "resolution"; featureModel = "PerceptionFM"; }
        doc /* Shared optical specification of the installed eye/camera modules.
             * High/low are alternatives without invented pixel counts or an
             * unsupported mapping to disparity error. All values are illustrative.
             */
        attribute resolution : Resolution;
        attribute focal : ISQ::LengthValue default 4 [SI::mm]
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute dispErr : ISQ::LengthValue default 0.001 [SI::mm]
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
    }
    part def AcousticSpecification {
        doc /* Common sampling-time resolution of the installed ear/mic modules. */
        attribute timeResolution : ISQ::TimeValue default 0.00001 [SI::s]
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
    }
    part def EyeModule {
        @PLEML::FB { featureName = "vision"; featureModel = "PerceptionFM"; }
        doc /* Physical eye or base camera module behind CaptureImageAgg.eyeSensor.
             * realises is a typed reference to that role's concept element;
             * it is not a second contained sensor or a claim of test evidence.
             */
        @Profile::physicalComponent;
        ref realises : Aggregates::EyeSensor;
        ref specification : OpticalSpecification;
        doc /* Hardware is an abstract integration surrogate even in Human;
             * the illustrative electrical settings are not biological claims.
             * One image connection per eye occurrence, including a mono head. */
        part sensor : Hardware::ImageSensorHardware;
        ref processing : Hardware::ProcessingHardware;
        ref source : LinkLibrary::Supply::Source;
        interface : LinkLibrary::Image::Link connect sensor.imageLink to processing.imageLink;
        interface : LinkLibrary::Supply::Link connect source.supply to sensor.supply;
    }
    part def CameraModule :> EyeModule {
        @PLEML::FB { featureName = "vision"; featureModel = "PerceptionFM"; }
        @Profile::physicalComponent;
        doc /* Electronic specialisation of the abstract eye module. Interface
             * roles and level-six conversion replace the old mixed pins/bus. */
    }
    part def EarModule {
        @PLEML::FB { featureName = "hearing"; featureModel = "PerceptionFM"; }
        doc /* Physical ear or base microphone behind CaptureSoundAgg.earSensor. */
        @Profile::physicalComponent;
        ref realises : Aggregates::EarSensor;
        ref specification : AcousticSpecification;
        part microphone : Hardware::MicrophoneHardware;
        ref processing : Hardware::ProcessingHardware;
        ref source : LinkLibrary::Supply::Source;
        interface : LinkLibrary::Audio::Link connect microphone.audioLink to processing.audioLink;
        interface : LinkLibrary::Supply::Link connect source.supply to microphone.supply;
    }
    part def MicrophoneModule :> EarModule {
        @PLEML::FB { featureName = "hearing"; featureModel = "PerceptionFM"; }
        @Profile::physicalComponent;
        doc /* Electronic specialisation retaining the abstract audio link. */
    }
    part def HeadFrame {
        @PLEML::FB { featureName = "perception"; featureModel = "PerceptionFM"; }
        doc /* Carries one or two eyes/cameras and one or two ears/microphones.
             * Counts are stated, never inferred with size(). Baseline is the
             * distance between the two eye.realises sensor locations; earDistance
             * is the corresponding ear.realises spacing. With a single sensor
             * its pair spacing may remain unbound. No geometry solver is implied.
             * The specification parts are shared by all modules of each sense.
             */
        @Profile::physicalComponent;
        attribute eyeCount : Integer
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute earCount : Integer
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute baseline : ISQ::LengthValue
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        attribute earDistance : ISQ::LengthValue
            { @SystemRequirements::Origin { kind = SystemRequirements::OriginKind::assumed; } }
        part optics : OpticalSpecification;
        part acoustics : AcousticSpecification;
        part processing : Hardware::ProcessingHardware;
        part source : LinkLibrary::Supply::Source;
        interface : LinkLibrary::Supply::Link connect source.supply to processing.supply;
        part eye[1..2] : EyeModule {
            ref :>> specification = optics;
            ref :>> processing = HeadFrame::processing;
            ref :>> source = HeadFrame::source;
        }
        part ear[1..2] : EarModule {
            ref :>> specification = acoustics;
            ref :>> processing = HeadFrame::processing;
            ref :>> source = HeadFrame::source;
        }
        constraint allowedCounts {
            (eyeCount == 1 or eyeCount == 2) and (earCount == 1 or earCount == 2)
        }
        constraint pairedGeometry {
            (eyeCount == 2 implies baseline > 0 [SI::m]) and
            (earCount == 2 implies earDistance > 0 [SI::m])
        }
    }
}
