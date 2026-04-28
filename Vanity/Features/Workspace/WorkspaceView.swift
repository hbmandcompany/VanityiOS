//
//  WorkspaceView.swift
//  Vanity
//
//  Corporate command center: OAuth to Google/Microsoft, Dropbox, Monday, Expensify via backend.
//  Video: deep link `https://meet.google.com/...` or `msteams://` after calendar API schedules.
//

import SwiftUI

struct WorkspaceView: View {
    @Environment(\.vanityTheme) private var theme
    @EnvironmentObject private var dependencies: DependencyContainer

    @State private var dropboxFolders: [String] = []
    @State private var mondayBoards: [String] = []
    @State private var expensifyReports: [String] = []
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            ZStack {
                ScreenBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacingLG) {
                        intro
                        productivitySection
                        integrationsSection
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Workspace")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(theme.colors.backgroundSecondary.opacity(0.92), for: .navigationBar)
            .task { await loadIntegrations() }
        }
    }

    private var intro: some View {
        CardSurface(accented: true) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Operations hub")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(theme.colors.textPrimary)
                Text("Native SDKs authenticate through your secure BFF. PHI-bearing documents stay in approved tenants (BAA / DPA).")
                    .font(.caption)
                    .foregroundStyle(theme.colors.textSecondary)
            }
        }
    }

    private var productivitySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("Google & Microsoft")
            CardSurface {
                VStack(alignment: .leading, spacing: 10) {
                    if let docs = URL(string: "https://docs.google.com") {
                        linkRow(title: "Open Docs / Word", systemImage: "doc.text", url: docs)
                    }
                    if let sheets = URL(string: "https://sheets.google.com") {
                        linkRow(title: "Open Sheets / Excel", systemImage: "tablecells", url: sheets)
                    }
                    if let meet = URL(string: "https://meet.google.com") {
                        linkRow(title: "Meet / Teams", systemImage: "video", url: meet)
                    }
                    Text("Replace with MSAL / Google Sign-In OAuth handoff and tenant-scoped deep links.")
                        .font(.caption2)
                        .foregroundStyle(theme.colors.textTertiary)
                }
            }
        }
    }

    private var integrationsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("Files & projects")
            if isLoading {
                ProgressView().tint(theme.colors.accentVibrant)
            }
            CardSurface {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Dropbox (Swift SDK)")
                        .font(.headline)
                        .foregroundStyle(theme.colors.textPrimary)
                    ForEach(dropboxFolders, id: \.self) { name in
                        Text("· \(name)")
                            .font(.caption)
                            .foregroundStyle(theme.colors.textSecondary)
                    }
                }
            }
            CardSurface {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Monday.com (GraphQL)")
                        .font(.headline)
                        .foregroundStyle(theme.colors.textPrimary)
                    ForEach(mondayBoards, id: \.self) { name in
                        Text("· \(name)")
                            .font(.caption)
                            .foregroundStyle(theme.colors.textSecondary)
                    }
                }
            }
            CardSurface {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Expensify")
                        .font(.headline)
                        .foregroundStyle(theme.colors.textPrimary)
                    ForEach(expensifyReports, id: \.self) { name in
                        Text("· \(name)")
                            .font(.caption)
                            .foregroundStyle(theme.colors.textSecondary)
                    }
                }
            }
        }
    }

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(theme.colors.textSecondary)
    }

    private func linkRow(title: String, systemImage: String, url: URL) -> some View {
        Link(destination: url) {
            HStack {
                Label(title, systemImage: systemImage)
                    .font(.subheadline.weight(.medium))
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.caption)
            }
            .foregroundStyle(theme.colors.accentVibrant)
        }
    }

    private func loadIntegrations() async {
        isLoading = true
        defer { isLoading = false }
        do {
            async let d = dependencies.dropbox.listSharedFolders()
            async let m = dependencies.monday.fetchBoardTitles()
            async let e = dependencies.expensify.fetchOpenReports()
            dropboxFolders = try await d
            mondayBoards = try await m
            expensifyReports = try await e
        } catch {
            dropboxFolders = ["(Could not load — \(error.localizedDescription))"]
            mondayBoards = []
            expensifyReports = []
        }
    }
}

#Preview {
    WorkspaceView()
        .environmentObject(DependencyContainer())
        .vanityTheme()
        .preferredColorScheme(.dark)
}
