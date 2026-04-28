//
//  PrimaryButtonStyle.swift
//  Vanity
//
//  Primary CTA — gradient fill; secondary uses outline for calm hierarchy.
//

import SwiftUI

struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.vanityTheme) private var theme
    var isLoading: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.semibold))
            .foregroundStyle(theme.colors.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: theme.cornerRadiusButton, style: .continuous)
                    .fill(theme.colors.buttonGradient)
                    .opacity(configuration.isPressed ? 0.88 : 1)
            )
            .overlay {
                if isLoading {
                    ProgressView()
                        .tint(theme.colors.textPrimary)
                }
            }
            .animation(.spring(response: 0.35, dampingFraction: 0.82), value: configuration.isPressed)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    @Environment(\.vanityTheme) private var theme

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.medium))
            .foregroundStyle(theme.colors.textSecondary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: theme.cornerRadiusButton, style: .continuous)
                    .strokeBorder(theme.colors.borderSubtle, lineWidth: 1)
                    .background(
                        RoundedRectangle(cornerRadius: theme.cornerRadiusButton, style: .continuous)
                            .fill(theme.colors.surfaceElevated.opacity(configuration.isPressed ? 0.9 : 0.55))
                    )
            )
    }
}
