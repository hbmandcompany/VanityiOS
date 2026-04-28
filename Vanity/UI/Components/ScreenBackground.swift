//
//  ScreenBackground.swift
//  Vanity
//
//  Full-screen gradient wash for depth without clutter.
//

import SwiftUI

struct ScreenBackground: View {
    @Environment(\.vanityTheme) private var theme

    var body: some View {
        ZStack {
            theme.colors.backgroundDeep
            RadialGradient(
                colors: [
                    theme.colors.accentPrimary.opacity(0.12),
                    theme.colors.backgroundSecondary.opacity(0.4),
                    .clear,
                ],
                center: .topLeading,
                startRadius: 40,
                endRadius: 420
            )
            .blendMode(.plusLighter)
        }
        .ignoresSafeArea()
    }
}
