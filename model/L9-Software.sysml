package Software {
    doc /* Level nine: four component contracts. DepthFusion groups the three
         * depth algorithms; BearingFusion groups the two bearing algorithms.
         * Feature selection and PLEML FB annotations await steps two and seven.
         * These contracts do not implement scheduling or executable fusion.
         */

    part def FrameSync {
        @PLEML::FB { featureName = "depthByStereo"; featureModel = "PerceptionFM"; }
        doc /* Pair two image frames on a common acquisition clock, retaining
             * their timestamps. Exact simultaneity is required by DepthFusion;
             * no undocumented tolerance or timestamp correction is assumed.
             */
        @Profile::swc;
        in item leftInput : Data::ImageFrame;
        in item rightInput : Data::ImageFrame;
        out item leftFrame : Data::ImageFrame = leftInput;
        out item rightFrame : Data::ImageFrame = rightInput;
    }
    part def DepthFusion {
        @PLEML::FB { featureName = "depthByKnownSize"; featureModel = "PerceptionFM"; }
        @PLEML::FB { featureName = "depthByMotion"; featureModel = "PerceptionFM"; }
        @PLEML::FB { featureName = "depthByStereo"; featureModel = "PerceptionFM"; }
        doc /* Provides Rectify+Match for depthByStereo, Parallax for
             * depthByMotion and SizeRatio for depthByKnownSize. Only the stereo
             * path needs the simultaneous pair; mono paths use their own inputs.
             */
        @Profile::swc;
        in item leftFrame : Data::ImageFrame;
        in item rightFrame : Data::ImageFrame;
        in item monoFrame : Data::ImageFrame;
        out item depth : Data::DepthValue;
        perform action rectifyMatch : Capabilities::RectifyMatch;
        perform action parallax : Capabilities::Parallax;
        perform action sizeRatio : Capabilities::SizeRatio;
        requirement def SimultaneousImages {
            doc /* Stereo fusion accepts two frames acquired at the same time.
                 * This is a software input contract, with no satisfy or evidence.
                 */
            subject frames : DepthFusion;
            require constraint { frames.leftFrame.timestamp == frames.rightFrame.timestamp }
        }
    }
    part def SoundSync {
        @PLEML::FB { featureName = "directionByItd"; featureModel = "PerceptionFM"; }
        doc /* Align two acoustic observation windows on a common clock while
             * preserving the arrival-time difference used by ItdEstimate.
             * Equal sound-arrival timestamps would erase the measured ITD.
             */
        @Profile::swc;
        in item leftFrame : Data::SoundFrame;
        in item rightFrame : Data::SoundFrame;
        out item pair[2] : Data::SoundFrame;
    }
    part def BearingFusion {
        @PLEML::FB { featureName = "directionByHeadTurn"; featureModel = "PerceptionFM"; }
        @PLEML::FB { featureName = "directionByItd"; featureModel = "PerceptionFM"; }
        doc /* Provides ItdEstimate for directionByItd using SoundSync windows,
             * and AmplitudeSweep for directionByHeadTurn using one sound path.
             */
        @Profile::swc;
        perform action itdEstimate : Capabilities::ItdEstimate;
        perform action amplitudeSweep : Capabilities::AmplitudeSweep;
        in item sound[1..2] : Data::SoundFrame;
        out item bearing : Data::BearingValue;
    }

    dependency stereoSynchronisation from DepthFusion to FrameSync;
    dependency acousticSynchronisation from BearingFusion to SoundSync;
    dependency stereoFeatureMirror from DepthFusion to SystemRequirements::Perception::depthByStereo;
    dependency motionFeatureMirror from DepthFusion to SystemRequirements::Perception::depthByMotion;
    dependency sizeFeatureMirror from DepthFusion to SystemRequirements::Perception::depthByKnownSize;
    dependency frameSyncFeatureMirror from FrameSync to SystemRequirements::Perception::depthByStereo;
    dependency itdFeatureMirror from BearingFusion to SystemRequirements::Perception::directionByItd;
    dependency turnFeatureMirror from BearingFusion to SystemRequirements::Perception::directionByHeadTurn;
    dependency soundSyncFeatureMirror from SoundSync to SystemRequirements::Perception::directionByItd;
}
