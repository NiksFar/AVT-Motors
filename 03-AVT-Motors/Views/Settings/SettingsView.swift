//
//  SettingsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 25.10.26.
//


import SwiftUI

struct SettingsView: View {

    let authViewModel: AuthViewModel

    @AppStorage("profileName") private var profileName = ""

    @State private var showEditName = false
    @State private var showSignOutConfirmation = false
    @State private var draftName = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Header

                    VStack(alignment: .leading, spacing: 8) {

                        Label(
                            "AVT MOTORS",
                            systemImage: "gearshape.fill"
                        )
                        .font(.caption.weight(.bold))
                        .tracking(1.5)
                        .foregroundStyle(AVTTheme.accentColor)

                        Text("Mein Profil")
                            .font(.title2.bold())
                            .foregroundStyle(.white)

                        Text(
                            "Verwalte dein Profil und finde unsere Kontaktdaten."
                        )
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.6))
                    }

                    // MARK: - Profile

                    profileSection

                    // MARK: - Contact
                    NavigationLink {
                        ContactView()
                    } label: {
                        contactSection
                    }
                    .buttonStyle(.plain)
                    
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 36)
            }
            .scrollIndicators(.hidden)
            .avtBackground()
            .navigationTitle("Einstellungen")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .confirmationDialog(
                "Abmelden?",
                isPresented: $showSignOutConfirmation,
                titleVisibility: .visible
            ) {
                Button("Abmelden", role: .destructive) {
                    authViewModel.signOut()
                }

                Button("Abbrechen", role: .cancel) {}

            } message: {
                Text("Möchtest du dich wirklich abmelden?")
            }
            .sheet(isPresented: $showEditName) {
                editNameSheet
            }
        }
        .environment(\.locale, Locale(identifier: "de_DE"))
    }

    // MARK: - Profile Section

    private var profileSection: some View {
        VStack(alignment: .leading, spacing: 16) {

            sectionTitle(
                "MEIN PROFIL",
                icon: "person.crop.circle"
            )

            HStack(spacing: 14) {

                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 44))
                    .foregroundStyle(AVTTheme.accentColor)

                VStack(alignment: .leading, spacing: 5) {

                    Text(
                        profileName.isEmpty
                            ? "Name hinzufügen"
                            : profileName
                    )
                    .font(.headline)
                    .foregroundStyle(.white)

                    if authViewModel.isAuthenticated {

                        Text(authViewModel.accountEmail)
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.65))
                            .lineLimit(2)

                    } else {

                        Text("Nicht angemeldet")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                }

                Spacer(minLength: 0)
            }

            Divider()
                .overlay(.white.opacity(0.12))

            // MARK: - Edit Name

            Button {
                draftName = profileName
                showEditName = true
            } label: {
                HStack(spacing: 12) {

                    Image(systemName: "pencil")
                        .foregroundStyle(AVTTheme.accentColor)

                    Text("Name bearbeiten")
                        .foregroundStyle(.white)

                    Spacer()

                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.5))
                }
                .font(.subheadline.weight(.medium))
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            // MARK: - Sign Out

            if authViewModel.isAuthenticated {

                Divider()
                    .overlay(.white.opacity(0.12))

                Button(role: .destructive) {
                    showSignOutConfirmation = true
                } label: {
                    Label(
                        "Abmelden",
                        systemImage: "rectangle.portrait.and.arrow.right"
                    )
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.red)
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Contact Section

    private var contactSection: some View {
        
        VStack(alignment: .leading, spacing: 16) {

            sectionTitle(
                "KONTAKT & SUPPORT",
                icon: "phone.fill"
            )

            HStack(spacing: 12) {

                Image(systemName: "wrench.and.screwdriver.fill")
                    .font(.title2)
                    .foregroundStyle(AVTTheme.accentColor)
                    .frame(width: 44, height: 44)
                    .background(
                        AVTTheme.accentColor.opacity(0.12),
                        in: RoundedRectangle(cornerRadius: 12)
                    )

                VStack(alignment: .leading, spacing: 5) {

                    Text("AVT Motors")
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text("Service & Kundenbetreuung")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.6))
                }

                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.5))
            }

            Divider()
                .overlay(.white.opacity(0.12))

            Text("Kontaktdaten werden ergänzt.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.6))
        }
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Edit Name Sheet

    private var editNameSheet: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {

                Text("Anzeigename")
                    .font(.headline)
                    .foregroundStyle(.white)

                TextField(
                    "Vor- und Nachname",
                    text: $draftName
                )
                .textInputAutocapitalization(.words)
                .padding(14)
                .foregroundStyle(.white)
                .background(
                    AVTTheme.cardColor,
                    in: RoundedRectangle(cornerRadius: 12)
                )

                Spacer()
            }
            .padding(20)
            .avtBackground()
            .navigationTitle("Name bearbeiten")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {

                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") {
                        showEditName = false
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") {
                        profileName = draftName.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        )
                        showEditName = false
                    }
                    .disabled(
                        draftName.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )
                }
            }
        }
        .presentationDetents([.medium])
    }

    // MARK: - Reusable UI

    private func sectionTitle(
        _ title: String,
        icon: String
    ) -> some View {
        Label(title, systemImage: icon)
            .font(.caption.weight(.bold))
            .tracking(1)
            .foregroundStyle(AVTTheme.accentColor)
    }
}

#Preview {
    SettingsView(authViewModel: AuthViewModel())
}

