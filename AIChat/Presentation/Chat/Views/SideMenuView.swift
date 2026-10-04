//
//  SideMenuView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

struct SideMenuView: View {
    
    @ObservedObject var viewModel: ChatViewModel
    
    var body: some View {
        
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Features")
                        .font(.headline)
                        .padding(.horizontal)
                    ForEach(viewModel.features) { feature in
                        
                        Button {
                            
                        } label: {
                            
                            Label(feature.title,
                                  systemImage: feature.icon)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            
                        }
                        .buttonStyle(.plain)
                        
                    }
                }
                
                Divider()
                
                // MARK: - History
                VStack(alignment: .leading, spacing: 0) {
                    Text("Chat History")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    ForEach(viewModel.conversations) { conversation in
                        MenuRow(title: conversation.title, icon: "bubble.left")
                            .background(conversation.isSelected ? Color.gray.opacity(0.2) : .clear)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))

    }
}
