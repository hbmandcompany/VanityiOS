//
//  CardSurface.swift
//  Vanity
//
//  Luxury card: elevated surface, hairline border, optional purple rim when `accented`.
//

import SwiftUI

struct CardSurface<Content: View>: View {
    @Environment(\.vanityTheme) private var theme
    var accented: Bool = false
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(theme.spacingMD)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: theme.cornerRadiusCard, style: .continuous)
                    .fill(theme.colors.surfaceCard)
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.cornerRadiusCard, style: .continuous)
                            .strokeBorder(
                                accented ? theme.colors.borderAccent : theme.colors.borderSubtle,
                                lineWidth: accented ? 1 : 0.5
                            )
                    )
                    .shadow(color: theme.colors.accentGlow.opacity(accented ? 0.45 : 0.12), radius: accented ? 18 : 8, y: 4)
            )
    }
}
