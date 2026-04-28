//
//  VanityTheme.swift
//  Vanity
//
//  Injected via Environment for consistent luxury styling. Prefer this over ad-hoc colors.
//  `preferredColorScheme(.dark)` is set at the app root; theme assumes dark backgrounds.
//

import SwiftUI

struct VanityTheme: Sendable {
    let colors: VanityColors.Type
    let cornerRadiusCard: CGFloat
    let cornerRadiusButton: CGFloat
    let spacingMD: CGFloat
    let spacingLG: CGFloat

    static let luxuryDark = VanityTheme(
        colors: VanityColors.self,
        cornerRadiusCard: 18,
        cornerRadiusButton: 14,
        spacingMD: 16,
        spacingLG: 24
    )
}

private struct VanityThemeKey: EnvironmentKey {
    static let defaultValue: VanityTheme = .luxuryDark
}

extension EnvironmentValues {
    var vanityTheme: VanityTheme {
        get { self[VanityThemeKey.self] }
        set { self[VanityThemeKey.self] = newValue }
    }
}

extension View {
    func vanityTheme(_ theme: VanityTheme = .luxuryDark) -> some View {
        environment(\.vanityTheme, theme)
    }
}
