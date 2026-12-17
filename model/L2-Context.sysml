package Context {
    doc /* Level two: external participants for seeing and hearing. No internal
         * product structure, sensors or numerical environment values are defined.
         */

    part def Surroundings {
        doc /* The external context of the perceiving human or humanoid robot. */
        @Profile::context;

        part object {
            doc /* An object that can be recognised or grasped within reach. */
            @Profile::context;
        }
        part sceneLight {
            doc /* Ambient or incident light that makes the object visible. */
            @Profile::context;
        }
        part operator {
            doc /* A person who requests interaction with the object or calls for attention. */
            @Profile::context;
        }
        part soundSource {
            doc /* An external source of sound, including an operator's calling voice. */
            @Profile::context;
        }
        part roomAcoustics {
            doc /* The surrounding acoustic environment through which sound arrives. */
            @Profile::context;
        }
    }
}
