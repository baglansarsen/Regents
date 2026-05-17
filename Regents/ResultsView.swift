import SwiftUI

struct ResultsView: View {
    let topic: Topic
    let score: Int
    let answers: [Int?]

    @Environment(\.dismiss) private var dismiss
    @State private var showReview = false
    @State private var didRecord = false
    @State private var expandedAnalogies: Set<Int> = []

    private var percentage: Int {
        guard !topic.questions.isEmpty else { return 0 }
        return Int(Double(score) / Double(topic.questions.count) * 100)
    }

    private var gradeMessage: (text: String, icon: String, color: Color) {
        switch percentage {
        case 85...100: return ("Excellent!", "star.fill", .yellow)
        case 65...84: return ("Passing — Keep it up!", "hand.thumbsup.fill", .green)
        case 50...64: return ("Almost there!", "arrow.up.circle.fill", .orange)
        default: return ("Keep studying!", "book.fill", .blue)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    scoreCard
                    actionButtons
                    if showReview {
                        reviewSection
                    }
                }
                .padding()
            }
            .background(Color.gray.opacity(0.1))
            .navigationTitle("Results")
            .onAppear {
                if !didRecord {
                    didRecord = true
                    StudyManager.shared.recordTopicScore(
                        topicName: topic.name,
                        score: score,
                        total: topic.questions.count
                    )
                }
            }
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }

    private var scoreCard: some View {
        VStack(spacing: 16) {
            let grade = gradeMessage
            Image(systemName: grade.icon)
                .font(.system(size: 48))
                .foregroundStyle(grade.color)

            Text(grade.text)
                .font(.title2.bold())

            Text("\(score) / \(topic.questions.count)")
                .font(.system(size: 44, weight: .bold, design: .rounded))

            Text("\(percentage)%")
                .font(.title3)
                .foregroundStyle(.secondary)

            ProgressView(value: Double(score), total: Double(topic.questions.count))
                .tint(percentage >= 65 ? .green : .orange)
                .padding(.horizontal, 32)

            if percentage >= 65 {
                Text("65% is the passing score for the Regents exam")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else {
                Text("You need 65% to pass the Regents exam")
                    .font(.caption)
                    .foregroundStyle(.orange)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var actionButtons: some View {
        VStack(spacing: 10) {
            Button {
                showReview.toggle()
            } label: {
                HStack {
                    Image(systemName: showReview ? "eye.slash" : "eye")
                    Text(showReview ? "Hide Review" : "Review Answers")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
            }

            Button {
                dismiss()
            } label: {
                HStack {
                    Image(systemName: "arrow.left")
                    Text("Back to Topics")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue, in: RoundedRectangle(cornerRadius: 12))
                .foregroundStyle(.white)
            }
        }
    }

    private var reviewSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Answer Review")
                .font(.headline)

            ForEach(0..<topic.questions.count, id: \.self) { index in
                reviewCard(index: index)
            }
        }
    }

    private func reviewCard(index: Int) -> some View {
        let question = topic.questions[index]
        let userAnswer = index < answers.count ? answers[index] : nil
        let isCorrect = userAnswer == question.correctIndex
        let bgColor = isCorrect ? Color.green.opacity(0.05) : Color.red.opacity(0.05)

        return VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundStyle(isCorrect ? .green : .red)
                Text("Q\(index + 1): \(question.text)")
                    .font(.subheadline.bold())
            }

            if let answer = userAnswer {
                if !isCorrect {
                    Text("Your answer: \(question.choices[answer])")
                        .font(.caption)
                        .foregroundStyle(.red)
                }
                Text("Correct: \(question.choices[question.correctIndex])")
                    .font(.caption)
                    .foregroundStyle(.green)
            }

            Text(question.explanation)
                .font(.caption)
                .foregroundStyle(.secondary)

            analogySection(index: index, analogy: question.analogy)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(bgColor, in: RoundedRectangle(cornerRadius: 10))
    }

    private func analogySection(index: Int, analogy: String) -> some View {
        Group {
            if expandedAnalogies.contains(index) {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                    Text(analogy)
                        .font(.caption)
                        .foregroundStyle(.primary)
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.yellow.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
            } else {
                Button {
                    withAnimation {
                        _ = expandedAnalogies.insert(index)
                    }
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "lightbulb.max")
                        Text("Help Me Understand")
                            .font(.caption.bold())
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.yellow.opacity(0.12), in: Capsule())
                    .foregroundStyle(.primary)
                }
            }
        }
    }
}
