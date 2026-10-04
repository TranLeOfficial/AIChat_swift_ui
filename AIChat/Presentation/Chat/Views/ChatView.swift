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
    @State private var isMenuOpen = false
    @FocusState private var isTyping: Bool
    @State private var message = ""

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Nội dung chính
                    ChatContentView(message: $message, isTyping: $isTyping, conversation: viewModel.selectedConversation)
                        .frame(width: geometry.size.width,
                               height: geometry.size.height)
                    
                    // Open/Close Menu Background mờ
                    if isMenuOpen {
                        Color.black.opacity(0.35)
                            .ignoresSafeArea()
                            .onTapGesture {
                                withAnimation {
                                    isMenuOpen = false
                                }
                            }
                    }
                    
                    // Side Menu
                    SideMenuView(viewModel: viewModel)
                        .frame(width: geometry.size.width * 0.75)
                        .offset(
                            x: isMenuOpen
                            ? 0
                            : -geometry.size.width * 0.75
                        )
                }
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            isTyping = false
                            withAnimation(.easeInOut(duration: 0.25)) {
                                isMenuOpen.toggle()
                            }
                        } label: {
                            Image(systemName: "sidebar.left")
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            // viewModel.createNewConversation()
                        } label: {
                            Image(systemName: "square.and.pencil")
                                    .font(.system(size: 18, weight: .medium))
                                    .frame(width: 38, height: 38)
                                    .background(Color(.systemGray6))
                                    .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(.primary)
                    }
                }
            }
        }
    }
    
}
