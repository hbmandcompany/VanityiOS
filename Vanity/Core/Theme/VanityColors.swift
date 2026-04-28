//
//  VanityColors.swift
//  Vanity
//
//  Central color tokens for the luxury dark SaaS aesthetic.
//  All user-facing colors should flow from here or VanityTheme for WCAG contrast consistency.
//

import SwiftUI

/// Semantic color palette: deep black/gray base with violet accents (governance / premium actions).
enum VanityColors {
    // MARK: - Surfaces
    static let backgroundDeep = Color(red: 0.039, green: 0.039, blue: 0.039) // #0A0A0A
    static let backgroundSecondary = Color(red: 0.067, green: 0.067, blue: 0.067) // #111111
    static let surfaceElevated = Color(red: 0.102, green: 0.102, blue: 0.102) // #1A1A1A
    static let surfaceCard = Color(red: 0.122, green: 0.122, blue: 0.122) // #1F1F1F
    static let borderSubtle = Color.white.opacity(0.08)
    static let borderAccent = Color(red: 0.545, green: 0.361, blue: 0.965).opacity(0.45) // purple edge

    // MARK: - Accents (governance, CTAs)
    static let accentPrimary = Color(red: 0.545, green: 0.361, blue: 0.965) // #8B5CF6
    static let accentVibrant = Color(red: 0.659, green: 0.333, blue: 0.969) // #A855F7
    static let accentGlow = Color(red: 0.659, green: 0.333, blue: 0.969).opacity(0.35)

    // MARK: - Text
    static let textPrimary = Color(red: 0.961, green: 0.961, blue: 0.961) // ~#F5F5F5
    static let textSecondary = Color(red: 0.820, green: 0.835, blue: 0.859) // ~#D1D5DB
    static let textTertiary = Color.white.opacity(0.45)

    // MARK: - Semantic
    static let success = Color(red: 0.063, green: 0.725, blue: 0.506) // #10B981
    static let danger = Color(red: 0.937, green: 0.267, blue: 0.267) // #EF4444
    static let warning = Color(red: 0.961, green: 0.620, blue: 0.043)

    // MARK: - Gradients (luxury highlights on cards / voting)
    static var heroGradient: LinearGradient {
        LinearGradient(
            colors: [
                accentPrimary.opacity(0.22),
                accentVibrant.opacity(0.08),
                Color.clear,
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static var buttonGradient: LinearGradient {
        LinearGradient(
            colors: [accentPrimary, accentVibrant],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}
