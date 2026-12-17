package StakeholderNeeds {
    doc /* Level one: qualitative needs shared by a human and a humanoid robot.
         * These are stakeholder statements, not numeric system requirements.
         */

    requirement def <'N-V1'> ReachAndGrasp {
        doc /* I can reach and grasp what I see. */
        @Profile::stakeholderNeed;
    }
    requirement def <'N-V3'> ContinueWithOneEyeFailed {
        doc /* I keep acting when one eye fails. */
        @Profile::stakeholderNeed;
    }
    requirement def <'N-H1'> OrientToSound {
        doc /* I notice where a sound comes from and turn to it. */
        @Profile::stakeholderNeed;
    }
    requirement def <'N-H3'> ContinueWithOneEarFailed {
        doc /* I keep orienting when one ear fails. */
        @Profile::stakeholderNeed;
    }
}
