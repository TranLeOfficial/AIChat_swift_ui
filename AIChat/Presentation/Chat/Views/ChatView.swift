//
//  ChatView.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//

import Foundation
import SwiftUI

struct ChatView: View {

    @StateObject var viewModel: ChatViewModel

    var body: some View {

        VStack(spacing: 20) {

            Text(viewModel.answer)
                .frame(maxWidth: .infinity, alignment: .leading)

            TextField("Nhập câu hỏi...", text: $viewModel.message)
                .textFieldStyle(.roundedBorder)

            Button("Send") {
                viewModel.sendMessage()
            }

            if viewModel.isLoading {
                ProgressView()
            }

        }
        .padding()
    }
}
