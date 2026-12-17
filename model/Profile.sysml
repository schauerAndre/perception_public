package Profile {
    doc /* Project-owned FACET vocabulary. Marks identify the intended method
         * level; they do not enforce structure or introduce architecture.
         * Only levels one to three are populated in this step.
         * Provide aggregates are deliberately absent: seeing and hearing end
         * in data signals. Conversions belong only where a function touches
         * a concept element in a later step.
         */

    metadata def stakeholderNeed {
        doc /* Level one: a stakeholder need, expressed without numeric limits. */
    }
    metadata def context {
        doc /* Level two: surroundings or an external participant. */
    }
    metadata def productUseCase {
        doc /* Level three: a product use case with an action sequence. */
    }
    metadata def fUC {
        doc /* Level four: a formal use case part usage. */
    }
    metadata def subFunction {
        doc /* Level five: a sub-function in a functional effect chain. */
    }
    metadata def functionAggregate {
        doc /* Level six: a Detect or Control function aggregate. */
    }
    metadata def conversion {
        doc /* Level six: a function-to-physics or physics-to-function conversion. */
    }
    metadata def conceptComponent {
        doc /* Level seven: a concept element used by an aggregate. */
    }
    metadata def conceptAggregate {
        doc /* Level seven: a chain of concept elements for a capability. */
    }
    metadata def hwCapability {
        doc /* Level eight: a hardware capability. */
    }
    metadata def swCapability {
        doc /* Level eight: a software capability. */
    }
    metadata def swc {
        doc /* Level nine: a software component. */
    }
    metadata def hardwareComponent {
        doc /* Level ten: sensor or processing hardware, for interface rules. */
    }
    metadata def ecu {
        doc /* Level ten: an electronic control unit. */
    }
    metadata def physicalComponent {
        doc /* Level eleven: a physical component. */
    }
}
