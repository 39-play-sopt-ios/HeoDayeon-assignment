//
//  Font+.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import SwiftUI

enum Paperlogy: String, CaseIterable {
    case thin = "Paperlogy-1Thin"
    case extraLight = "Paperlogy-2ExtraLight"
    case light = "Paperlogy-3Light"
    case regular = "Paperlogy-4Regular"
    case medium = "Paperlogy-5Medium"
    case semiBold = "Paperlogy-6SemiBold"
    case bold = "Paperlogy-7Bold"
    case extraBold = "Paperlogy-8ExtraBold"
    case black = "Paperlogy-9Black"

    static let defaultLineHeightRatio: CGFloat = 1.178
}

extension Font {
    static func paperlogy(_ weight: Paperlogy, size: CGFloat) -> Font {
        .custom(weight.rawValue, size: size)
    }
}

extension View {
    func paperlogy(_ weight: Paperlogy, _ size: CGFloat, lineHeight: CGFloat? = nil) -> some View {
        let extra = lineHeight.map { max($0 - size * Paperlogy.defaultLineHeightRatio, 0) } ?? 0
        return self
            .font(.paperlogy(weight, size: size))
            .lineSpacing(extra)
            .padding(.vertical, extra / 2)
    }
}
