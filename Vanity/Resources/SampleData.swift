//
//  SampleData.swift
//  Vanity
//
//  Development fixtures — replace with repository layer hitting CoreData/SwiftData cache + API.
//

import Foundation

enum SampleData {
    static let treasury = TreasurySnapshot(
        adaLovelace: 12_450_000_000_000,
        lastUpdated: Date(),
        explorerURL: URL(string: "https://cardanoscan.io")
    )

    static let tokenBalances: [TokenBalance] = [
        TokenBalance(kind: .vnty, amount: 14_250.5, lastSyncedAt: Date()),
        TokenBalance(kind: .cred, amount: 420, lastSyncedAt: Date()),
        TokenBalance(kind: .heal, amount: 1_080, lastSyncedAt: Date()),
    ]

    static let proposals: [Proposal] = [
        Proposal(
            id: "prop-001",
            title: "Expand community doula coverage — Central Texas",
            summary: "Allocate treasury ADA to co-fund doula visits with county partners; includes on-chain milestone attestations.",
            status: .voting,
            category: .maternalCare,
            submittedAt: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date(),
            votingEndsAt: Calendar.current.date(byAdding: .day, value: 2, to: Date()),
            onChainTxHash: nil,
            quadraticWeightPreview: 1.42,
            credStakeholderWeight: 0.88,
            healCategoryWeight: 1.05
        ),
        Proposal(
            id: "prop-002",
            title: "CRED clinical safety review — hormonal therapy registry",
            summary: "Mandatory deliberation window for CRED holders before on-chain execution of registry updates.",
            status: .deliberation,
            category: .researchTrials,
            submittedAt: Calendar.current.date(byAdding: .day, value: -2, to: Date()) ?? Date(),
            votingEndsAt: nil,
            onChainTxHash: nil,
            quadraticWeightPreview: 0.95,
            credStakeholderWeight: 1.20,
            healCategoryWeight: 0.90
        ),
        Proposal(
            id: "prop-003",
            title: "Treasury diversification — stable liquidity buffer",
            summary: "Proposal to maintain 18-month runway in approved stable assets per DAO charter.",
            status: .passed,
            category: .policyAdvocacy,
            submittedAt: Calendar.current.date(byAdding: .day, value: -30, to: Date()) ?? Date(),
            votingEndsAt: Calendar.current.date(byAdding: .day, value: -10, to: Date()),
            onChainTxHash: "ce1d…9f2a",
            quadraticWeightPreview: 2.10,
            credStakeholderWeight: 1.00,
            healCategoryWeight: 1.00
        ),
    ]

    static let events: [GovernanceEvent] = [
        GovernanceEvent(id: "e1", title: "Voting closes — prop-001", date: Calendar.current.date(byAdding: .day, value: 2, to: Date()) ?? Date(), isDeadline: true),
        GovernanceEvent(id: "e2", title: "Office hours — clinical review", date: Calendar.current.date(byAdding: .day, value: 5, to: Date()) ?? Date(), isDeadline: false),
    ]
}
