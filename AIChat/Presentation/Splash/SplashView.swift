//
//  SplashView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import SwiftUI

struct SplashView: View {
    @StateObject private var viewModel = SplashViewModel()
    
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: "brain.head.profile").font(.system(size: 90))
            Text("GPT Talk")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Learn • Build • Create")
                .foregroundStyle(.secondary)
            Spacer()
            ProgressView()
            Spacer().frame(height: 40)
        }
        .onAppear {
            viewModel.start()
        }
        .fullScreenCover(isPresented: $viewModel.navigateToChat) {
            AppFactory.makeChatView()
        }
    }
}

#Preview {
    SplashView()
}
