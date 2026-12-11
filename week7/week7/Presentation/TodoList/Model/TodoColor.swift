//
//  TodoColor.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import SwiftUI

enum TodoColor: CaseIterable {
    case yellow
    case pink
    case green
    case blue
    
    init(id: Int) {
        let colors = Self.allCases
        self = colors[abs(id) % colors.count]
    }
    
    var background: Color {
        switch self {
        case .yellow: .pointYellow
        case .pink: .pointPink
        case .green: .pointGreen
        case .blue: .pointBlue
        }
    }
}
