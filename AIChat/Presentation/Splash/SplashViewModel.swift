//
//  SplashViewModel.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import Combine

@MainActor
final class SplashViewModel: ObservableObject {
    @Published var navigateToChat: Bool = false
    
    func start() {
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(3))
            navigateToChat = true
        }
    }
}
