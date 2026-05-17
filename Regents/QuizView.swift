import SwiftUI

struct QuizView: View {
    let topic: Topic
    var startIndex: Int = 0

    @State private var currentIndex = 0
    @State private var selectedChoice: Int? = nil
    @State private var hasAnswered = false
    @State private var score = 0
    @State private var answers: [Int?] = []
    @State private var showResults = false

    private var manager: StudyManager { StudyManager.shared }

    private var currentQuestion: Question {
        topic.questions[currentIndex]
    }

    private var progress: Double {
        Double(currentIndex + 1) / Double(topic.questions.count)
    }

    var body: some View {
        if showResults {
            ResultsView(
                topic: topic,
                score: score,
                answers: answers
            )
        } else {
            quizContent
                .onAppear {
                    currentIndex = min(startIndex, topic.questions.count - 1)
                }
        }
    }

    private var quizContent: some View {
        VStack(spacing: 0) {
            progressHeader
            ScrollView {
                VStack(spacing: 20) {
                    questionCard
                    choicesList
                    if hasAnswered {
                        explanationCard
                    }
                }
                .padding()
            }
            if hasAnswered {
                nextButton
            }
        }
        .navigationTitle(topic.name)
        #if !os(macOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }

    private var progressHeader: some View {
        VStack(spacing: 4) {
            ProgressView(value: progress)
                .tint(.blue)
            HStack {
                Text("Question \(currentIndex + 1) of \(topic.questions.count)")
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
    }

    private var questionCard: some View {
        VStack(spacing: 12) {
            if let diagramType = currentQuestion.diagramType {
                DiagramView(type: diagramType)
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.blue.opacity(0.2), lineWidth: 1)
                    )
            }
            Text(currentQuestion.text)
                .font(.title3.bold())
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
        }
    }

    private var choicesList: some View {
        VStack(spacing: 10) {
            ForEach(0..<currentQuestion.choices.count, id: \.self) { index in
                ChoiceButton(
                    label: choiceLabel(index),
                    text: currentQuestion.choices[index],
                    state: choiceState(for: index),
                    action: { selectChoice(index) }
                )
            }
        }
    }

    private var explanationCard: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: selectedChoice == currentQuestion.correctIndex ? "checkmark.circle.fill" : "info.circle.fill")
                .foregroundStyle(selectedChoice == currentQuestion.correctIndex ? .green : .orange)
                .font(.title3)
            Text(currentQuestion.explanation)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            (selectedChoice == currentQuestion.correctIndex ? Color.green : Color.orange).opacity(0.1),
            in: RoundedRectangle(cornerRadius: 12)
        )
    }

    private var nextButton: some View {
        Button {
            advanceToNext()
        } label: {
            Text(currentIndex < topic.questions.count - 1 ? "Next Question" : "See Results")
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue, in: RoundedRectangle(cornerRadius: 12))
                .foregroundStyle(.white)
        }
        .padding()
    }

    private func choiceLabel(_ index: Int) -> String {
        let labels = ["A", "B", "C", "D"]
        return labels[index]
    }

    private func choiceState(for index: Int) -> ChoiceState {
        guard hasAnswered else {
            return index == selectedChoice ? .selected : .idle
        }
        if index == currentQuestion.correctIndex {
            return .correct
        }
        if index == selectedChoice {
            return .incorrect
        }
        return .idle
    }

    private func selectChoice(_ index: Int) {
        guard !hasAnswered else { return }
        selectedChoice = index
        hasAnswered = true
        if index == currentQuestion.correctIndex {
            score += 1
        }
        answers.append(index)
        manager.saveProgress(topicName: topic.name, questionIndex: currentIndex, completed: false)
    }

    private func advanceToNext() {
        if currentIndex < topic.questions.count - 1 {
            currentIndex += 1
            selectedChoice = nil
            hasAnswered = false
        } else {
            manager.saveProgress(topicName: topic.name, questionIndex: currentIndex, completed: true)
            showResults = true
        }
    }
}

enum ChoiceState {
    case idle, selected, correct, incorrect
}

struct ChoiceButton: View {
    let label: String
    let text: String
    let state: ChoiceState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Text(label)
                    .font(.subheadline.bold())
                    .frame(width: 28, height: 28)
                    .background(circleBackground, in: Circle())
                    .foregroundStyle(circleTextColor)
                Text(text)
                    .font(.subheadline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.primary)
                if state == .correct {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                } else if state == .incorrect {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.red)
                }
            }
            .padding()
            .background(rowBackground, in: RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(borderColor, lineWidth: state == .idle ? 0.5 : 2)
            )
        }
        .disabled(state == .correct || state == .incorrect)
    }

    private var circleBackground: Color {
        switch state {
        case .idle: return Color.gray.opacity(0.15)
        case .selected: return .blue
        case .correct: return .green
        case .incorrect: return .red
        }
    }

    private var circleTextColor: Color {
        state == .idle ? .primary : .white
    }

    private var rowBackground: Color {
        switch state {
        case .correct: return .green.opacity(0.08)
        case .incorrect: return .red.opacity(0.08)
        default: return Color.clear
        }
    }

    private var borderColor: Color {
        switch state {
        case .idle: return Color.gray.opacity(0.3)
        case .selected: return .blue
        case .correct: return .green
        case .incorrect: return .red
        }
    }
}
