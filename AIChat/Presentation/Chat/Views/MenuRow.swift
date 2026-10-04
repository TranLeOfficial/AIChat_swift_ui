//
//  MenuRow.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation
import SwiftUI

struct MenuRow: View {

    let title: String
    let icon: String

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: icon)
                .frame(width: 22)

            Text(title)

            Spacer()

        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color.clear)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
