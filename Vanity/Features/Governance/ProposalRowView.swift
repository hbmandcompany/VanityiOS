//
//  ProposalRowView.swift
//  Vanity
//
//  Compact row for proposal lists — accent when voting is live.
//

import SwiftUI

struct ProposalRowView: View {
    @Environment(\.vanityTheme) private var theme
    let proposal: Proposal

    var body: some View {
        CardSurface(accented: proposal.status == .voting) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(proposal.status.rawValue.uppercased())
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(theme.colors.accentVibrant)
                    Spacer()
                    Text(proposal.category.displayName)
                        .font(.caption2)
                        .foregroundStyle(theme.colors.textTertiary)
                }
                Text(proposal.title)
                    .font(.headline)
                    .foregroundStyle(theme.colors.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(proposal.summary)
                    .font(.caption)
                    .foregroundStyle(theme.colors.textSecondary)
                    .lineLimit(2)
                weightSummary
            }
        }
    }

    private var weightSummary: some View {
        HStack(spacing: 12) {
            weightChip("Q", proposal.quadraticWeightPreview)
            weightChip("CRED", proposal.credStakeholderWeight)
            weightChip("HEAL", proposal.healCategoryWeight)
        }
        .padding(.top, 4)
    }

    private func weightChip(_ label: String, _ value: Double) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption2.weight(.bold))
                .foregroundStyle(theme.colors.textTertiary)
            Text(String(format: "%.2f", value))
                .font(.caption.weight(.semibold))
                .foregroundStyle(theme.colors.textPrimary)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(theme.colors.backgroundSecondary)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}
