import SwiftUI

struct ContentView: View {
    @StateObject private var chatVM = ChatViewModel()

    var body: some View {
        VStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(chatVM.messages) { msg in
                        HStack {
                            if msg.role == .user { Spacer() }
                            Text(msg.text)
                                .padding()
                                .background(msg.role == .user ? Color.blue.opacity(0.3) : Color.gray.opacity(0.2))
                                .cornerRadius(10)
                            if msg.role == .assistant { Spacer() }
                        }
                    }
                }
                .padding()
            }

            HStack {
                TextField("Écris ton message...", text: $chatVM.inputText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Envoyer") {
                    chatVM.sendMessage()
                }
                .padding(.leading, 4)
            }
            .padding()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
