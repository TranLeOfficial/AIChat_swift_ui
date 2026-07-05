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
