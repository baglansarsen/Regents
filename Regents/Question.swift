import Foundation

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let choices: [String]
    let correctIndex: Int
    let explanation: String
    let analogy: String
    var diagramType: DiagramType? = nil
}

struct Topic: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: String
    let questions: [Question]
}

import SwiftUI

enum TopicColor {
    static func from(_ name: String) -> (red: Double, green: Double, blue: Double) {
        switch name {
        case "green": return (0.2, 0.7, 0.3)
        case "blue": return (0.2, 0.5, 0.9)
        case "purple": return (0.6, 0.3, 0.8)
        case "orange": return (0.9, 0.5, 0.1)
        case "red": return (0.9, 0.3, 0.3)
        case "teal": return (0.2, 0.7, 0.7)
        case "pink": return (0.9, 0.4, 0.6)
        default: return (0.5, 0.5, 0.5)
        }
    }

    static func gradient(for name: String) -> LinearGradient {
        let colors: [Color] = switch name {
        case "green": [Color(red: 0.18, green: 0.72, blue: 0.35), Color(red: 0.15, green: 0.65, blue: 0.6)]
        case "blue": [Color(red: 0.2, green: 0.45, blue: 0.95), Color(red: 0.35, green: 0.55, blue: 0.98)]
        case "purple": [Color(red: 0.55, green: 0.25, blue: 0.85), Color(red: 0.7, green: 0.4, blue: 0.9)]
        case "orange": [Color(red: 0.95, green: 0.5, blue: 0.1), Color(red: 0.98, green: 0.65, blue: 0.25)]
        case "red": [Color(red: 0.92, green: 0.28, blue: 0.28), Color(red: 0.95, green: 0.45, blue: 0.4)]
        case "teal": [Color(red: 0.15, green: 0.65, blue: 0.65), Color(red: 0.25, green: 0.75, blue: 0.82)]
        case "pink":   [Color(red: 0.9, green: 0.35, blue: 0.55), Color(red: 0.95, green: 0.5, blue: 0.65)]
        case "indigo": [Color(red: 0.35, green: 0.25, blue: 0.85), Color(red: 0.5, green: 0.35, blue: 0.95)]
        default: [Color.gray, Color.gray.opacity(0.7)]
        }
        return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}
