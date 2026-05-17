import SwiftUI

struct DiagramDrillView: View {
    let drills: [DiagramDrill]

    @State private var currentIndex = 0
    @State private var selectedLabel: String? = nil
    @State private var hasAnswered = false
    @State private var score = 0
    @State private var showSummary = false
    @Environment(\.dismiss) private var dismiss

    private var currentDrill: DiagramDrill {
        drills[currentIndex]
    }

    var body: some View {
        if showSummary {
            summaryView
        } else {
            drillContent
        }
    }

    private var drillContent: some View {
        VStack(spacing: 0) {
            VStack(spacing: 4) {
                ProgressView(value: Double(currentIndex + 1), total: Double(drills.count))
                    .tint(.blue)
                HStack {
                    Text("Drill \(currentIndex + 1) of \(drills.count)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("Score: \(score)/\(currentIndex + (hasAnswered ? 1 : 0))")
                        .font(.caption.bold())
                        .foregroundStyle(.blue)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)

            ScrollView {
                VStack(spacing: 16) {
                    Text(currentDrill.prompt)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))

                    diagramWithLabels

                    if hasAnswered {
                        explanationBanner
                    }
                }
                .padding()
            }

            if hasAnswered {
                Button {
                    advanceToNext()
                } label: {
                    Text(currentIndex < drills.count - 1 ? "Next Drill" : "See Summary")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.blue, in: RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(.white)
                }
                .padding()
            }
        }
        .navigationTitle("Diagram Drills")
        #if !os(macOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }

    private var diagramWithLabels: some View {
        ZStack {
            DiagramView(type: currentDrill.diagramType)

            GeometryReader { geo in
                ForEach(currentDrill.labels) { label in
                    let x = geo.size.width * label.relativeX
                    let y = geo.size.height * label.relativeY
                    labelButton(label: label)
                        .position(x: x, y: y)
                }
            }
        }
        .padding(8)
        .background(Color.gray.opacity(0.04), in: RoundedRectangle(cornerRadius: 12))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.15), lineWidth: 1))
    }

    private func labelButton(label: DiagramLabel) -> some View {
        Button {
            guard !hasAnswered else { return }
            selectedLabel = label.name
            hasAnswered = true
            if label.name == currentDrill.correctLabel {
                score += 1
            }
        } label: {
            Text(label.name)
                .font(.caption2.bold())
                .padding(.horizontal, 8)
                .padding(.vertical, 5)
                .background(labelBackground(for: label.name), in: Capsule())
                .overlay(Capsule().stroke(labelBorder(for: label.name), lineWidth: 1.5))
                .foregroundStyle(labelTextColor(for: label.name))
        }
        .disabled(hasAnswered)
    }

    private func labelBackground(for name: String) -> Color {
        guard hasAnswered else {
            return Color.white.opacity(0.9)
        }
        if name == currentDrill.correctLabel {
            return .green.opacity(0.15)
        }
        if name == selectedLabel {
            return .red.opacity(0.15)
        }
        return Color.white.opacity(0.7)
    }

    private func labelBorder(for name: String) -> Color {
        guard hasAnswered else {
            return .blue.opacity(0.4)
        }
        if name == currentDrill.correctLabel { return .green }
        if name == selectedLabel { return .red }
        return .gray.opacity(0.2)
    }

    private func labelTextColor(for name: String) -> Color {
        guard hasAnswered else { return .primary }
        if name == currentDrill.correctLabel { return .green }
        if name == selectedLabel { return .red }
        return .secondary
    }

    private var explanationBanner: some View {
        let isCorrect = selectedLabel == currentDrill.correctLabel
        return HStack(alignment: .top, spacing: 10) {
            Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .foregroundStyle(isCorrect ? .green : .red)
                .font(.title3)
            VStack(alignment: .leading, spacing: 4) {
                if !isCorrect {
                    Text("Correct answer: \(currentDrill.correctLabel)")
                        .font(.subheadline.bold())
                        .foregroundStyle(.green)
                }
                Text(currentDrill.explanation)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            (isCorrect ? Color.green : Color.red).opacity(0.08),
            in: RoundedRectangle(cornerRadius: 12)
        )
    }

    private func advanceToNext() {
        if currentIndex < drills.count - 1 {
            currentIndex += 1
            selectedLabel = nil
            hasAnswered = false
        } else {
            showSummary = true
        }
    }

    // MARK: - Summary

    private var summaryView: some View {
        NavigationStack {
            VStack(spacing: 24) {
                let pct = drills.isEmpty ? 0 : Int(Double(score) / Double(drills.count) * 100)
                Image(systemName: pct >= 65 ? "star.fill" : "arrow.up.circle.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(pct >= 85 ? .yellow : pct >= 65 ? .green : .orange)

                Text("\(score) / \(drills.count)")
                    .font(.system(size: 44, weight: .bold, design: .rounded))

                Text("\(pct)% — Diagram Drills")
                    .font(.title3)
                    .foregroundStyle(.secondary)

                ProgressView(value: Double(score), total: Double(drills.count))
                    .tint(pct >= 85 ? .green : pct >= 65 ? .yellow : .orange)
                    .padding(.horizontal, 40)

                Button {
                    dismiss()
                } label: {
                    HStack {
                        Image(systemName: "arrow.left")
                        Text("Back to Dashboard")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
                }
                .padding(.horizontal)
            }
            .padding()
            .navigationTitle("Drill Results")
        }
    }
}
