//
//  ChatRepository.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//
// The ViewModel only knows about the repository (In other words, it depends on the Repository)
// But it doesn't know anything about the API, HTTP, or URLSession.

import Foundation

protocol ChatRepository {

    func send(
        message: String
    ) async throws -> ChatResponse
}
