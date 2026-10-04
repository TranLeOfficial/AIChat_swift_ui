//
//  Conversations.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation

struct Conversation: Codable, Identifiable {
    let id: String
    var messages: [ChatMessage]
    var title: String {
        messages.first?.text ?? "New Chat"
    }
    var isSelected: Bool = false
}
