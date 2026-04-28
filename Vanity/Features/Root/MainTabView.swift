//
//  MainTabView.swift
//  Vanity
//
//  Five-tab root: Dashboard, Governance, Initiatives, Workspace, Profile. Tab chrome uses purple
//  tint; large titles per screen for clinical-grade clarity.
//

import SwiftUI

struct MainTabView: View {
    @Environment(\.vanityTheme) private var theme

    init() {
        // UITabBarAppearance must be configured without Environment access; use shared color tokens.
        let tab = UITabBarAppearance()
        tab.configureWithOpaqueBackground()
        tab.backgroundColor = UIColor(VanityColors.surfaceElevated)
        tab.stackedLayoutAppearance.selected.iconColor = UIColor(VanityColors.accentVibrant)
        tab.stackedLayoutAppearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor(VanityColors.accentVibrant),
        ]
        tab.stackedLayoutAppearance.normal.iconColor = UIColor(VanityColors.textTertiary)
        tab.stackedLayoutAppearance.normal.titleTextAttributes = [
            .foregroundColor: UIColor(VanityColors.textTertiary),
        ]
        UITabBar.appearance().standardAppearance = tab
        UITabBar.appearance().scrollEdgeAppearance = tab
    }

    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Dashboard", systemImage: "chart.line.uptrend.xyaxis") }

            GovernanceHubView()
                .tabItem { Label("Governance", systemImage: "building.columns.fill") }

            InitiativesView()
                .tabItem { Label("Initiatives", systemImage: "heart.text.square.fill") }

            WorkspaceView()
                .tabItem { Label("Workspace", systemImage: "square.grid.2x2.fill") }

            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.crop.circle") }
        }
        .tint(theme.colors.accentVibrant)
    }
}
