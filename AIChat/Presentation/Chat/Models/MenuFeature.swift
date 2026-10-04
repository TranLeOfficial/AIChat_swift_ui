//
//  Feature.swift
//  AIChat
//
//  Created by tranthanhnhan on 19/7/26.
//

import Foundation

struct MenuFeature: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let isSelected: Bool = false
}
