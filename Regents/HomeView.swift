import SwiftUI

struct HomeView: View {
    @State private var manager = StudyManager.shared
    @State private var showDailyAnswer = false
    @State private var dailySelection: Int? = nil
    @State private var expandedWordID: UUID? = nil
    @State private var showAnalogy = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    dailyChallengeCard
                    if let topic = manager.resumeTopic {
                        resumeCard(topic: topic)
                    }
                    powerWordsRow
                    diagramDrillsSection
                    topicTestsSection
                }
                .padding()
            }
            .background(Color.gray.opacity(0.08))
            .navigationTitle("Daily Discovery")
        }
    }

    // MARK: - Daily Challenge

    private var dailyChallengeCard: some View {
        let question = manager.todayQuestion

        return VStack(spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Question of the Day")
                        .font(.headline)
                    Text(dateLabel)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                streakBadge
            }

            Text(question.text)
                .font(.subheadline.bold())
                .frame(maxWidth: .infinity, alignment: .leading)

            if manager.dailyAnswered {
                dailyResultBanner
            } else {
                dailyChoices(question: question)
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var streakBadge: some View {
        HStack(spacing: 4) {
            Image(systemName: manager.currentStreak > 0 ? "flame.fill" : "flame")
                .foregroundStyle(manager.currentStreak > 0 ? .orange : .gray)
            Text("\(manager.currentStreak)")
                .font(.headline.bold())
                .foregroundStyle(manager.currentStreak > 0 ? .orange : .gray)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            (manager.currentStreak > 0 ? Color.orange : Color.gray).opacity(0.12),
            in: Capsule()
        )
    }

    private var dailyResultBanner: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: manager.dailyCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundStyle(manager.dailyCorrect ? .green : .red)
                    .font(.title3)
                Text(manager.dailyCorrect ? "Correct! Come back tomorrow." : "Not quite — review and try tomorrow!")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding(12)
            .background(
                (manager.dailyCorrect ? Color.green : Color.red).opacity(0.08),
                in: RoundedRectangle(cornerRadius: 10)
            )

            helpMeUnderstandButton
        }
    }

    private func dailyChoices(question: Question) -> some View {
        VStack(spacing: 8) {
            ForEach(0..<question.choices.count, id: \.self) { i in
                Button {
                    guard !showDailyAnswer else { return }
                    dailySelection = i
                    showDailyAnswer = true
                    manager.recordDailyAnswer(correct: i == question.correctIndex)
                } label: {
                    HStack(spacing: 10) {
                        Text(["A","B","C","D"][i])
                            .font(.caption.bold())
                            .frame(width: 24, height: 24)
                            .background(dailyCircleColor(index: i, correct: question.correctIndex), in: Circle())
                            .foregroundStyle(dailyCircleTextColor(index: i))
                        Text(question.choices[i])
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        if showDailyAnswer && i == question.correctIndex {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        } else if showDailyAnswer && i == dailySelection && i != question.correctIndex {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.red)
                        }
                    }
                    .padding(10)
                    .background(dailyRowBackground(index: i, correct: question.correctIndex), in: RoundedRectangle(cornerRadius: 8))
                }
                .disabled(showDailyAnswer)
            }

            if showDailyAnswer {
                Text(question.explanation)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)

                helpMeUnderstandButton
            }
        }
    }

    private func dailyCircleColor(index: Int, correct: Int) -> Color {
        guard showDailyAnswer else {
            return Color.gray.opacity(0.15)
        }
        if index == correct { return .green }
        if index == dailySelection { return .red }
        return Color.gray.opacity(0.15)
    }

    private func dailyCircleTextColor(index: Int) -> Color {
        guard showDailyAnswer else { return .primary }
        if index == dailySelection || index == manager.todayQuestion.correctIndex { return .white }
        return .primary
    }

    private func dailyRowBackground(index: Int, correct: Int) -> Color {
        guard showDailyAnswer else { return Color.gray.opacity(0.06) }
        if index == correct { return .green.opacity(0.08) }
        if index == dailySelection { return .red.opacity(0.08) }
        return Color.gray.opacity(0.06)
    }

    // MARK: - Help Me Understand

    private var helpMeUnderstandButton: some View {
        VStack(spacing: 8) {
            if showAnalogy {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundStyle(.yellow)
                        .font(.subheadline)
                    Text(manager.todayQuestion.analogy)
                        .font(.caption)
                        .foregroundStyle(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(.yellow.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
            } else {
                Button {
                    withAnimation {
                        showAnalogy = true
                    }
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "lightbulb.max")
                        Text("Help Me Understand")
                            .font(.subheadline.bold())
                    }
                    .frame(maxWidth: .infinity)
                    .padding(10)
                    .background(.yellow.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                    .foregroundStyle(.primary)
                }
            }
        }
    }

    // MARK: - Resume Card

    private func resumeCard(topic: Topic) -> some View {
        NavigationLink(destination: QuizView(topic: topic, startIndex: manager.lastQuestionIndex)) {
            HStack(spacing: 12) {
                Image(systemName: "arrow.counterclockwise.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.blue)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Continue Studying")
                        .font(.subheadline.bold())
                    Text("You were on question \(manager.lastQuestionIndex + 1) of \(topic.questions.count) in \(topic.name)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Power Words

    private var powerWordsRow: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Power Words")
                .font(.headline)
                .padding(.leading, 4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(FlashcardData.powerWords) { word in
                        PowerWordCard(
                            word: word,
                            isExpanded: expandedWordID == word.id,
                            onTap: {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    expandedWordID = expandedWordID == word.id ? nil : word.id
                                }
                            }
                        )
                    }
                }
            }
        }
    }

    // MARK: - Diagram Drills

    private var diagramDrillsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Diagram Drills")
                .font(.headline)
                .padding(.leading, 4)

            let grouped = Dictionary(grouping: DiagramDrillData.drills) { $0.diagramType }
            let types: [(DiagramType, String, String)] = [
                (.animalCell, "Animal Cell", "circle.hexagongrid.fill"),
                (.energyPyramid, "Energy Pyramid", "triangle.fill"),
                (.feedbackLoop, "Feedback Loop", "arrow.triangle.2.circlepath"),
                (.foodChain, "Food Chain", "link"),
                (.digestiveSystem, "Digestive System", "heart.fill"),
            ]

            ForEach(types, id: \.0) { type, name, icon in
                if let drills = grouped[type] {
                    NavigationLink(destination: DiagramDrillView(drills: drills)) {
                        HStack(spacing: 12) {
                            Image(systemName: icon)
                                .font(.title3)
                                .foregroundStyle(.white)
                                .frame(width: 40, height: 40)
                                .background(
                                    LinearGradient(colors: [.indigo, .purple], startPoint: .topLeading, endPoint: .bottomTrailing),
                                    in: RoundedRectangle(cornerRadius: 10)
                                )
                            Text(name)
                                .font(.subheadline.bold())
                            Spacer()
                            Text("\(drills.count) drills")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(.tertiary)
                        }
                        .padding()
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)
                }
            }

            NavigationLink(destination: DiagramDrillView(drills: DiagramDrillData.drills.shuffled())) {
                HStack(spacing: 12) {
                    Image(systemName: "square.grid.3x3.topleft.filled")
                        .font(.title3)
                        .foregroundStyle(.white)
                        .frame(width: 40, height: 40)
                        .background(
                            LinearGradient(colors: [.indigo, .purple], startPoint: .topLeading, endPoint: .bottomTrailing),
                            in: RoundedRectangle(cornerRadius: 10)
                        )
                    Text("All Diagram Drills")
                        .font(.subheadline.bold())
                    Spacer()
                    Text("\(DiagramDrillData.drills.count) drills")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Topic Tests

    private var topicTestsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Topic Tests")
                .font(.headline)
                .padding(.leading, 4)

            ForEach(QuestionBank.topics) { topic in
                NavigationLink(destination: QuizView(topic: topic)) {
                    topicRow(topic: topic)
                }
                .buttonStyle(.plain)
            }

            NavigationLink(destination: QuizView(topic: allQuestionsTopic)) {
                HStack(spacing: 12) {
                    Image(systemName: "rectangle.stack.fill")
                        .font(.title3)
                        .foregroundStyle(.white)
                        .frame(width: 40, height: 40)
                        .background(
                            LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing),
                            in: RoundedRectangle(cornerRadius: 10)
                        )
                    Text("Practice All Topics")
                        .font(.subheadline.bold())
                    Spacer()
                    Text("\(allQuestionsTopic.questions.count) Qs")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
        }
    }

    private func topicRow(topic: Topic) -> some View {
        let gradient = TopicColor.gradient(for: topic.color)
        let pct = manager.topicPercentage(for: topic.name)

        return VStack(spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: topic.icon)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(gradient, in: RoundedRectangle(cornerRadius: 10))
                VStack(alignment: .leading, spacing: 2) {
                    Text(topic.name)
                        .font(.subheadline.bold())
                    if let pct {
                        Text("\(pct)% avg")
                            .font(.caption2)
                            .foregroundStyle(heatColor(for: pct))
                    }
                }
                Spacer()
                Text("\(topic.questions.count) Qs")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }

            if let pct {
                ProgressView(value: Double(pct), total: 100)
                    .tint(heatColor(for: pct))
                    .padding(.top, 8)
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
    }

    private func heatColor(for percentage: Int) -> Color {
        switch percentage {
        case 85...100: return .green
        case 65..<85: return .yellow
        default: return .red
        }
    }

    // MARK: - Helpers

    private var allQuestionsTopic: Topic {
        let allQuestions = QuestionBank.topics.flatMap { $0.questions }.shuffled()
        return Topic(name: "All Topics", icon: "rectangle.stack", color: "blue", questions: allQuestions)
    }

    private var dateLabel: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: .now)
    }
}

// MARK: - Power Word Card

struct PowerWordCard: View {
    let word: PowerWord
    let isExpanded: Bool
    let onTap: () -> Void

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: word.icon)
                .font(.title3)
                .foregroundStyle(.blue)
            Text(word.term)
                .font(.caption.bold())
                .multilineTextAlignment(.center)

            if isExpanded {
                Text(word.definition)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .transition(.opacity.combined(with: .scale(scale: 0.9, anchor: .top)))
            }
        }
        .padding(12)
        .frame(width: isExpanded ? 180 : 100)
        .frame(minHeight: 80)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
        .onTapGesture(perform: onTap)
    }
}

#Preview {
    HomeView()
}
