//
//  DashboardView.swift
//  Vanity
//
//  At-a-glance governance power + operational pulse: tokens, treasury, active proposals, deadlines.
//

import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var dependencies: DependencyContainer

    var body: some View {
        DashboardViewBody(viewModel: dependencies.dashboardViewModel)
            .environmentObject(dependencies)
    }
}

private struct DashboardViewBody: View {
    @Environment(\.vanityTheme) private var theme
    @EnvironmentObject private var dependencies: DependencyContainer
    @ObservedObject var viewModel: DashboardViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                ScreenBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacingLG) {
                        header
                        if let error = viewModel.errorMessage {
                            CardSurface(accented: true) {
                                Text(error)
                                    .foregroundStyle(theme.colors.danger)
                                    .font(.subheadline)
                            }
                        }
                        tokenSection
                        treasurySection
                        proposalsSection
                        eventsSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                }
                .refreshable { await refresh() }
            }
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(theme.colors.backgroundSecondary.opacity(0.92), for: .navigationBar)
            .task { await refresh() }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Overview")
                .font(.title2.weight(.semibold))
                .foregroundStyle(theme.colors.textPrimary)
            Text("Balances and treasury data sync via Cardano indexers; productivity tasks live under Workspace.")
                .font(.footnote)
                .foregroundStyle(theme.colors.textSecondary)
        }
    }

    private var tokenSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Token balances")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(viewModel.tokens) { token in
                    CardSurface(accented: token.kind == .vnty) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(token.kind.symbol)
                                .font(.caption.weight(.bold))
                                .foregroundStyle(theme.colors.accentVibrant)
                            Text(formattedAmount(token.amount))
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(theme.colors.textPrimary)
                            Text(token.kind.displayName)
                                .font(.caption2)
                                .foregroundStyle(theme.colors.textTertiary)
                        }
                    }
                }
            }
        }
    }

    private var treasurySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Treasury")
            CardSurface(accented: true) {
                if let treasury = viewModel.treasury {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(formattedAda(treasury.adaLovelace))
                            .font(.title2.weight(.bold))
                            .foregroundStyle(theme.colors.textPrimary)
                        Text("Last updated \(treasury.lastUpdated.formatted(date: .abbreviated, time: .shortened))")
                            .font(.caption)
                            .foregroundStyle(theme.colors.textSecondary)
                        if let url = treasury.explorerURL {
                            Link("View on explorer", destination: url)
                                .font(.subheadline.weight(.semibold))
                                .tint(theme.colors.accentVibrant)
                        }
                    }
                } else {
                    ProgressView()
                        .tint(theme.colors.accentVibrant)
                }
            }
        }
    }

    private var proposalsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Active proposals")
            ForEach(viewModel.proposals.filter { $0.status == .voting || $0.status == .deliberation }) { proposal in
                CardSurface {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(proposal.title)
                            .font(.headline)
                            .foregroundStyle(theme.colors.textPrimary)
                        Text(proposal.summary)
                            .font(.caption)
                            .foregroundStyle(theme.colors.textSecondary)
                            .lineLimit(2)
                        statusPill(proposal.status)
                    }
                }
            }
        }
    }

    private var eventsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Upcoming")
            ForEach(viewModel.events) { event in
                CardSurface {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(event.title)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(theme.colors.textPrimary)
                            Text(event.date.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundStyle(theme.colors.textSecondary)
                        }
                        Spacer()
                        if event.isDeadline {
                            Text("Deadline")
                                .font(.caption2.weight(.bold))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(theme.colors.accentPrimary.opacity(0.2))
                                .foregroundStyle(theme.colors.accentVibrant)
                                .clipShape(Capsule())
                        }
                    }
                }
            }
        }
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(theme.colors.textSecondary)
    }

    private func statusPill(_ status: ProposalStatus) -> some View {
        Text(status.rawValue.capitalized)
            .font(.caption2.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(theme.colors.surfaceElevated)
            .foregroundStyle(theme.colors.accentVibrant)
            .clipShape(Capsule())
    }

    private func formattedAmount(_ amount: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        return formatter.string(from: amount as NSDecimalNumber) ?? "\(amount)"
    }

    private func formattedAda(_ lovelace: Int64) -> String {
        let ada = Decimal(lovelace) / 1_000_000
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        let num = formatter.string(from: ada as NSDecimalNumber) ?? "\(ada)"
        return "\(num) ADA"
    }

    private func refresh() async {
        await viewModel.load(stakeAddress: dependencies.auth.session?.linkedWalletStakeAddress)
    }
}

#Preview {
    DashboardView()
        .environmentObject(DependencyContainer())
        .vanityTheme()
        .preferredColorScheme(.dark)
}
