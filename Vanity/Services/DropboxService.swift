//
//  DropboxService.swift
//  Vanity
//
//  Use Dropbox Swift SDK with OAuth2 via backend token exchange. HIPAA: scope to BAA-covered
//  business accounts where clinical documents are stored; PHI stays encrypted in transit.
//

import Foundation

final class DropboxService: DropboxServiceProtocol, @unchecked Sendable {
    private let networkClient: NetworkClientProtocol

    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    func listSharedFolders() async throws -> [String] {
        _ = networkClient
        try await Task.sleep(nanoseconds: 200_000_000)
        return ["Governance / FY26 Q2", "Clinical protocols (redacted)", "Outcome reports"]
    }
}
