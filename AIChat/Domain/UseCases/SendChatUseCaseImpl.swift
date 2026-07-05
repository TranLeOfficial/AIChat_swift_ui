//
//  SendChatUseCaseImpl.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//
// For now, the UseCase only calls the Repository.
// In the future, if we need to validate input, save chat history,
// or call multiple APIs at the same time, all that business logic will live here.

import Foundation

final class SendChatUseCaseImpl: SendChatUseCase {

    private let repository: ChatRepository

    init(repository: ChatRepository) {
        self.repository = repository
    }

    func execute(message: String) async throws -> ChatResponse {
        try await repository.send(message: message)
    }
}
