//
//  Proposal.swift
//  Vanity
//
//  Governance proposals: off-chain metadata often pinned to IPFS; on-chain anchor is the source
//  of truth for vote tally and execution. Replace sample fields with indexer schema from backend.
//

import Foundation

enum ProposalStatus: String, Codable, Sendable, CaseIterable {
    case draft
    case deliberation
    case voting
    case passed
    case rejected
    case executed
}

struct Proposal: Identifiable, Equatable, Hashable, Sendable {
    let id: String
    var title: String
    var summary: String
    var status: ProposalStatus
    var category: InitiativeCategory
    var submittedAt: Date
    var votingEndsAt: Date?
    /// On-chain transaction id when vote is recorded (placeholder until Cardano integration).
    var onChainTxHash: String?
    var quadraticWeightPreview: Double
    var credStakeholderWeight: Double
    var healCategoryWeight: Double
}
