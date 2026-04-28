//
//  DashboardViewModel.swift
//  Vanity
//
//  Aggregates Cardano-indexed treasury + token state with upcoming governance events.
//  Combine publishers can fan-in multiple services; here we keep structured concurrency only.
//

import Foundation

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published private(set) var tokens: [TokenBalance] = []
    @Published private(set) var treasury: TreasurySnapshot?
    @Published private(set) var proposals: [Proposal] = []
    @Published private(set) var events: [GovernanceEvent] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let cardano: CardanoServiceProtocol

    init(cardano: CardanoServiceProtocol) {
        self.cardano = cardano
    }

    func load(stakeAddress: String?) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            treasury = try await cardano.fetchTreasurySnapshot()
            proposals = try await cardano.fetchActiveProposals()
            events = SampleData.events
            let address = stakeAddress ?? "stake1u_placeholder_for_dev"
            tokens = try await cardano.fetchTokenBalances(stakeAddress: address)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
