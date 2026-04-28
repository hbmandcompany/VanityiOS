//
//  NetworkClient.swift
//  Vanity
//
//  Thin async/await HTTP layer. Real builds point `baseURL` at the NestJS (or similar) BFF that:
//  - Indexes Cardano (Blockfrost/Koios/custom indexer)
//  - Orchestrates OAuth for Google/Microsoft/Dropbox/Monday/Expensify
//  - Never returns raw private keys; wallet signing stays in the wallet app or secure enclave flows.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case httpStatus(Int)
    case decoding(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid request URL."
        case .noData:
            return "No data returned from the server."
        case .httpStatus(let code):
            return "Request failed with status \(code)."
        case .decoding:
            return "Could not parse the server response."
        }
    }
}

protocol NetworkClientProtocol: Sendable {
    func get<T: Decodable>(_ path: String, as type: T.Type) async throws -> T
}

/// Default client: replace `baseURL` with your secure backend when available.
final class NetworkClient: NetworkClientProtocol, @unchecked Sendable {
    private let session: URLSession
    private let baseURL: URL
    private let decoder: JSONDecoder

    init(
        session: URLSession = .shared,
        baseURLString: String = "https://api.vanity.company",
        decoder: JSONDecoder = JSONDecoder()
    ) {
        guard let url = URL(string: baseURLString) else {
            preconditionFailure("Invalid base URL string: \(baseURLString)")
        }
        self.session = session
        self.baseURL = url
        self.decoder = decoder
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601
    }

    func get<T: Decodable>(_ path: String, as type: T.Type) async throws -> T {
        guard let url = URL(string: path, relativeTo: baseURL) else {
            throw NetworkError.invalidURL
        }
        let (data, response) = try await session.data(from: url)
        if let http = response as? HTTPURLResponse, !(200 ... 299).contains(http.statusCode) {
            throw NetworkError.httpStatus(http.statusCode)
        }
        guard !data.isEmpty else { throw NetworkError.noData }
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decoding(error)
        }
    }
}
