package Needs {
    doc /* Stakeholder needs of a human: qualitative, no numbers. */
    metadata def stakeholderNeed;

    requirement def <'N-1'> ReachAndGrasp {
        doc /* I can reach and grasp what I see. */
        @stakeholderNeed;
    }
    requirement def <'N-2'> OrientToSound {
        doc /* I notice where a sound comes from and turn to it. */
        @stakeholderNeed;
    }
    requirement def <'N-3'> ContinueWithOneEyeFailed {
        doc /* I keep acting when one eye fails. */
        @stakeholderNeed;
    }
}
