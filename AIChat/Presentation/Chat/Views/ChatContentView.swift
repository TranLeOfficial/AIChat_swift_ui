//
//  ChatContentView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

struct ChatContentView: View {
    
    @Binding var message: String
    @FocusState.Binding var isTyping: Bool
    
    let conversation: Conversation?

    var body: some View {
        VStack {
            Group {
                if let conversation {
                    if conversation.messages.isEmpty {
                        EmptyChatView()
                    } else {
                        ChatListView(
                            messages: conversation.messages
                        )
                    }
                } else {
                    EmptyChatView()
                }
            }
            
            Spacer()

            ChatInputView(
                message: $message,
                isTyping: $isTyping
            ) {
                print(message)
                message = ""
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(Rectangle())
        .onTapGesture {
            isTyping = false
        }
    }
}
