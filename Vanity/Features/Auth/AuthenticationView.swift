//
//  AuthenticationView.swift
//  Vanity
//
//  Sign-in shell: email/password (Firebase/backend), biometric re-auth, Cardano wallet handoff.
//  Production: Keychain for refresh tokens; rate limiting; device attestation as required by policy.
//

import SwiftUI

struct AuthenticationView: View {
    @Environment(\.vanityTheme) private var theme
    @EnvironmentObject private var dependencies: DependencyContainer

    @State private var email = ""
    @State private var password = ""
    @State private var isBusy = false
    @State private var errorMessage: String?

    var body: some View {
        ZStack {
            ScreenBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: theme.spacingLG) {
                    header
                    CardSurface(accented: true) {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Secure sign-in")
                                .font(.title2.weight(.semibold))
                                .foregroundStyle(theme.colors.textPrimary)
                            Text("Vanity coordinates women’s health governance and operations under HIPAA-aware practices. Your keys stay in your wallet; we never store mnemonics.")
                                .font(.subheadline)
                                .foregroundStyle(theme.colors.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    credentialsSection
                    walletAndBiometrySection
                    legalFooter
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 28)
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Vanity")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(theme.colors.textPrimary)
            Text("by Vanity.company · Hated By Many LLC")
                .font(.footnote.weight(.medium))
                .foregroundStyle(theme.colors.textTertiary)
        }
    }

    private var credentialsSection: some View {
        CardSurface {
            VStack(alignment: .leading, spacing: 14) {
                labeledField(title: "Email") {
                    TextField("you@organization.org", text: $email)
                        .textContentType(.username)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .padding(12)
                        .background(theme.colors.backgroundSecondary)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .foregroundStyle(theme.colors.textPrimary)
                }
                labeledField(title: "Password") {
                    SecureField("Required", text: $password)
                        .textContentType(.password)
                        .padding(12)
                        .background(theme.colors.backgroundSecondary)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .foregroundStyle(theme.colors.textPrimary)
                }
                if let errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(theme.colors.danger)
                }
                Button(action: { Task { await signInEmail() } }) {
                    Text("Continue")
                }
                .buttonStyle(PrimaryButtonStyle(isLoading: isBusy))
                .disabled(isBusy || email.isEmpty || password.isEmpty)
            }
        }
    }

    private var walletAndBiometrySection: some View {
        VStack(spacing: 12) {
            Button(action: { Task { await walletConnect() } }) {
                Label("Connect Cardano wallet", systemImage: "link.circle.fill")
            }
            .buttonStyle(SecondaryButtonStyle())
            .disabled(isBusy)

            Button(action: { Task { await biometry() } }) {
                Label("Use Face ID / Touch ID", systemImage: "faceid")
            }
            .buttonStyle(SecondaryButtonStyle())
            .disabled(isBusy)
        }
    }

    private var legalFooter: some View {
        Text("By continuing you agree to organizational policies and applicable telehealth / research consent flows. Governance actions are logged for audit.")
            .font(.caption)
            .foregroundStyle(theme.colors.textTertiary)
            .padding(.top, 8)
    }

    private func labeledField<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(theme.colors.textSecondary)
            content()
        }
    }

    private func signInEmail() async {
        isBusy = true
        errorMessage = nil
        defer { isBusy = false }
        do {
            try await dependencies.auth.signInEmailPassword(email: email, password: password)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func biometry() async {
        isBusy = true
        errorMessage = nil
        defer { isBusy = false }
        do {
            try await dependencies.auth.signInWithBiometrics()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func walletConnect() async {
        isBusy = true
        errorMessage = nil
        defer { isBusy = false }
        do {
            try await dependencies.auth.beginWalletConnection()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

#Preview {
    AuthenticationView()
        .environmentObject(DependencyContainer())
        .vanityTheme()
        .preferredColorScheme(.dark)
}
