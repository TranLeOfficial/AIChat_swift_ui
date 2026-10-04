//
//  ChatInputView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

struct ChatInputView: View {

    @Binding var message: String
    @FocusState.Binding var isTyping: Bool
    
    var onSend: () -> Void

    var body: some View {

        HStack(spacing: 12) {

            TextField("Nhập tin nhắn...", text: $message, axis: .vertical)
                .lineLimit(1...5)
                .focused($isTyping)

            Button {
                onSend()
            } label: {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 28))
            }
            .disabled(message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(.systemGray6))
        )
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}
