//
//  ContactView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//


import SwiftUI
import MapKit

struct ContactView: View {

    @Environment(\.openURL) private var openURL
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                contactHeader
                contactMethodsSection
                openingHoursSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 36)
        }
        .scrollIndicators(.hidden)
        .avtBackground()
        .navigationTitle("Kontakt & Support")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    // MARK: - Contact Header

    private var contactHeader: some View {
        VStack(spacing: 14) {

            Image(systemName: "wrench.and.screwdriver.fill")
                .font(.system(size: 40))
                .foregroundStyle(AVTTheme.accentColor)
                .frame(width: 88, height: 88)
                .background(
                    AVTTheme.accentColor.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 22)
                )

            VStack(spacing: 6) {

                Text(AVTContact.companyName)
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text(AVTContact.description)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))
                
            }
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .avtCardStyle()
    }
    
    // MARK: - Contact Methods

    private var contactMethodsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Label("Kontaktmöglichkeiten", systemImage: "phone.fill")
                .font(.headline)
                .foregroundStyle(AVTTheme.accentColor)
            
            Button {
                guard let url = URL(string: "tel:\(AVTContact.phoneNumber)") else {
                    return
                }
                openURL(url)
            } label: {
                contactRow(
                    title: "Anrufen",
                    subtitle: AVTContact.phone,
                    icon: "phone.fill"
                )
            }
            .buttonStyle(.plain)
            
            Divider()
                .overlay(.white.opacity(0.12))

            Button {
                guard let url = URL(string: "mailto:\(AVTContact.email)") else {
                    return
                }
                openURL(url)
            } label: {
                contactRow(
                    title: "E-Mail schreiben",
                    subtitle: AVTContact.email,
                    icon: "envelope.fill"
                )
            }
            .buttonStyle(.plain)

            Divider()
                .overlay(.white.opacity(0.12))

            Button {
                Task {
                    await openRoute()
                }
            } label: {
                contactRow(
                    title: "Route planen",
                    subtitle: AVTContact.fullAddress,
                    icon: "map.fill"
                )
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }
    
    // MARK: - Opening Hours

    private var openingHoursSection: some View {
        VStack(alignment: .leading, spacing: 16) {

            Label(
                "Öffnungszeiten",
                systemImage: "clock.fill"
            )
            .font(.headline)
            .foregroundStyle(AVTTheme.accentColor)

            HStack {
                Text("Mo – Fr")
                Spacer()
                Text(AVTContact.weekdayHours)
            }

            Divider()
                .overlay(.white.opacity(0.12))

            HStack {
                Text("Sa - So")
                Spacer()
                Text(AVTContact.sundayHours)
                    .foregroundStyle(.red.opacity(0.8))
            }

            Text("Termine nach Vereinbarung.")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.6))
        }
        .font(.subheadline)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Reusable Contact Row

    private func contactRow(
        title: String,
        subtitle: String,
        icon: String
    ) -> some View {
        HStack(spacing: 14) {

            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(AVTTheme.accentColor)
                .frame(width: 44, height: 44)
                .background(
                    AVTTheme.accentColor.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 12)
                )

            VStack(alignment: .leading, spacing: 5) {

                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.6))
            }

            Spacer()
        }
    }
    
    private func openRoute() async {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = AVTContact.fullAddress

        let search = MKLocalSearch(request: request)

        do {
            let response = try await search.start()

            guard let destination = response.mapItems.first else {
                return
            }

            destination.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey : MKLaunchOptionsDirectionsModeDriving])

        } catch {
            print("Fehler bei der Adresssuche: \(error.localizedDescription)")
        }
    }
    
}

#Preview {
    NavigationStack {
        ContactView()
    }
}

