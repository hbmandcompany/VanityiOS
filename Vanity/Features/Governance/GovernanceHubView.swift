//
//  GovernanceHubView.swift
//  Vanity
//
//  Governance Hub landing: browse proposals, navigate to deliberation/vote surfaces.
//  CRED holders: gate clinical safety review behind role check from session / VC claims.
//

import SwiftUI

struct GovernanceHubView: View {
    @Environment(\.vanityTheme) private var theme
    @EnvironmentObject private var dependencies: DependencyContainer

    var body: some View {
        GovernanceHubBody(viewModel: dependencies.governanceViewModel)
            .environmentObject(dependencies)
    }
}

private struct GovernanceHubBody: View {
    @Environment(\.vanityTheme) private var theme
    @EnvironmentObject private var dependencies: DependencyContainer
    @ObservedObject var viewModel: GovernanceViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                ScreenBackground()
                Group {
                    if viewModel.isLoading && viewModel.proposals.isEmpty {
                        ProgressView()
                            .tint(theme.colors.accentVibrant)
                    } else {
                        List {
                            Section {
                                clinicalReviewBanner
                            }
                            Section("Active proposals") {
                                ForEach(viewModel.proposals) { proposal in
                                    NavigationLink(value: proposal) {
                                        ProposalRowView(proposal: proposal)
                                            .listRowInsets(EdgeInsets(top: 8, leading: 4, bottom: 8, trailing: 4))
                                            .listRowBackground(Color.clear)
                                    }
                                }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle("Governance")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(theme.colors.backgroundSecondary.opacity(0.92), for: .navigationBar)
            .navigationDestination(for: Proposal.self) { proposal in
                ProposalDetailView(proposal: proposal)
            }
            .refreshable { await viewModel.load() }
            .task { await viewModel.load() }
        }
    }

    @ViewBuilder
    private var clinicalReviewBanner: some View {
        if dependencies.auth.session?.role == .clinician || dependencies.auth.session?.role == .administrator {
            CardSurface(accented: true) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Clinical safety review")
                        .font(.headline)
                        .foregroundStyle(theme.colors.textPrimary)
                    Text("CRED-weighted review queue connects to backend deliberation threads. Tap a proposal to comment and escalate.")
                        .font(.caption)
                        .foregroundStyle(theme.colors.textSecondary)
                }
            }
            .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
            .listRowBackground(Color.clear)
        }
    }
}

#Preview {
    GovernanceHubView()
        .environmentObject(DependencyContainer())
        .vanityTheme()
        .preferredColorScheme(.dark)
}
