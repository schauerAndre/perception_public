package Aggregates {
    doc /* Level six: two Detect and two Control aggregates. Only Detect touches
         * the physical world and owns F2P/P2F conversions. Provide aggregates
         * are absent because both chains end in data signals. No product sensor
         * multiplicity, concept selection or numeric conversion law is assigned.
         */

    item def ExposureCommand {
        doc /* Functional request for exposure; values and encoding are deferred. */
    }
    item def Exposure {
        doc /* Physical exposure setting applied to an eye or camera. */
    }
    item def Pixels {
        doc /* Physical optical pickup response before image encoding and timestamping. */
    }
    item def GainCommand {
        doc /* Functional request for acoustic gain; values and encoding are deferred. */
    }
    item def Gain {
        doc /* Physical gain setting applied to an ear or microphone. */
    }
    port def ExposureCommandPort {
        doc /* Producer-facing functional exposure request. */
        out item command : ExposureCommand;
    }
    port def ExposurePort {
        doc /* Producer-facing physical exposure interface. */
        out item exposure : Exposure;
    }
    port def PixelsPort {
        doc /* Producer-facing physical pickup interface. */
        out item pixels : Pixels;
    }
    port def GainCommandPort {
        doc /* Producer-facing functional gain request. */
        out item command : GainCommand;
    }
    port def GainPort {
        doc /* Producer-facing physical gain interface. */
        out item gain : Gain;
    }

    metadata def sensorRole {
        doc /* A Detect interaction element that needs a physical realisation. */
    }
    part def EyeSensor {
        doc /* Light-sensitive concept element behind the Detect sensor role. */
        @sensorRole;
        port lightIn : ~FormalUseCases::LightPort;
        port exposureIn : ~ExposurePort;
        port pixelsOut : PixelsPort;
    }
    part def EarSensor {
        doc /* Acoustic concept element behind the Detect sensor role. */
        @sensorRole;
        port pressureIn : ~FormalUseCases::PressurePort;
        port gainIn : ~GainPort;
        port pressureOut : FormalUseCases::PressurePort;
    }

    part def CaptureImageAgg {
        doc /* Detect aggregate: an eye/camera role receives light and exposure;
             * its physical pixel response becomes a timestamped ImageFrame.
             * eyeSensor is only a local interaction role, not a level-seven
             * concept or a selected physical implementation.
             */
        @Profile::functionAggregate;
        port lightIn : ~FormalUseCases::LightPort;
        port commandIn : ~ExposureCommandPort;
        port imageOut : Data::ImagePort;
        part f2p {
            doc /* Functional ExposureCommand to physical exposure conversion. */
            @Profile::conversion;
            port commandIn : ~ExposureCommandPort;
            port exposureOut : ExposurePort;
        }
        part eyeSensor : EyeSensor;
        part p2f {
            doc /* Physical pixels to functional ImageFrame, including acquisition timestamp. */
            @Profile::conversion;
            port pixelsIn : ~PixelsPort;
            port imageOut : Data::ImagePort;
        }
        bind eyeSensor.lightIn.light = lightIn.light;
        bind f2p.commandIn.command = commandIn.command;
        flow of Exposure from f2p.exposureOut to eyeSensor.exposureIn;
        flow of Pixels from eyeSensor.pixelsOut to p2f.pixelsIn;
        bind imageOut.image = p2f.imageOut.image;
    }

    part def EstimateDepthAgg {
        doc /* Control aggregate for EstimateDepth. Stereo fusion, when chosen
             * later, remains functional: ImageFrame in, DepthValue out, with
             * no physical conversion or Provide aggregate.
             */
        @Profile::functionAggregate;
        port imageIn : ~Data::ImagePort;
        port depthOut : Data::DepthPort;
    }

    part def CaptureSoundAgg {
        doc /* Detect aggregate: an ear/microphone role receives pressure and
             * gain; physical pressure becomes a timestamped SoundFrame.
             * earSensor is a local interaction role only. Acoustic pickup is
             * abstracted as pressure; electrical implementation is deferred.
             */
        @Profile::functionAggregate;
        port soundIn : ~FormalUseCases::PressurePort;
        port commandIn : ~GainCommandPort;
        port soundOut : Data::SoundPort;
        part f2p {
            doc /* Functional GainCommand to physical gain conversion. */
            @Profile::conversion;
            port commandIn : ~GainCommandPort;
            port gainOut : GainPort;
        }
        part earSensor : EarSensor;
        part p2f {
            doc /* Physical pressure to functional SoundFrame, including acquisition timestamp. */
            @Profile::conversion;
            port pressureIn : ~FormalUseCases::PressurePort;
            port soundOut : Data::SoundPort;
        }
        bind earSensor.pressureIn.pressure = soundIn.pressure;
        bind f2p.commandIn.command = commandIn.command;
        flow of Gain from f2p.gainOut to earSensor.gainIn;
        flow of FormalUseCases::SoundPressure from earSensor.pressureOut to p2f.pressureIn;
        bind soundOut.sound = p2f.soundOut.sound;
    }

    part def EstimateBearingAgg {
        doc /* Control aggregate for EstimateBearing; sound to bearing is purely
             * functional, without physical conversion or a Provide aggregate.
             */
        @Profile::functionAggregate;
        port soundIn : ~Data::SoundPort;
        port bearingOut : Data::BearingPort;
    }

    part def ImageLinkConversion {
        doc /* Level-six abstract P2F pickup/encoding and F2P exposure request
             * conversion between separate physical and logical link ports.
             * No conversion law or additional requirement is invented. */
        @Profile::conversion;
        port physical : LinkLibrary::Image::Physical;
        port logical : LinkLibrary::Image::Logical;
    }
    part def AudioLinkConversion {
        doc /* Level-six abstract P2F sound encoding and F2P gain conversion. */
        @Profile::conversion;
        port physical : LinkLibrary::Audio::Physical;
        port logical : LinkLibrary::Audio::Logical;
    }

    dependency imageAggregateRefines from CaptureImageAgg to EffectChain::CaptureImage;
    dependency depthAggregateRefines from EstimateDepthAgg to EffectChain::EstimateDepth;
    dependency soundAggregateRefines from CaptureSoundAgg to EffectChain::CaptureSound;
    dependency bearingAggregateRefines from EstimateBearingAgg to EffectChain::EstimateBearing;
}
