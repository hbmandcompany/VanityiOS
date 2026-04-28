//
//  InitiativesView.swift
//  Vanity
//
//  Browse funded initiatives across eight categories. API: GET /initiatives with filters;
//  outcome reports may open in QuickLook or in-app WebView for PDF/HTML.
//

import SwiftUI

struct InitiativesView: View {
    @Environment(\.vanityTheme) private var theme

    var body: some View {
        NavigationStack {
            ZStack {
                ScreenBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacingLG) {
                        Text("Women’s health initiatives")
                            .font(.title2.weight(.semibold))
                            .foregroundStyle(theme.colors.textPrimary)
                        Text("Placeholder: load initiatives from backend; link on-chain milestones to narrative outcomes.")
                            .font(.footnote)
                            .foregroundStyle(theme.colors.textSecondary)
                        ForEach(InitiativeCategory.allCases) { category in
                            CardSurface {
                                HStack {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(category.displayName)
                                            .font(.headline)
                                            .foregroundStyle(theme.colors.textPrimary)
                                        Text("Tap to open category hub (API: /initiatives?category=\(category.rawValue)).")
                                            .font(.caption)
                                            .foregroundStyle(theme.colors.textSecondary)
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(theme.colors.accentVibrant)
                                }
                            }
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Initiatives")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(theme.colors.backgroundSecondary.opacity(0.92), for: .navigationBar)
        }
    }
}

#Preview {
    InitiativesView()
        .vanityTheme()
        .preferredColorScheme(.dark)
}
