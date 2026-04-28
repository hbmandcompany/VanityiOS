//
//  InitiativeModels.swift
//  Vanity
//
//  Women's health initiative taxonomy — eight categories for browsing outcomes and funded work.
//

import Foundation

enum InitiativeCategory: String, CaseIterable, Identifiable, Codable, Sendable {
    case reproductiveHealth
    case maternalCare
    case mentalHealth
    case chronicConditions
    case preventiveCare
    case communityHealth
    case researchTrials
    case policyAdvocacy

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .reproductiveHealth: return "Reproductive Health"
        case .maternalCare: return "Maternal Care"
        case .mentalHealth: return "Mental Health"
        case .chronicConditions: return "Chronic Conditions"
        case .preventiveCare: return "Preventive Care"
        case .communityHealth: return "Community Health"
        case .researchTrials: return "Research & Trials"
        case .policyAdvocacy: return "Policy & Advocacy"
        }
    }
}

struct GovernanceEvent: Identifiable, Equatable, Sendable {
    let id: String
    var title: String
    var date: Date
    var isDeadline: Bool
}
