//
//  MondayService.swift
//  Vanity
//
//  Monday.com GraphQL API — boards map to funded initiatives; items are operational tasks.
//  Prefer server-side queries with stored API tokens; mobile receives scoped summaries only.
//

import Foundation

final class MondayService: MondayServiceProtocol, @unchecked Sendable {
    private let networkClient: NetworkClientProtocol

    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    func fetchBoardTitles() async throws -> [String] {
        _ = networkClient
        try await Task.sleep(nanoseconds: 220_000_000)
        return ["Maternal care pilot — Austin", "CRED review queue", "Community health workers"]
    }
}
