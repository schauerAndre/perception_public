package LinkLibrary {
    doc /* Example library: exactly image, audio and supply. Physical ports contain
         * contacts and electrical/link attributes; logical ports contain directed
         * items only. No protocol, hardware selection or requirement is asserted.
         */
    metadata def physicalPort;
    metadata def logicalPort;
    metadata def boundaryFeature;
    metadata def linkPort;
    metadata def role;
    metadata def libraryInterface;

    package Image {
        port def Logical {
            @logicalPort;
            doc /* Sensor-facing node: sends frames and receives exposure requests.
                 * The processing node conjugates this one node role's port. */
            out item image : Data::ImageFrame;
            in item command : Aggregates::ExposureCommand;
        }
        port def Physical {
            @physicalPort;
            @linkPort;
            doc /* PHYSICAL only. Two abstract signal contacts. Rate 30 frames/s
                 * and voltage 3.3 V are new illustrative design numbers. */
            port signalP;
            port signalN;
            attribute rate : ScalarValues::Real default 30.0;
            attribute voltage : ISQ::ElectricPotentialValue default 3.3 [SI::V];
        }
        part def Cable {
            doc /* Length 0.1 m is a new illustrative design number. */
            attribute length : ISQ::LengthValue default 0.1 [SI::m];
        }
        interface def Link {
            @libraryInterface;
            end port a : Physical;
            end port b : Physical;
            part medium : Cable;
            assert constraint sameRate { a.rate == b.rate }
            assert constraint sameVoltage { a.voltage == b.voltage }
        }
        part def Node {
            @role;
            doc /* One node role; item directions belong to Logical, not to
                 * sender/receiver roles. Boundary features delegate by bind.
                 * Rate 30 and voltage 3.3 V are illustrative design numbers. */
            attribute imageRate : ScalarValues::Real default 30.0 { @boundaryFeature; }
            attribute imageVoltage : ISQ::ElectricPotentialValue default 3.3 [SI::V] { @boundaryFeature; }
            item image : Data::ImageFrame { @boundaryFeature; }
            item exposureCommand : Aggregates::ExposureCommand { @boundaryFeature; }
            port imageLogical : Logical;
            port imageLink : Physical;
            part imageConversion : Aggregates::ImageLinkConversion;
            bind imageRate = imageLink.rate;
            bind imageVoltage = imageLink.voltage;
            bind image = imageLogical.image;
            bind exposureCommand = imageLogical.command;
            bind imageConversion.physical = imageLink;
            bind imageConversion.logical.image = imageLogical.image;
            bind imageConversion.logical.command = imageLogical.command;
        }
    }
    package Audio {
        port def Logical {
            @logicalPort;
            doc /* Sensor-facing node sends sound and receives gain commands. */
            out item sound : Data::SoundFrame;
            in item command : Aggregates::GainCommand;
        }
        port def Physical {
            @physicalPort;
            @linkPort;
            doc /* PHYSICAL only. Sample period reuses AcousticSpecification's
                 * 10 us resolution as an illustrative link setting, not a
                 * derived sampling requirement. Voltage 3.3 V is illustrative. */
            port signalP;
            port signalN;
            attribute samplePeriod : ISQ::TimeValue default 0.00001 [SI::s];
            attribute voltage : ISQ::ElectricPotentialValue default 3.3 [SI::V];
        }
        part def Cable {
            doc /* Length 0.1 m is a new illustrative design number. */
            attribute length : ISQ::LengthValue default 0.1 [SI::m];
        }
        interface def Link {
            @libraryInterface;
            end port a : Physical;
            end port b : Physical;
            part medium : Cable;
            assert constraint samePeriod { a.samplePeriod == b.samplePeriod }
            assert constraint sameVoltage { a.voltage == b.voltage }
        }
        part def Node {
            @role;
            doc /* Sample period reuses the existing 10 us illustrative acoustic
                 * resolution. Voltage 3.3 V is a new illustrative design number. */
            attribute audioSamplePeriod : ISQ::TimeValue default 0.00001 [SI::s] { @boundaryFeature; }
            attribute audioVoltage : ISQ::ElectricPotentialValue default 3.3 [SI::V] { @boundaryFeature; }
            item sound : Data::SoundFrame { @boundaryFeature; }
            item gainCommand : Aggregates::GainCommand { @boundaryFeature; }
            port audioLogical : Logical;
            port audioLink : Physical;
            part audioConversion : Aggregates::AudioLinkConversion;
            bind audioSamplePeriod = audioLink.samplePeriod;
            bind audioVoltage = audioLink.voltage;
            bind sound = audioLogical.sound;
            bind gainCommand = audioLogical.command;
            bind audioConversion.physical = audioLink;
            bind audioConversion.logical.sound = audioLogical.sound;
            bind audioConversion.logical.command = audioLogical.command;
        }
    }
    package Supply {
        port def Physical {
            @physicalPort;
            @linkPort;
            doc /* PHYSICAL supply contacts only. New illustrative design numbers:
                 * 5 V output, 4.5..5.5 V accepted, 1 A available, 0.1 A demand.
                 * Attributes unused for a particular role remain unconstrained. */
            port positive;
            port returnContact;
            attribute voltage : ISQ::ElectricPotentialValue;
            attribute minVoltage : ISQ::ElectricPotentialValue;
            attribute maxVoltage : ISQ::ElectricPotentialValue;
            attribute available : ISQ::ElectricCurrentValue;
            attribute demand : ISQ::ElectricCurrentValue;
        }
        part def Cable {
            doc /* Length 0.1 m is a new illustrative design number. */
            attribute length : ISQ::LengthValue default 0.1 [SI::m];
        }
        interface def Link {
            @libraryInterface;
            end port source : Physical;
            end port sink : Physical;
            part medium : Cable;
            assert constraint acceptedVoltage {
                source.voltage >= sink.minVoltage and source.voltage <= sink.maxVoltage
            }
            assert constraint enoughCurrent { sink.demand <= source.available }
        }
        part def Source {
            @role;
            doc /* New illustrative source settings: 5 V, 1 A. Capacity is per
                 * connection here; total network demand is not claimed. */
            attribute voltage : ISQ::ElectricPotentialValue default 5.0 [SI::V] { @boundaryFeature; }
            attribute available : ISQ::ElectricCurrentValue default 1.0 [SI::A] { @boundaryFeature; }
            port supply : Physical;
            bind voltage = supply.voltage;
            bind available = supply.available;
        }
        part def Sink {
            @role;
            doc /* New illustrative accepted range 4.5..5.5 V and demand 0.1 A. */
            attribute minVoltage : ISQ::ElectricPotentialValue default 4.5 [SI::V] { @boundaryFeature; }
            attribute maxVoltage : ISQ::ElectricPotentialValue default 5.5 [SI::V] { @boundaryFeature; }
            attribute demand : ISQ::ElectricCurrentValue default 0.1 [SI::A] { @boundaryFeature; }
            port supply : Physical;
            bind minVoltage = supply.minVoltage;
            bind maxVoltage = supply.maxVoltage;
            bind demand = supply.demand;
        }
    }
}
