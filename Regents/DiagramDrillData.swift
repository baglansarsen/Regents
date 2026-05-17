import Foundation

struct DiagramDrillData {

    // MARK: - Animal Cell Labels

    private static let cellLabels = [
        DiagramLabel(name: "Nucleus", relativeX: 0.50, relativeY: 0.42),
        DiagramLabel(name: "Mitochondria", relativeX: 0.78, relativeY: 0.35),
        DiagramLabel(name: "Ribosome", relativeX: 0.28, relativeY: 0.62),
        DiagramLabel(name: "Cell Membrane", relativeX: 0.50, relativeY: 0.92),
        DiagramLabel(name: "Lysosome", relativeX: 0.25, relativeY: 0.35),
        DiagramLabel(name: "Golgi Body", relativeX: 0.72, relativeY: 0.65),
    ]

    // MARK: - Energy Pyramid Labels

    private static let pyramidLabels = [
        DiagramLabel(name: "Producers", relativeX: 0.50, relativeY: 0.82),
        DiagramLabel(name: "Primary Consumers", relativeX: 0.50, relativeY: 0.62),
        DiagramLabel(name: "Secondary Consumers", relativeX: 0.50, relativeY: 0.42),
        DiagramLabel(name: "Tertiary Consumers", relativeX: 0.50, relativeY: 0.22),
    ]

    // MARK: - Feedback Loop Labels

    private static let feedbackLabels = [
        DiagramLabel(name: "Stimulus", relativeX: 0.50, relativeY: 0.10),
        DiagramLabel(name: "Receptor", relativeX: 0.88, relativeY: 0.38),
        DiagramLabel(name: "Control Center", relativeX: 0.88, relativeY: 0.68),
        DiagramLabel(name: "Effector", relativeX: 0.50, relativeY: 0.88),
        DiagramLabel(name: "Response", relativeX: 0.12, relativeY: 0.55),
    ]

    // MARK: - Food Chain Labels

    private static let foodChainLabels = [
        DiagramLabel(name: "Sun", relativeX: 0.08, relativeY: 0.50),
        DiagramLabel(name: "Producer", relativeX: 0.26, relativeY: 0.50),
        DiagramLabel(name: "Primary Consumer", relativeX: 0.44, relativeY: 0.50),
        DiagramLabel(name: "Secondary Consumer", relativeX: 0.62, relativeY: 0.50),
        DiagramLabel(name: "Decomposer", relativeX: 0.85, relativeY: 0.50),
    ]

    // MARK: - Digestive System Labels

    private static let digestiveLabels = [
        DiagramLabel(name: "Mouth", relativeX: 0.50, relativeY: 0.08),
        DiagramLabel(name: "Esophagus", relativeX: 0.50, relativeY: 0.22),
        DiagramLabel(name: "Stomach", relativeX: 0.42, relativeY: 0.40),
        DiagramLabel(name: "Small Intestine", relativeX: 0.50, relativeY: 0.60),
        DiagramLabel(name: "Large Intestine", relativeX: 0.62, relativeY: 0.76),
    ]

    // MARK: - Drills

    static let drills: [DiagramDrill] = [
        // Cell
        DiagramDrill(
            prompt: "Tap the organelle that produces ATP (cell energy).",
            diagramType: .animalCell,
            labels: cellLabels,
            correctLabel: "Mitochondria",
            explanation: "Mitochondria carry out cellular respiration, converting glucose into ATP — the energy currency of the cell."
        ),
        DiagramDrill(
            prompt: "Tap the structure that contains DNA and controls cell activities.",
            diagramType: .animalCell,
            labels: cellLabels,
            correctLabel: "Nucleus",
            explanation: "The nucleus houses DNA and directs all cell functions including growth, metabolism, and reproduction."
        ),
        DiagramDrill(
            prompt: "Tap the structure that controls what enters and exits the cell.",
            diagramType: .animalCell,
            labels: cellLabels,
            correctLabel: "Cell Membrane",
            explanation: "The cell membrane is selectively permeable — it regulates the transport of materials in and out of the cell."
        ),
        DiagramDrill(
            prompt: "Tap the organelle responsible for protein synthesis.",
            diagramType: .animalCell,
            labels: cellLabels,
            correctLabel: "Ribosome",
            explanation: "Ribosomes read messenger RNA and assemble amino acids into proteins."
        ),
        DiagramDrill(
            prompt: "Tap the organelle that contains digestive enzymes to break down waste.",
            diagramType: .animalCell,
            labels: cellLabels,
            correctLabel: "Lysosome",
            explanation: "Lysosomes contain enzymes that digest worn-out organelles, food particles, and invading pathogens."
        ),

        // Energy Pyramid
        DiagramDrill(
            prompt: "Tap the trophic level that contains the MOST energy.",
            diagramType: .energyPyramid,
            labels: pyramidLabels,
            correctLabel: "Producers",
            explanation: "Producers (plants) at the base contain the most energy. Only ~10% transfers to each higher level."
        ),
        DiagramDrill(
            prompt: "Tap the trophic level where herbivores belong.",
            diagramType: .energyPyramid,
            labels: pyramidLabels,
            correctLabel: "Primary Consumers",
            explanation: "Herbivores eat producers directly, making them primary consumers — the second trophic level."
        ),
        DiagramDrill(
            prompt: "Tap the level that contains the LEAST energy and fewest organisms.",
            diagramType: .energyPyramid,
            labels: pyramidLabels,
            correctLabel: "Tertiary Consumers",
            explanation: "Top predators at the pyramid's peak have the least available energy, supporting the fewest organisms."
        ),

        // Feedback Loop
        DiagramDrill(
            prompt: "Tap the component that detects the change in the environment.",
            diagramType: .feedbackLoop,
            labels: feedbackLabels,
            correctLabel: "Receptor",
            explanation: "Receptors detect changes (stimuli) in the internal or external environment and send signals to the control center."
        ),
        DiagramDrill(
            prompt: "Tap the component that carries out the corrective action.",
            diagramType: .feedbackLoop,
            labels: feedbackLabels,
            correctLabel: "Effector",
            explanation: "Effectors (muscles or glands) carry out the response directed by the control center to restore homeostasis."
        ),
        DiagramDrill(
            prompt: "Tap what triggers the feedback mechanism to begin.",
            diagramType: .feedbackLoop,
            labels: feedbackLabels,
            correctLabel: "Stimulus",
            explanation: "A stimulus is a change in conditions (e.g., rising body temperature) that initiates the feedback loop."
        ),

        // Food Chain
        DiagramDrill(
            prompt: "Tap the organism that converts sunlight into chemical energy.",
            diagramType: .foodChain,
            labels: foodChainLabels,
            correctLabel: "Producer",
            explanation: "Producers (plants/algae) use photosynthesis to convert solar energy into glucose — the base of every food chain."
        ),
        DiagramDrill(
            prompt: "Tap the organism that recycles nutrients back into the ecosystem.",
            diagramType: .foodChain,
            labels: foodChainLabels,
            correctLabel: "Decomposer",
            explanation: "Decomposers (bacteria, fungi) break down dead matter and return essential nutrients to the soil."
        ),
        DiagramDrill(
            prompt: "Tap the original energy source for this food chain.",
            diagramType: .foodChain,
            labels: foodChainLabels,
            correctLabel: "Sun",
            explanation: "The sun provides the radiant energy that producers capture through photosynthesis to start the energy flow."
        ),

        // Digestive System
        DiagramDrill(
            prompt: "Tap the organ where most chemical digestion and nutrient absorption occurs.",
            diagramType: .digestiveSystem,
            labels: digestiveLabels,
            correctLabel: "Small Intestine",
            explanation: "The small intestine is lined with villi that massively increase surface area for absorbing nutrients into the blood."
        ),
        DiagramDrill(
            prompt: "Tap the organ where mechanical digestion by churning and acid breakdown begins.",
            diagramType: .digestiveSystem,
            labels: digestiveLabels,
            correctLabel: "Stomach",
            explanation: "The stomach uses hydrochloric acid and pepsin to break down proteins, and churns food into chyme."
        ),
        DiagramDrill(
            prompt: "Tap the organ that absorbs water from undigested material.",
            diagramType: .digestiveSystem,
            labels: digestiveLabels,
            correctLabel: "Large Intestine",
            explanation: "The large intestine absorbs water and minerals from remaining waste, forming solid feces for elimination."
        ),
    ]
}
