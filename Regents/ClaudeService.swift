import Foundation

actor ClaudeService {
    static let shared = ClaudeService()

    // ⚠️ Set your Anthropic API key here or via environment variable
    private var apiKey: String {
        ProcessInfo.processInfo.environment["ANTHROPIC_API_KEY"]
            ?? "YOUR_API_KEY_HERE"
    }

    func explainWithAnalogy(question: String, correctAnswer: String) async throws -> String {
        let url = URL(string: "https://api.anthropic.com/v1/messages")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "content-type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")

        let systemPrompt = """
            You are a friendly biology tutor for high school students preparing for the \
            NY Regents Living Environment exam. When given a question and its correct answer, \
            explain the concept in exactly one short paragraph (3-4 sentences max). \
            Always include a vivid real-world analogy that a teenager would relate to. \
            Keep language simple and conversational.
            """

        let userMessage = """
            Question: \(question)
            Correct answer: \(correctAnswer)

            Explain this concept with a real-world analogy.
            """

        let body: [String: Any] = [
            "model": "claude-sonnet-4-20250514",
            "max_tokens": 200,
            "system": systemPrompt,
            "messages": [
                ["role": "user", "content": userMessage]
            ]
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw ClaudeError.invalidResponse
        }

        guard httpResponse.statusCode == 200 else {
            let errorBody = String(data: data, encoding: .utf8) ?? "Unknown error"
            throw ClaudeError.apiError(status: httpResponse.statusCode, message: errorBody)
        }

        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
        guard let content = json?["content"] as? [[String: Any]],
              let firstBlock = content.first,
              let text = firstBlock["text"] as? String else {
            throw ClaudeError.parseFailed
        }

        return text
    }
}

enum ClaudeError: LocalizedError {
    case invalidResponse
    case apiError(status: Int, message: String)
    case parseFailed

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid response from server."
        case .apiError(let status, let message):
            if status == 401 {
                return "API key not set. Add your Anthropic API key in ClaudeService.swift."
            }
            return "API error (\(status)): \(message)"
        case .parseFailed:
            return "Could not parse the response."
        }
    }
}
