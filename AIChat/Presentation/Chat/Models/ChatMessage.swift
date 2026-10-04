//
//  ChatMessage.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation

struct ChatMessage: Codable, Identifiable {
    let id: String
    let text: String
    let isUser: Bool
    let createdAt: Date
}
