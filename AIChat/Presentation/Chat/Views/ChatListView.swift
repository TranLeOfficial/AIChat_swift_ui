//
//  ChatListView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

struct ChatListView: View {

    let messages: [ChatMessage]

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(messages) { message in
                    ChatBubbleView(message: message)
                }
            }
            .padding(.vertical)
        }
    }
}
