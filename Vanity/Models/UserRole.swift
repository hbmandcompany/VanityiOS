//
//  UserRole.swift
//  Vanity
//
//  Role-based access drives tab visibility, governance powers (e.g. CRED clinical review), and
//  backend authorization. Align with JWT claims / Verifiable Credentials from the identity layer.
//

import Foundation

enum UserRole: String, CaseIterable, Identifiable, Codable, Sendable {
    case patient
    case clinician
    case researcher
    case donor
    case administrator

    var id: String { rawValue }

    var displayTitle: String {
        switch self {
        case .patient: return "Patient"
        case .clinician: return "Clinician"
        case .researcher: return "Researcher"
        case .donor: return "Donor"
        case .administrator: return "Administrator"
        }
    }
}

struct UserSession: Equatable, Sendable {
    var userId: String
    var displayName: String
    var email: String?
    var role: UserRole
    /// Stake addresses or wallet handles — never store private keys in-app.
    var linkedWalletStakeAddress: String?
    var credentialVerified: Bool
}
