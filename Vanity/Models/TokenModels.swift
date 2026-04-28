//
//  TokenModels.swift
//  Vanity
//
//  VNTY (protocol), CRED (reputation / clinical governance), HEAL (participation) — policy IDs
//  and decimals should come from backend config or on-chain registry, not hardcoded in release.
//

import Foundation

enum VanityTokenKind: String, CaseIterable, Identifiable, Sendable {
    case vnty
    case cred
    case heal

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .vnty: return "VNTY"
        case .cred: return "CRED"
        case .heal: return "HEAL"
        }
    }

    var displayName: String {
        switch self {
        case .vnty: return "Vanity Protocol"
        case .cred: return "Credential & Review"
        case .heal: return "Participation"
        }
    }
}

struct TokenBalance: Identifiable, Equatable, Sendable {
    var id: VanityTokenKind { kind }
    let kind: VanityTokenKind
    /// Human-readable amount; production: use Decimal + formatting.
    var amount: Decimal
    var lastSyncedAt: Date
}

struct TreasurySnapshot: Equatable, Sendable {
    var adaLovelace: Int64
    var lastUpdated: Date
    var explorerURL: URL?
}
