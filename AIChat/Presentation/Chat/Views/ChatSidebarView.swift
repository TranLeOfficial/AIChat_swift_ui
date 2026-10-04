//
//  ChatSidebarView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import SwiftUI

struct ChatSidebarView: View {

    @ObservedObject var viewModel: ChatViewModel

    var body: some View {

        List {

            Section("Features") {

                ForEach(viewModel.features) { feature in

                    Label(feature.title,
                          systemImage: feature.icon)

                }

            }

            Section("History") {

                ForEach(viewModel.conversations) { history in

                    Text(history.title)
                    
                }
            }
        }
        .navigationTitle("Menu")

    }

}
