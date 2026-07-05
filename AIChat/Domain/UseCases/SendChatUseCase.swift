//
//  SendChatUseCase.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//

import Foundation

protocol SendChatUseCase {
    func execute(message: String) async throws -> ChatResponse
}
