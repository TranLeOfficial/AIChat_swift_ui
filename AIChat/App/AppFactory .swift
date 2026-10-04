//
//  AppFactory .swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

enum AppFactory {
    static func makeChatView() -> ChatView {
        let networkService: NetworkService = URLSessionNetworkService()
        
        let repository: ChatRepository = ChatRepositoryImpl(network: networkService)
        
        let useCase: SendChatUseCase = SendChatUseCaseImpl(repository: repository)
        
        let viewModel: ChatViewModel = ChatViewModel(sendChatUseCase: useCase)
        
        return ChatView(viewModel: viewModel)
    }
}
