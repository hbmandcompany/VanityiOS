//
//  CardanoService.swift
//  Vanity
//
//  Reads: Blockfrost / Koios via backend BFF to avoid exposing project keys in the app.
//  Writes: build CBOR with cardano-serialization-lib (WASM/C++) bridged, or delegate to a connected
//  wallet that signs externally — never persist mnemonic or root keys in UserDefaults.
//

import Foundation

final class CardanoService: CardanoServiceProtocol, @unchecked Sendable {
    private let networkClient: NetworkClientProtocol

    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    func fetchTokenBalances(stakeAddress: String) async throws -> [TokenBalance] {
        _ = networkClient
        _ = stakeAddress
        // GET /cardano/balances?stake=... — return policy-scoped amounts for VNTY, CRED, HEAL.
        try await Task.sleep(nanoseconds: 250_000_000)
        return SampleData.tokenBalances
    }

    func fetchTreasurySnapshot() async throws -> TreasurySnapshot {
        _ = networkClient
        try await Task.sleep(nanoseconds: 200_000_000)
        return SampleData.treasury
    }

    func fetchActiveProposals() async throws -> [Proposal] {
        _ = networkClient
        try await Task.sleep(nanoseconds: 280_000_000)
        return SampleData.proposals
    }
}
