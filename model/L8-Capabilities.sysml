package Capabilities {
    doc /* Level eight: capabilities requested by the five concepts. These are
         * contracts of intent, without software components, ECU instances,
         * physical implementations, allocations or performance evidence.
         */

    part def PerceptionCompute {
        doc /* Hardware capability to acquire timestamped sensor data and run
             * the requested depth or bearing computation. No processor or
             * throughput value is selected at this level.
             */
        @Profile::hwCapability;
    }
    action def RectifyMatch {
        doc /* Rectify+Match: rectify two synchronised images and match disparity
             * using a known baseline, then fuse them to estimate stereo depth.
             * The later software must provide frame synchronisation.
             */
        @Profile::swCapability;
    }
    action def Parallax {
        doc /* Track image displacement over a known head-motion sweep and
             * estimate depth from temporal parallax with the sweep latency.
             */
        @Profile::swCapability;
    }
    action def SizeRatio {
        doc /* Estimate coarse depth from apparent image size and an object-size
             * prior, retaining the relative uncertainty of that prior.
             */
        @Profile::swCapability;
    }
    action def ItdEstimate {
        doc /* Estimate interaural time difference from two time-resolved sound
             * streams and convert it to bearing using the known ear distance.
             */
        @Profile::swCapability;
    }
    action def AmplitudeSweep {
        doc /* Compare sound amplitude during head rotation with one ear and
             * estimate bearing; the head motion and its latency are required.
             */
        @Profile::swCapability;
    }

    dependency stereoNeedsCompute from Concepts::StereoDepth to PerceptionCompute;
    dependency stereoNeedsRectifyMatch from Concepts::StereoDepth to RectifyMatch;
    dependency motionNeedsCompute from Concepts::MotionDepth to PerceptionCompute;
    dependency motionNeedsParallax from Concepts::MotionDepth to Parallax;
    dependency sizeNeedsCompute from Concepts::KnownSizeDepth to PerceptionCompute;
    dependency sizeNeedsSizeRatio from Concepts::KnownSizeDepth to SizeRatio;
    dependency itdNeedsCompute from Concepts::ItdBearing to PerceptionCompute;
    dependency itdNeedsItdEstimate from Concepts::ItdBearing to ItdEstimate;
    dependency turnNeedsCompute from Concepts::HeadTurnBearing to PerceptionCompute;
    dependency turnNeedsAmplitudeSweep from Concepts::HeadTurnBearing to AmplitudeSweep;
}
