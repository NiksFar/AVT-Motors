//
//  LoginView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 25.10.26.
//


import SwiftUI

struct LoginView: View {

    @Bindable var authViewModel: AuthViewModel

    @State private var isRegistration = false
    @State private var isPasswordVisible = false
    @State private var isLoading = false

    private let accentColor = Color(red: 0.24, green: 0.82, blue: 0.88)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.12, blue: 0.22),
                    Color(red: 0.07, green: 0.21, blue: 0.33),
                    Color(red: 0.03, green: 0.09, blue: 0.17)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 32) {

                    // MARK: - Logo

                    VStack(spacing: 16) {
                        Image(systemName: "truck.box.fill")
                            .font(.system(size: 52))
                            .foregroundStyle(accentColor)
                            .frame(width: 100, height: 100)
                            .background(
                                Circle()
                                    .fill(accentColor.opacity(0.12))
                            )

                        Text("AVT MOTORS")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .tracking(3)
                            .foregroundStyle(.white)

                        Text("Ihr zuverlässiger Servicepartner")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.65))
                    }

                    // MARK: - Login Form

                    VStack(alignment: .leading, spacing: 24) {

                        VStack(alignment: .leading, spacing: 8) {
                            Text(isRegistration ? "Konto erstellen" : "Willkommen zurück")
                                .font(.title2.bold())
                                .foregroundStyle(.white)

                            Text(isRegistration
                                 ? "Registrieren Sie sich, um Servicetermine zu buchen."
                                 : "Melden Sie sich an, um Ihren Service zu verwalten.")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.65))
                        }

                        VStack(alignment: .leading, spacing: 18) {

                            // MARK: Email

                            VStack(alignment: .leading, spacing: 8) {
                                Text("E-Mail")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(.white.opacity(0.85))

                                HStack(spacing: 12) {
                                    Image(systemName: "envelope")
                                        .foregroundStyle(accentColor)

                                    TextField("name@example.com", text: $authViewModel.email)
                                        .textContentType(.emailAddress)
                                        .keyboardType(.emailAddress)
                                        .textInputAutocapitalization(.never)
                                        .autocorrectionDisabled()
                                        .foregroundStyle(.white)
                                        .tint(accentColor)
                                }
                                .padding(16)
                                .background(.white.opacity(0.08))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }

                            // MARK: Password

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Passwort")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(.white.opacity(0.85))

                                HStack(spacing: 12) {
                                    Image(systemName: "lock")
                                        .foregroundStyle(accentColor)

                                    Group {
                                        if isPasswordVisible {
                                            TextField("Passwort", text: $authViewModel.password)
                                        } else {
                                            SecureField("Passwort", text: $authViewModel.password)
                                        }
                                    }
                                    .textContentType(isRegistration ? .newPassword : .password)
                                    .foregroundStyle(.white)
                                    .tint(accentColor)

                                    Button {
                                        isPasswordVisible.toggle()
                                    } label: {
                                        Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                                            .foregroundStyle(.white.opacity(0.6))
                                    }
                                    .accessibilityLabel(
                                        isPasswordVisible ? "Passwort verbergen" : "Passwort anzeigen"
                                    )
                                }
                                .padding(16)
                                .background(.white.opacity(0.08))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                        }

                        // MARK: Error Message

                        if let errorMessage = authViewModel.errorMessage {
                            Label(errorMessage, systemImage: "exclamationmark.circle")
                                .font(.footnote)
                                .foregroundStyle(.red)
                        }

                        // MARK: Submit Button

                        Button {
                            Task {
                                isLoading = true
                                defer { isLoading = false }

                                if isRegistration {
                                    await authViewModel.signUp()
                                } else {
                                    await authViewModel.signIn()
                                }
                            }
                        } label: {
                            HStack(spacing: 10) {
                                if isLoading {
                                    ProgressView()
                                        .tint(.black)
                                } else {
                                    Text(isRegistration ? "Registrieren" : "Anmelden")
                                    Image(systemName: "arrow.right")
                                }
                            }
                            .font(.headline)
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .disabled(
                            isLoading ||
                            authViewModel.email.isEmpty ||
                            authViewModel.password.isEmpty
                        )
                        .opacity(
                            isLoading ||
                            authViewModel.email.isEmpty ||
                            authViewModel.password.isEmpty ? 0.6 : 1
                        )

                        // MARK: Switch Login / Register

                        HStack(spacing: 5) {
                            Text(isRegistration
                                 ? "Bereits ein Konto?"
                                 : "Noch kein Konto?")
                                .foregroundStyle(.white.opacity(0.65))

                            Button(isRegistration ? "Anmelden" : "Registrieren") {
                                withAnimation {
                                    isRegistration.toggle()
                                    authViewModel.errorMessage = nil
                                }
                            }
                            .fontWeight(.semibold)
                            .foregroundStyle(accentColor)
                        }
                        .font(.subheadline)
                        .frame(maxWidth: .infinity)
                    }
                    .padding(24)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(.white.opacity(0.06))
                            .strokeBorder(.white.opacity(0.12), lineWidth: 1)
                    )

                    Text("AVT Motors · Service Management")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.4))
                }
                .frame(maxWidth: 440)
                .padding(.horizontal, 20)
                .padding(.vertical, 36)
                .frame(maxWidth: .infinity)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }
}


#Preview {
    LoginView(authViewModel: AuthViewModel())
}
