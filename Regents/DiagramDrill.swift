import Foundation

struct DiagramLabel: Identifiable {
    let id = UUID()
    let name: String
    let relativeX: Double
    let relativeY: Double
}

enum DiagramType: String, CaseIterable {
    case animalCell
    case energyPyramid
    case feedbackLoop
    case foodChain
    case digestiveSystem
    // Picture-question diagrams
    case foodWeb
    case punnettSquare
    case cladogram
    case mitosisMetaphase
    case populationGraph
}

struct DiagramDrill: Identifiable {
    let id = UUID()
    let prompt: String
    let diagramType: DiagramType
    let labels: [DiagramLabel]
    let correctLabel: String
    let explanation: String
}
