//
//  ExpensifyService.swift
//  Vanity
//
//  Expensify partner API for submit/approve flows. Deep link to native Expensify where helpful.
//

import Foundation

final class ExpensifyService: ExpensifyServiceProtocol, @unchecked Sendable {
    private let networkClient: NetworkClientProtocol

    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    func fetchOpenReports() async throws -> [String] {
        _ = networkClient
        try await Task.sleep(nanoseconds: 180_000_000)
        return ["Travel — governance retreat", "IRB workshop materials"]
    }
}
