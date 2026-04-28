//
//  AuthService.swift
//  Vanity
//
//  Production: Firebase Auth, custom OIDC, or backend session cookies over TLS 1.3.
//  Biometrics gate a locally stored refresh token in Keychain — use LAContext + Secure Enclave patterns.
//  Cardano wallet auth proves control of an address; pair with backend DID resolution for roles.
//

import Foundation
import LocalAuthentication

/// Auth surface for DI; `ObservableObject` conformance is on the concrete `AuthService` type.
@MainActor
protocol AuthServiceProtocol: AnyObject {
    var session: UserSession? { get }
    func signInEmailPassword(email: String, password: String) async throws
    func signInWithBiometrics() async throws
    func beginWalletConnection() async throws
    func signOut() async
}

@MainActor
final class AuthService: ObservableObject, AuthServiceProtocol {
    @Published private(set) var session: UserSession?

    private let networkClient: NetworkClientProtocol

    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    func signInEmailPassword(email: String, password: String) async throws {
        // API call: POST /auth/login — placeholder uses sample session for development.
        _ = networkClient
        _ = password
        try await Task.sleep(nanoseconds: 400_000_000)
        session = UserSession(
            userId: "dev-user",
            displayName: email.components(separatedBy: "@").first ?? "Member",
            email: email,
            role: .clinician,
            linkedWalletStakeAddress: nil,
            credentialVerified: true
        )
    }

    func signInWithBiometrics() async throws {
        let context = LAContext()
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            throw error ?? LAError(.biometryNotAvailable)
        }
        let reason = "Unlock Vanity to access governance and health coordination tools."
        let success = try await context.evaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            localizedReason: reason
        )
        guard success else { throw LAError(.authenticationFailed) }
        try await Task.sleep(nanoseconds: 200_000_000)
        session = UserSession(
            userId: "bio-user",
            displayName: "Verified Member",
            email: nil,
            role: .patient,
            linkedWalletStakeAddress: nil,
            credentialVerified: false
        )
    }

    func beginWalletConnection() async throws {
        // Deep link to Eternl / Lace / WalletConnect — receive stake address via callback URL or SDK.
        try await Task.sleep(nanoseconds: 300_000_000)
        session = UserSession(
            userId: "wallet-user",
            displayName: "Wallet Member",
            email: nil,
            role: .donor,
            linkedWalletStakeAddress: "stake1u_example123456789",
            credentialVerified: false
        )
    }

    func signOut() async {
        session = nil
    }
}
