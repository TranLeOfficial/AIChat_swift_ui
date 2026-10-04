//
//  ChatViewModel.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//

import Foundation
import Combine

@MainActor
final class ChatViewModel: ObservableObject {

    @Published var message = ""
    @Published var answer = ""
    @Published var isLoading = false
    
    @Published var features: [MenuFeature] = [
        MenuFeature(title: "AI Chat", icon: "message"),
        MenuFeature(title: "Translate", icon: "globe"),
        MenuFeature(title: "Summarize", icon: "doc.text"),
        MenuFeature(title: "OCR", icon: "camera"),
        MenuFeature(title: "Voice", icon: "mic")
    ]
    
    var conversations: [Conversation] = []
    var selectedConversationID: String?
    var selectedConversation: Conversation? {
        conversations.first {
            $0.id == selectedConversationID
        }
    }

    private let sendChatUseCase: SendChatUseCase

    init(sendChatUseCase: SendChatUseCase) {
        self.sendChatUseCase = sendChatUseCase
    }

    func sendMessage() {

        guard !message.isEmpty else {
            return
        }

        let text = message

        Task {

            isLoading = true

            defer {
                isLoading = false
            }
            do {
                let response = try await sendChatUseCase.execute(message: text)
                answer = response.answer
            } catch {
                let nsError = error as NSError
                answer = nsError.localizedDescription
            }
        }
    }
}
