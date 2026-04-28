//
//  ServiceProtocols.swift
//  Vanity
//
//  Protocol-first services enable previews and unit tests with fakes. Implementations call backend
//  BFF or third-party SDKs; never embed API secrets in the client — use OAuth + short-lived tokens.
//

import Foundation

// MARK: - Auth
// See AuthService.swift for `AuthServiceProtocol` (MainActor-bound session for SwiftUI).

// MARK: - Cardano

protocol CardanoServiceProtocol: Sendable {
    func fetchTokenBalances(stakeAddress: String) async throws -> [TokenBalance]
    func fetchTreasurySnapshot() async throws -> TreasurySnapshot
    func fetchActiveProposals() async throws -> [Proposal]
}

// MARK: - Productivity (backend-mediated)

protocol DropboxServiceProtocol: Sendable {
    func listSharedFolders() async throws -> [String]
}

protocol MondayServiceProtocol: Sendable {
    func fetchBoardTitles() async throws -> [String]
}

protocol ExpensifyServiceProtocol: Sendable {
    func fetchOpenReports() async throws -> [String]
}
