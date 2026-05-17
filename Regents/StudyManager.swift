import SwiftUI

enum StreakTier {
    case none, spark, warm, hot, fire, legendary
}

@Observable
class StudyManager {
    static let shared = StudyManager()

    var currentStreak: Int {
        get { UserDefaults.standard.integer(forKey: "currentStreak") }
        set { UserDefaults.standard.set(newValue, forKey: "currentStreak") }
    }

    var lastStreakDate: String {
        get { UserDefaults.standard.string(forKey: "lastStreakDate") ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: "lastStreakDate") }
    }

    var dailyAnswered: Bool {
        lastStreakDate == todayString
    }

    var dailyCorrect: Bool {
        get { UserDefaults.standard.bool(forKey: "dailyCorrect_\(todayString)") }
        set { UserDefaults.standard.set(newValue, forKey: "dailyCorrect_\(todayString)") }
    }

    var lastTopicName: String {
        get { UserDefaults.standard.string(forKey: "lastTopicName") ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: "lastTopicName") }
    }

    var lastQuestionIndex: Int {
        get { UserDefaults.standard.integer(forKey: "lastQuestionIndex") }
        set { UserDefaults.standard.set(newValue, forKey: "lastQuestionIndex") }
    }

    var lastTopicCompleted: Bool {
        get { UserDefaults.standard.bool(forKey: "lastTopicCompleted") }
        set { UserDefaults.standard.set(newValue, forKey: "lastTopicCompleted") }
    }

    // MARK: - Bio-Coins & Streak Freeze

    var bioCoins: Int {
        get { UserDefaults.standard.integer(forKey: "bioCoins") }
        set { UserDefaults.standard.set(newValue, forKey: "bioCoins") }
    }

    var streakFreezes: Int {
        get { UserDefaults.standard.integer(forKey: "streakFreezes") }
        set { UserDefaults.standard.set(newValue, forKey: "streakFreezes") }
    }

    static let freezeCost = 3

    func earnCoins(_ amount: Int) {
        bioCoins += amount
    }

    func buyStreakFreeze() -> Bool {
        guard bioCoins >= StudyManager.freezeCost else { return false }
        bioCoins -= StudyManager.freezeCost
        streakFreezes += 1
        return true
    }

    // MARK: - Streak Tier

    var streakTier: StreakTier {
        switch currentStreak {
        case 30...: return .legendary
        case 14..<30: return .fire
        case 7..<14: return .hot
        case 3..<7: return .warm
        case 1..<3: return .spark
        default: return .none
        }
    }

    var todayQuestion: Question {
        let allQuestions = QuestionBank.topics.flatMap { $0.questions }
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: .now) ?? 1
        let index = (dayOfYear - 1) % allQuestions.count
        return allQuestions[index]
    }

    func recordDailyAnswer(correct: Bool) {
        let today = todayString
        if lastStreakDate == yesterdayString || lastStreakDate.isEmpty {
            if correct {
                currentStreak += 1
            }
        } else if lastStreakDate != today {
            currentStreak = correct ? 1 : 0
        }
        dailyCorrect = correct
        lastStreakDate = today
    }

    func saveProgress(topicName: String, questionIndex: Int, completed: Bool) {
        lastTopicName = topicName
        lastQuestionIndex = questionIndex
        lastTopicCompleted = completed
    }

    func recordTopicScore(topicName: String, score: Int, total: Int) {
        let key = "topicScore_\(topicName)"
        var history = UserDefaults.standard.array(forKey: key) as? [[String: Int]] ?? []
        history.append(["score": score, "total": total])
        if history.count > 10 {
            history = Array(history.suffix(10))
        }
        UserDefaults.standard.set(history, forKey: key)
    }

    func topicPercentage(for topicName: String) -> Int? {
        let key = "topicScore_\(topicName)"
        guard let history = UserDefaults.standard.array(forKey: key) as? [[String: Int]],
              !history.isEmpty else { return nil }
        let totalScore = history.compactMap { $0["score"] }.reduce(0, +)
        let totalQuestions = history.compactMap { $0["total"] }.reduce(0, +)
        guard totalQuestions > 0 else { return nil }
        return Int(Double(totalScore) / Double(totalQuestions) * 100)
    }

    var resumeTopic: Topic? {
        guard !lastTopicName.isEmpty, !lastTopicCompleted else { return nil }
        return QuestionBank.topics.first { $0.name == lastTopicName }
    }

    private var todayString: String {
        dateString(from: .now)
    }

    private var yesterdayString: String {
        let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: .now) ?? .now
        return dateString(from: yesterday)
    }

    private func dateString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}
