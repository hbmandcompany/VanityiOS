//
//  ProfileView.swift
//  Vanity
//
//  Portfolio, credential status, notifications. Push: register device token with backend;
//  localization: wrap strings for EN/ES (Texas focus).
//

import SwiftUI

struct ProfileView: View {
    @Environment(\.vanityTheme) private var theme
    @EnvironmentObject private var dependencies: DependencyContainer

    var body: some View {
        NavigationStack {
            ZStack {
                ScreenBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacingLG) {
                        if let session = dependencies.auth.session {
                            CardSurface(accented: true) {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text(session.displayName)
                                        .font(.title2.weight(.bold))
                                        .foregroundStyle(theme.colors.textPrimary)
                                    Text(session.role.displayTitle)
                                        .font(.subheadline)
                                        .foregroundStyle(theme.colors.accentVibrant)
                                    if let email = session.email {
                                        Text(email)
                                            .font(.caption)
                                            .foregroundStyle(theme.colors.textSecondary)
                                    }
                                    if let stake = session.linkedWalletStakeAddress {
                                        Text("Wallet: \(stake)")
                                            .font(.caption2)
                                            .foregroundStyle(theme.colors.textTertiary)
                                    }
                                    Label(
                                        session.credentialVerified ? "Credentials verified" : "Verification pending",
                                        systemImage: session.credentialVerified ? "checkmark.seal.fill" : "hourglass"
                                    )
                                    .font(.caption)
                                    .foregroundStyle(session.credentialVerified ? theme.colors.success : theme.colors.warning)
                                }
                            }
                        }
                        CardSurface {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Settings")
                                    .font(.headline)
                                    .foregroundStyle(theme.colors.textPrimary)
                                Text("Placeholder: notification prefs, language (English / Español), analytics opt-out.")
                                    .font(.caption)
                                    .foregroundStyle(theme.colors.textSecondary)
                            }
                        }
                        Button(role: .destructive) {
                            Task { await dependencies.auth.signOut() }
                        } label: {
                            Text("Sign out")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(SecondaryButtonStyle())
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(theme.colors.backgroundSecondary.opacity(0.92), for: .navigationBar)
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(DependencyContainer())
        .vanityTheme()
        .preferredColorScheme(.dark)
}
