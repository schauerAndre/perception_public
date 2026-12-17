package Data {
    doc /* Shared signal types, independent of sensors and product variants.
         * Quantity types come from the tool's standard library. No values,
         * resolutions, tolerances or timing limits are assigned here.
         */

    item def ImageFrame {
        doc /* An image with its acquisition timestamp; image encoding is deferred. */
        attribute timestamp : ISQ::TimeValue;
    }
    item def SoundFrame {
        doc /* A sound observation with its acquisition timestamp; encoding is deferred. */
        attribute timestamp : ISQ::TimeValue;
    }
    item def DepthValue {
        doc /* Estimated distance to an observed object. */
        attribute distance : ISQ::LengthValue;
    }
    item def BearingValue {
        doc /* Estimated angular direction toward a sound source. */
        attribute angle : ISQ::AngularMeasureValue;
    }

    port def ImagePort {
        doc /* Producer-facing image signal; a consumer uses the conjugate port. */
        out item image : ImageFrame;
    }
    port def SoundPort {
        doc /* Producer-facing sound signal; a consumer uses the conjugate port. */
        out item sound : SoundFrame;
    }
    port def DepthPort {
        doc /* Producer-facing depth signal; a consumer uses the conjugate port. */
        out item depth : DepthValue;
    }
    port def BearingPort {
        doc /* Producer-facing bearing signal; a consumer uses the conjugate port. */
        out item bearing : BearingValue;
    }
}
