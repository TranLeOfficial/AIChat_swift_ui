//
//  AIChatApp.swift
//  AIChat
//
//  Created by tranthanhnhan on 4/7/26.
//

import SwiftUI

@main
struct AIChatApp: App {
    var body: some Scene {
        WindowGroup {
            let network = URLSessionNetworkService()

            let repository = ChatRepositoryImpl(network: network)

            let useCase = SendChatUseCaseImpl(repository: repository)

            let viewModel = ChatViewModel(sendChatUseCase: useCase)

            ChatView(viewModel: viewModel)
        }
    }
}
