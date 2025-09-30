import Foundation

@MainActor
class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var inputText: String = ""

    // TODO: ajouter le runtime LLM plus tard
    func sendMessage() {
        let userMessage = ChatMessage(role: .user, text: inputText)
        messages.append(userMessage)
        inputText = ""

        // placeholder réponse automatique pour le MVP
        Task {
            try await Task.sleep(nanoseconds: 500_000_000) // 0.5 sec
            let response = "Réponse simulée 🤖"
            messages.append(ChatMessage(role: .assistant, text: response))
        }
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let role: Role
    let text: String

    enum Role {
        case user, assistant
    }
}
