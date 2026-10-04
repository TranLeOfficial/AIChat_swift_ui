//
//  ChatBubbleView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import SwiftUI

struct ChatBubbleView: View {

    let message: ChatMessage

    var body: some View {

        HStack {

            if message.isUser {

                Spacer()

                Text(message.text)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 18))

            } else {

                Text(message.text)
                    .padding()
                    .foregroundColor(.primary)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                Spacer()
            }

        }
        .padding(.horizontal)
    }
}
