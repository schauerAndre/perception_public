package ProductUseCases {
    private import Needs::*;
    doc /* Use cases; each addresses one need. */
    use case def GraspObject { doc /* Reach out and grasp an object. */ }
    use case def DetectSound { doc /* Detect where a sound comes from. */ }

    dependency graspAddressesReach from GraspObject to Needs::ReachAndGrasp;
    dependency detectAddressesSound from DetectSound to Needs::OrientToSound;
}
