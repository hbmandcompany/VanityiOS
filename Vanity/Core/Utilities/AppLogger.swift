//
//  AppLogger.swift
//  Vanity
//
//  Lightweight logging; swap implementation for OSLog or a privacy-aware analytics pipeline.
//

import Foundation
import os.log

enum AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "company.vanity.Vanity"

    static func debug(_ message: String, category: String = "default") {
        let log = OSLog(subsystem: subsystem, category: category)
        os_log("%{public}@", log: log, type: .debug, message)
    }

    static func governance(_ message: String) {
        let log = OSLog(subsystem: subsystem, category: "governance")
        os_log("%{public}@", log: log, type: .info, message)
    }
}
