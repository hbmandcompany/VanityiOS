//
//  GovernanceViewModel.swift
//  Vanity
//
//  Lists proposals from indexer; voting submits a partially-signed tx to wallet / hardware flow.
//  Weight breakdown: VNTY quadratic + CRED stakeholder + HEAL category — show transparent math in UI.
//

import Foundation

@MainActor
final class GovernanceViewModel: ObservableObject {
    @Published private(set) var proposals: [Proposal] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let cardano: CardanoServiceProtocol

    init(cardano: CardanoServiceProtocol) {
        self.cardano = cardano
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            proposals = try await cardano.fetchActiveProposals()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
