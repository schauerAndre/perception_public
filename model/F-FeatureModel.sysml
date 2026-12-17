package PerceptionFeatures {
    private import PLEML::*;
    @PLEML::FB about Physical::HeadFrame::eyeCount { featureName = "secondEye"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::HeadFrame::earCount { featureName = "secondEar"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::HeadFrame::baseline { featureName = "depthByStereo"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::HeadFrame::earDistance { featureName = "directionByItd"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::HeadFrame::eye { featureName = "vision"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::HeadFrame::ear { featureName = "hearing"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::Resolution::high { featureName = "resolutionHigh"; featureModel = "PerceptionFM"; }
    @PLEML::FB about Physical::Resolution::low { featureName = "resolutionLow"; featureModel = "PerceptionFM"; }
    doc /* Step two. The PLEML tree and configurations govern selection.
         * Product Boolean attributes mirror these selections; MirrorProjection
         * compares the two directly for T-FEATURE-MIRROR-AGREEMENT.
         * Failure configurations retain installed features and demanded use cases;
         * live-sensor contracts, not feature deselection, determine degradation.
         */
    #featureModel occurrence PerceptionFM :> featureModels {
        doc /* Governing variability source; numbers remain on physical products. */
        #featureTree occurrence perception :> featureTrees {
            doc /* Mandatory vision, hearing and customer demand branches. */
            :>> name default "perception";
            #feature occurrence vision[1] {
                doc /* Mandatory vision branch. */
                :>> name = "vision";
                #feature occurrence resolution[1] {
                    doc /* Common general feature for the two resolution alternatives. */
                    :>> name default "resolution";
                }
                #feature occurrence secondEye[0..1] default null {
                    doc /* Optional secondEye selection; unset means absent. */
                    :>> name = "secondEye";
                }
                #feature occurrence depthByStereo[0..1] default null {
                    doc /* Optional depthByStereo selection; unset means absent. */
                    :>> name = "depthByStereo";
                    assert constraint :>> requiresFeatures {
                        in occurrence constrainedFeatures = new FeatureOperand(that, secondEye);
                    }
                }
                #feature occurrence depthByMotion[0..1] default null {
                    doc /* Optional depthByMotion selection; unset means absent. */
                    :>> name = "depthByMotion";
                }
                #feature occurrence depthByKnownSize[0..1] default null {
                    doc /* Optional depthByKnownSize selection; unset means absent. */
                    :>> name = "depthByKnownSize";
                }
                #feature occurrence resolutionHigh[0..1] :> resolution default null {
                    doc /* Optional resolutionHigh selection; unset means absent. */
                    :>> name = "resolutionHigh";
                    assert constraint :>> xorFeatures {
                        in occurrence constrainedFeatures = new FeatureOperand(that, resolutionLow);
                    }
                }
                #feature occurrence resolutionLow[0..1] :> resolution default null {
                    doc /* Optional resolutionLow selection; unset means absent. */
                    :>> name = "resolutionLow";
                }
            }
            #feature occurrence hearing[1] {
                doc /* Mandatory hearing branch. */
                :>> name = "hearing";
                #feature occurrence secondEar[0..1] default null {
                    doc /* Optional secondEar selection; unset means absent. */
                    :>> name = "secondEar";
                }
                #feature occurrence directionByItd[0..1] default null {
                    doc /* Optional directionByItd selection; unset means absent. */
                    :>> name = "directionByItd";
                    assert constraint :>> requiresFeatures {
                        in occurrence constrainedFeatures = new FeatureOperand(that, secondEar);
                    }
                }
                #feature occurrence directionByHeadTurn[0..1] default null {
                    doc /* Optional directionByHeadTurn selection; unset means absent. */
                    :>> name = "directionByHeadTurn";
                }
            }
            #feature occurrence useCases[1] {
                doc /* Mandatory useCases branch. */
                :>> name = "useCases";
                #feature occurrence graspObject[0..1] default null {
                    doc /* Optional graspObject selection; unset means absent. */
                    :>> name = "graspObject";
                    assert constraint :>> impliesFeatures {
                        doc /* Demanding this use case implies its mandatory sensing branch.
                             * The selected-concept OR remains a SYS.2 requirement. */
                        in occurrence constrainedFeatures = new FeatureOperand(that, vision);
                    }
                }
                #feature occurrence orientToSound[0..1] default null {
                    doc /* Optional orientToSound selection; unset means absent. */
                    :>> name = "orientToSound";
                    assert constraint :>> impliesFeatures {
                        doc /* Demanding this use case implies its mandatory sensing branch.
                             * The selected-concept OR remains a SYS.2 requirement. */
                        in occurrence constrainedFeatures = new FeatureOperand(that, hearing);
                    }
                }
            }
        }
        #featureConfiguration occurrence Human :> perception, featureConfigurations {
            doc /* Selection for Products::Human; independent of live counts. */
            :>> name = "Human";
            #feature occurrence :>> vision[1] {
                #feature occurrence :>> secondEye[1];
                #feature occurrence :>> depthByStereo[1];
                #feature occurrence :>> depthByMotion[1];
                #feature occurrence :>> resolutionHigh[1];
            }
            #feature occurrence :>> hearing[1] {
                #feature occurrence :>> secondEar[1];
                #feature occurrence :>> directionByItd[1];
                #feature occurrence :>> directionByHeadTurn[1];
            }
            #feature occurrence :>> useCases[1] {
                #feature occurrence :>> graspObject[1];
                #feature occurrence :>> orientToSound[1];
            }
        }
        #featureConfiguration occurrence RobotMonoCam :> perception, featureConfigurations {
            doc /* Selection for Products::RobotMonoCam; independent of live counts. */
            :>> name = "RobotMonoCam";
            #feature occurrence :>> vision[1] {
                #feature occurrence :>> depthByMotion[1];
                #feature occurrence :>> depthByKnownSize[1];
                #feature occurrence :>> resolutionLow[1];
            }
            #feature occurrence :>> hearing[1] {
                #feature occurrence :>> secondEar[1];
                #feature occurrence :>> directionByItd[1];
            }
            #feature occurrence :>> useCases[1] {
                #feature occurrence :>> graspObject[1];
                #feature occurrence :>> orientToSound[1];
            }
        }
        #featureConfiguration occurrence RobotStereoMono :> perception, featureConfigurations {
            doc /* Selection for Products::RobotStereoMono; independent of live counts. */
            :>> name = "RobotStereoMono";
            #feature occurrence :>> vision[1] {
                #feature occurrence :>> secondEye[1];
                #feature occurrence :>> depthByStereo[1];
                #feature occurrence :>> resolutionHigh[1];
            }
            #feature occurrence :>> hearing[1] {
                #feature occurrence :>> directionByHeadTurn[1];
            }
            #feature occurrence :>> useCases[1] {
                #feature occurrence :>> graspObject[1];
                #feature occurrence :>> orientToSound[1];
            }
        }
        #featureConfiguration occurrence HumanOneEyeFailed :> perception, featureConfigurations {
            doc /* Selection for Products::HumanOneEyeFailed; independent of live counts. */
            :>> name = "HumanOneEyeFailed";
            #feature occurrence :>> vision[1] {
                #feature occurrence :>> secondEye[1];
                #feature occurrence :>> depthByStereo[1];
                #feature occurrence :>> depthByMotion[1];
                #feature occurrence :>> resolutionHigh[1];
            }
            #feature occurrence :>> hearing[1] {
                #feature occurrence :>> secondEar[1];
                #feature occurrence :>> directionByItd[1];
                #feature occurrence :>> directionByHeadTurn[1];
            }
            #feature occurrence :>> useCases[1] {
                #feature occurrence :>> graspObject[1];
                #feature occurrence :>> orientToSound[1];
            }
        }
        #featureConfiguration occurrence HumanOneEarFailed :> perception, featureConfigurations {
            doc /* Selection for Products::HumanOneEarFailed; independent of live counts. */
            :>> name = "HumanOneEarFailed";
            #feature occurrence :>> vision[1] {
                #feature occurrence :>> secondEye[1];
                #feature occurrence :>> depthByStereo[1];
                #feature occurrence :>> depthByMotion[1];
                #feature occurrence :>> resolutionHigh[1];
            }
            #feature occurrence :>> hearing[1] {
                #feature occurrence :>> secondEar[1];
                #feature occurrence :>> directionByItd[1];
                #feature occurrence :>> directionByHeadTurn[1];
            }
            #feature occurrence :>> useCases[1] {
                #feature occurrence :>> graspObject[1];
                #feature occurrence :>> orientToSound[1];
            }
        }
        #featureConfiguration occurrence RobotStereoMonoOneEyeFailed :> perception, featureConfigurations {
            doc /* Selection for Products::RobotStereoMonoOneEyeFailed; independent of live counts. */
            :>> name = "RobotStereoMonoOneEyeFailed";
            #feature occurrence :>> vision[1] {
                #feature occurrence :>> secondEye[1];
                #feature occurrence :>> depthByStereo[1];
                #feature occurrence :>> resolutionHigh[1];
            }
            #feature occurrence :>> hearing[1] {
                #feature occurrence :>> directionByHeadTurn[1];
            }
            #feature occurrence :>> useCases[1] {
                #feature occurrence :>> graspObject[1];
                #feature occurrence :>> orientToSound[1];
            }
        }
    }
    metadata def mirrorProjection {
        doc /* One explicit product/configuration consistency witness per product. */
    }
    part def MirrorProjection {
        doc /* A read-only Boolean comparison, judged by the step-two rule. */
        attribute agrees : ScalarValues::Boolean;
    }
    part Human : MirrorProjection {
        @mirrorProjection;
        doc /* Products::Human mirrors PerceptionFM.Human; no copied selections. */
        :>> agrees =
            (Products::Human.secondEye == (PerceptionFM.Human.vision.secondEye != null)) and
            (Products::Human.depthByStereo == (PerceptionFM.Human.vision.depthByStereo != null)) and
            (Products::Human.depthByMotion == (PerceptionFM.Human.vision.depthByMotion != null)) and
            (Products::Human.depthByKnownSize == (PerceptionFM.Human.vision.depthByKnownSize != null)) and
            (Products::Human.resolutionHigh == (PerceptionFM.Human.vision.resolutionHigh != null)) and
            (Products::Human.resolutionLow == (PerceptionFM.Human.vision.resolutionLow != null)) and
            (Products::Human.secondEar == (PerceptionFM.Human.hearing.secondEar != null)) and
            (Products::Human.directionByItd == (PerceptionFM.Human.hearing.directionByItd != null)) and
            (Products::Human.directionByHeadTurn == (PerceptionFM.Human.hearing.directionByHeadTurn != null)) and
            (Products::Human.graspObject == (PerceptionFM.Human.useCases.graspObject != null)) and
            (Products::Human.orientToSound == (PerceptionFM.Human.useCases.orientToSound != null));
    }
    part RobotMonoCam : MirrorProjection {
        @mirrorProjection;
        doc /* Products::RobotMonoCam mirrors PerceptionFM.RobotMonoCam; no copied selections. */
        :>> agrees =
            (Products::RobotMonoCam.secondEye == (PerceptionFM.RobotMonoCam.vision.secondEye != null)) and
            (Products::RobotMonoCam.depthByStereo == (PerceptionFM.RobotMonoCam.vision.depthByStereo != null)) and
            (Products::RobotMonoCam.depthByMotion == (PerceptionFM.RobotMonoCam.vision.depthByMotion != null)) and
            (Products::RobotMonoCam.depthByKnownSize == (PerceptionFM.RobotMonoCam.vision.depthByKnownSize != null)) and
            (Products::RobotMonoCam.resolutionHigh == (PerceptionFM.RobotMonoCam.vision.resolutionHigh != null)) and
            (Products::RobotMonoCam.resolutionLow == (PerceptionFM.RobotMonoCam.vision.resolutionLow != null)) and
            (Products::RobotMonoCam.secondEar == (PerceptionFM.RobotMonoCam.hearing.secondEar != null)) and
            (Products::RobotMonoCam.directionByItd == (PerceptionFM.RobotMonoCam.hearing.directionByItd != null)) and
            (Products::RobotMonoCam.directionByHeadTurn == (PerceptionFM.RobotMonoCam.hearing.directionByHeadTurn != null)) and
            (Products::RobotMonoCam.graspObject == (PerceptionFM.RobotMonoCam.useCases.graspObject != null)) and
            (Products::RobotMonoCam.orientToSound == (PerceptionFM.RobotMonoCam.useCases.orientToSound != null));
    }
    part RobotStereoMono : MirrorProjection {
        @mirrorProjection;
        doc /* Products::RobotStereoMono mirrors PerceptionFM.RobotStereoMono; no copied selections. */
        :>> agrees =
            (Products::RobotStereoMono.secondEye == (PerceptionFM.RobotStereoMono.vision.secondEye != null)) and
            (Products::RobotStereoMono.depthByStereo == (PerceptionFM.RobotStereoMono.vision.depthByStereo != null)) and
            (Products::RobotStereoMono.depthByMotion == (PerceptionFM.RobotStereoMono.vision.depthByMotion != null)) and
            (Products::RobotStereoMono.depthByKnownSize == (PerceptionFM.RobotStereoMono.vision.depthByKnownSize != null)) and
            (Products::RobotStereoMono.resolutionHigh == (PerceptionFM.RobotStereoMono.vision.resolutionHigh != null)) and
            (Products::RobotStereoMono.resolutionLow == (PerceptionFM.RobotStereoMono.vision.resolutionLow != null)) and
            (Products::RobotStereoMono.secondEar == (PerceptionFM.RobotStereoMono.hearing.secondEar != null)) and
            (Products::RobotStereoMono.directionByItd == (PerceptionFM.RobotStereoMono.hearing.directionByItd != null)) and
            (Products::RobotStereoMono.directionByHeadTurn == (PerceptionFM.RobotStereoMono.hearing.directionByHeadTurn != null)) and
            (Products::RobotStereoMono.graspObject == (PerceptionFM.RobotStereoMono.useCases.graspObject != null)) and
            (Products::RobotStereoMono.orientToSound == (PerceptionFM.RobotStereoMono.useCases.orientToSound != null));
    }
    part HumanOneEyeFailed : MirrorProjection {
        @mirrorProjection;
        doc /* Products::HumanOneEyeFailed mirrors PerceptionFM.HumanOneEyeFailed; no copied selections. */
        :>> agrees =
            (Products::HumanOneEyeFailed.secondEye == (PerceptionFM.HumanOneEyeFailed.vision.secondEye != null)) and
            (Products::HumanOneEyeFailed.depthByStereo == (PerceptionFM.HumanOneEyeFailed.vision.depthByStereo != null)) and
            (Products::HumanOneEyeFailed.depthByMotion == (PerceptionFM.HumanOneEyeFailed.vision.depthByMotion != null)) and
            (Products::HumanOneEyeFailed.depthByKnownSize == (PerceptionFM.HumanOneEyeFailed.vision.depthByKnownSize != null)) and
            (Products::HumanOneEyeFailed.resolutionHigh == (PerceptionFM.HumanOneEyeFailed.vision.resolutionHigh != null)) and
            (Products::HumanOneEyeFailed.resolutionLow == (PerceptionFM.HumanOneEyeFailed.vision.resolutionLow != null)) and
            (Products::HumanOneEyeFailed.secondEar == (PerceptionFM.HumanOneEyeFailed.hearing.secondEar != null)) and
            (Products::HumanOneEyeFailed.directionByItd == (PerceptionFM.HumanOneEyeFailed.hearing.directionByItd != null)) and
            (Products::HumanOneEyeFailed.directionByHeadTurn == (PerceptionFM.HumanOneEyeFailed.hearing.directionByHeadTurn != null)) and
            (Products::HumanOneEyeFailed.graspObject == (PerceptionFM.HumanOneEyeFailed.useCases.graspObject != null)) and
            (Products::HumanOneEyeFailed.orientToSound == (PerceptionFM.HumanOneEyeFailed.useCases.orientToSound != null));
    }
    part HumanOneEarFailed : MirrorProjection {
        @mirrorProjection;
        doc /* Products::HumanOneEarFailed mirrors PerceptionFM.HumanOneEarFailed; no copied selections. */
        :>> agrees =
            (Products::HumanOneEarFailed.secondEye == (PerceptionFM.HumanOneEarFailed.vision.secondEye != null)) and
            (Products::HumanOneEarFailed.depthByStereo == (PerceptionFM.HumanOneEarFailed.vision.depthByStereo != null)) and
            (Products::HumanOneEarFailed.depthByMotion == (PerceptionFM.HumanOneEarFailed.vision.depthByMotion != null)) and
            (Products::HumanOneEarFailed.depthByKnownSize == (PerceptionFM.HumanOneEarFailed.vision.depthByKnownSize != null)) and
            (Products::HumanOneEarFailed.resolutionHigh == (PerceptionFM.HumanOneEarFailed.vision.resolutionHigh != null)) and
            (Products::HumanOneEarFailed.resolutionLow == (PerceptionFM.HumanOneEarFailed.vision.resolutionLow != null)) and
            (Products::HumanOneEarFailed.secondEar == (PerceptionFM.HumanOneEarFailed.hearing.secondEar != null)) and
            (Products::HumanOneEarFailed.directionByItd == (PerceptionFM.HumanOneEarFailed.hearing.directionByItd != null)) and
            (Products::HumanOneEarFailed.directionByHeadTurn == (PerceptionFM.HumanOneEarFailed.hearing.directionByHeadTurn != null)) and
            (Products::HumanOneEarFailed.graspObject == (PerceptionFM.HumanOneEarFailed.useCases.graspObject != null)) and
            (Products::HumanOneEarFailed.orientToSound == (PerceptionFM.HumanOneEarFailed.useCases.orientToSound != null));
    }
    part RobotStereoMonoOneEyeFailed : MirrorProjection {
        @mirrorProjection;
        doc /* Products::RobotStereoMonoOneEyeFailed mirrors PerceptionFM.RobotStereoMonoOneEyeFailed; no copied selections. */
        :>> agrees =
            (Products::RobotStereoMonoOneEyeFailed.secondEye == (PerceptionFM.RobotStereoMonoOneEyeFailed.vision.secondEye != null)) and
            (Products::RobotStereoMonoOneEyeFailed.depthByStereo == (PerceptionFM.RobotStereoMonoOneEyeFailed.vision.depthByStereo != null)) and
            (Products::RobotStereoMonoOneEyeFailed.depthByMotion == (PerceptionFM.RobotStereoMonoOneEyeFailed.vision.depthByMotion != null)) and
            (Products::RobotStereoMonoOneEyeFailed.depthByKnownSize == (PerceptionFM.RobotStereoMonoOneEyeFailed.vision.depthByKnownSize != null)) and
            (Products::RobotStereoMonoOneEyeFailed.resolutionHigh == (PerceptionFM.RobotStereoMonoOneEyeFailed.vision.resolutionHigh != null)) and
            (Products::RobotStereoMonoOneEyeFailed.resolutionLow == (PerceptionFM.RobotStereoMonoOneEyeFailed.vision.resolutionLow != null)) and
            (Products::RobotStereoMonoOneEyeFailed.secondEar == (PerceptionFM.RobotStereoMonoOneEyeFailed.hearing.secondEar != null)) and
            (Products::RobotStereoMonoOneEyeFailed.directionByItd == (PerceptionFM.RobotStereoMonoOneEyeFailed.hearing.directionByItd != null)) and
            (Products::RobotStereoMonoOneEyeFailed.directionByHeadTurn == (PerceptionFM.RobotStereoMonoOneEyeFailed.hearing.directionByHeadTurn != null)) and
            (Products::RobotStereoMonoOneEyeFailed.graspObject == (PerceptionFM.RobotStereoMonoOneEyeFailed.useCases.graspObject != null)) and
            (Products::RobotStereoMonoOneEyeFailed.orientToSound == (PerceptionFM.RobotStereoMonoOneEyeFailed.useCases.orientToSound != null));
    }
}
