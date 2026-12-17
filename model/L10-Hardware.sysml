package Hardware {
    doc /* Level ten: abstract sensor and processing hardware using the example
         * image/audio/supply library. No real protocol or device is selected. */
    part def ImageSensorHardware :> LinkLibrary::Image::Node, LinkLibrary::Supply::Sink { @Profile::hardwareComponent; }
    part def MicrophoneHardware :> LinkLibrary::Audio::Node, LinkLibrary::Supply::Sink { @Profile::hardwareComponent; }
    part def ProcessingHardware :> LinkLibrary::Image::Node, LinkLibrary::Audio::Node, LinkLibrary::Supply::Sink {
        doc /* One node of each data kind. Conjugation reverses each item's
             * direction: frames/sound in, exposure/gain commands out. */
        @Profile::ecu;
        @Profile::hardwareComponent;
        port :>> imageLogical : ~LinkLibrary::Image::Logical;
        port :>> audioLogical : ~LinkLibrary::Audio::Logical;
        ref provides : Capabilities::PerceptionCompute;
        part depthFusion : Software::DepthFusion;
        part frameSync : Software::FrameSync;
        part bearingFusion : Software::BearingFusion;
        part soundSync : Software::SoundSync;
        flow of Data::ImageFrame from frameSync.leftFrame to depthFusion.leftFrame;
        flow of Data::ImageFrame from frameSync.rightFrame to depthFusion.rightFrame;
        flow of Data::SoundFrame from soundSync.pair to bearingFusion.sound;
    }
    dependency computeProvided from ProcessingHardware to Capabilities::PerceptionCompute;
}
