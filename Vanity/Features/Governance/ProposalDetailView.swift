//
//  ProposalDetailView.swift
//  Vanity
//
//  Voting UI: displays weight formula preview; signing routes to wallet app.
//  API: POST /governance/votes with intent; receive CBOR; wallet completes signatures.
//

import SwiftUI

struct ProposalDetailView: View {
    @Environment(\.vanityTheme) private var theme
    let proposal: Proposal
    @State private var voteChoice: VoteChoice?
    @State private var isSubmitting = false
    @State private var feedback: String?

    enum VoteChoice: String, CaseIterable, Hashable {
        case yes
        case no
        case abstain
    }

    var body: some View {
        ZStack {
            ScreenBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: theme.spacingLG) {
                    header
                    weightSection
                    voteSection
                    if let feedback {
                        Text(feedback)
                            .font(.footnote)
                            .foregroundStyle(theme.colors.success)
                    }
                }
                .padding(20)
            }
        }
        .navigationTitle("Proposal")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(theme.colors.backgroundSecondary.opacity(0.92), for: .navigationBar)
    }

    private var header: some View {
        CardSurface(accented: true) {
            VStack(alignment: .leading, spacing: 10) {
                Text(proposal.title)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(theme.colors.textPrimary)
                Text(proposal.summary)
                    .font(.subheadline)
                    .foregroundStyle(theme.colors.textSecondary)
                if let end = proposal.votingEndsAt {
                    Text("Voting ends \(end.formatted(date: .abbreviated, time: .shortened))")
                        .font(.caption)
                        .foregroundStyle(theme.colors.textTertiary)
                }
                if let tx = proposal.onChainTxHash {
                    Text("On-chain: \(tx)")
                        .font(.caption2)
                        .foregroundStyle(theme.colors.accentVibrant)
                }
            }
        }
    }

    private var weightSection: some View {
        CardSurface {
            VStack(alignment: .leading, spacing: 12) {
                Text("Your weight preview")
                    .font(.headline)
                    .foregroundStyle(theme.colors.textPrimary)
                Text("Final tally combines quadratic VNTY stake, CRED multi-stakeholder governance, and HEAL participation for this category. Server validates against indexer state.")
                    .font(.caption)
                    .foregroundStyle(theme.colors.textSecondary)
                VStack(alignment: .leading, spacing: 8) {
                    row("Quadratic (VNTY)", proposal.quadraticWeightPreview)
                    row("CRED stakeholder", proposal.credStakeholderWeight)
                    row("HEAL category", proposal.healCategoryWeight)
                }
            }
        }
    }

    private func row(_ title: String, _ value: Double) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(theme.colors.textSecondary)
            Spacer()
            Text(String(format: "%.2f", value))
                .foregroundStyle(theme.colors.textPrimary)
                .font(.body.weight(.semibold))
        }
        .font(.subheadline)
    }

    private var voteSection: some View {
        CardSurface {
            VStack(alignment: .leading, spacing: 14) {
                Text("Cast vote")
                    .font(.headline)
                    .foregroundStyle(theme.colors.textPrimary)
                HStack(spacing: 10) {
                    ForEach(VoteChoice.allCases, id: \.self) { choice in
                        Button {
                            voteChoice = choice
                        } label: {
                            Text(choice.rawValue.capitalized)
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .fill(voteChoice == choice ? theme.colors.accentPrimary.opacity(0.35) : theme.colors.backgroundSecondary)
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .strokeBorder(
                                            voteChoice == choice ? theme.colors.borderAccent : theme.colors.borderSubtle,
                                            lineWidth: 1
                                        )
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                Button(action: { Task { await submit() } }) {
                    Text("Sign with wallet")
                }
                .buttonStyle(PrimaryButtonStyle(isLoading: isSubmitting))
                .disabled(voteChoice == nil || isSubmitting)
                Text("No keys are exported. The wallet app signs the transaction built by your Vanity backend.")
                    .font(.caption2)
                    .foregroundStyle(theme.colors.textTertiary)
            }
        }
    }

    private func submit() async {
        guard voteChoice != nil else { return }
        isSubmitting = true
        defer { isSubmitting = false }
        // Placeholder: open WalletConnect / URL scheme to wallet; await callback.
        try? await Task.sleep(nanoseconds: 600_000_000)
        feedback = "Vote intent recorded — complete signing in your wallet."
    }
}
