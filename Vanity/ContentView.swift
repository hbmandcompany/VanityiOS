//
//  ContentView.swift
//  Vanity
//
//  Root router: unauthenticated users see onboarding/auth; authenticated users enter tab shell.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var dependencies: DependencyContainer

    var body: some View {
        Group {
            if dependencies.auth.session != nil {
                MainTabView()
            } else {
                AuthenticationView()
            }
        }
        .animation(.easeInOut(duration: 0.28), value: dependencies.auth.session != nil)
    }
}

#Preview {
    ContentView()
        .environmentObject(DependencyContainer())
        .vanityTheme()
        .preferredColorScheme(.dark)
}
