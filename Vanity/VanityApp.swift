//
//  VanityApp.swift
//  Vanity
//
//  Application entry. Enforces dark luxury chrome at the window level; injects dependency graph.
//

import SwiftUI

@main
struct VanityApp: App {
    @StateObject private var dependencies = DependencyContainer()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(dependencies)
                .vanityTheme(.luxuryDark)
                .preferredColorScheme(.dark)
        }
    }
}
