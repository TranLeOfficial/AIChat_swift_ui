//
//  ChatRepositoryImpl.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//

import Foundation

final class ChatRepositoryImpl: ChatRepository {

    private let network: NetworkService

    init(network: NetworkService) {
        self.network = network
    }

    func send(
        message: String
    ) async throws -> ChatResponse {

        let request = try ChatAPI.chat(message: message)

        return try await network.request(endpoint: request)
    }
}
