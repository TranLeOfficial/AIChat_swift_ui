//
//  EmptyChatView.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

struct EmptyChatView: View {

    var body: some View {

        VStack(spacing: 12) {

            Image(systemName: "sparkles")
                .font(.system(size: 40))

            Text("How can I help you?")
                .font(.title2)
                .fontWeight(.semibold)

        }
        .frame(maxWidth: .infinity,
               maxHeight: .infinity)
    }
}
