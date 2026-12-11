//
//  TodoColor.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import SwiftUI

enum TodoColor: CaseIterable {
    case red
    case yellow
    case orange
    case green
    case blue
    
    init(id: Int) {
        let colors = Self.allCases
        self = colors[abs(id) % colors.count]
    }
    
    var background: Color {
        switch self {
        case .red: .pointRed
        case .yellow: .pointYellow
        case .orange: .pointOrange
        case .green: .pointGreen
        case .blue: .pointBlue
        }
    }
}
