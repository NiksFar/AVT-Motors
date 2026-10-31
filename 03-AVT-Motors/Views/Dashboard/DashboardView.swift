//
//  DashboardView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//


import SwiftUI
import SwiftData

struct DashboardView: View {

    @Query private var vehicles: [Vehicle]

    @State private var serviceViewModel = ServiceViewModel(
        repository: FirebaseServiceRepository())

    private let accentColor = AVTTheme.accentColor

    // MARK: - Upcoming Bookings

    private var upcomingBookings: [ServiceBooking] {
        serviceViewModel.bookings.filter { booking in
            guard let startTime = booking.startTime else {
                return false
            }

            return startTime > Date()
                && (
                    booking.status == .pending ||
                    booking.status == .confirmed
                )
        }
    }

    // MARK: - Relevant Vehicles

    private var serviceAutos: [Vehicle] {
        vehicles.filter { vehicle in
            let needsService = vehicle.serviceProgress > 0.5

            let hasBooking = upcomingBookings.contains {
                $0.vehicleId == vehicle.id
            }

            return needsService || hasBooking
        }
    }

    // MARK: - Next Booking

    private func nextBooking(for vehicle: Vehicle) -> ServiceBooking? {
        upcomingBookings
            .filter { $0.vehicleId == vehicle.id }
            .min {
                ($0.startTime ?? .distantFuture) <
                ($1.startTime ?? .distantFuture)
            }
    }

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Header

                    VStack(alignment: .leading, spacing: 8) {
                        Label(
                            "FAHRZEUGÜBERSICHT",
                            systemImage: "wrench.and.screwdriver.fill"
                        )
                        .font(.caption.weight(.bold))
                        .tracking(1.5)
                        .foregroundStyle(accentColor)

                        Text("Anstehende Wartungen & Termine")
                            .font(.title2.bold())
                            .foregroundStyle(.white)

                        Text(
                            "Fahrzeuge mit Wartungsbedarf oder geplanten Serviceterminen."
                        )
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.6))
                    }

                    // MARK: - Vehicles

                    if serviceAutos.isEmpty {
                        emptyState
                    } else {
                        LazyVStack(spacing: 16) {
                                
                                ForEach(serviceAutos) { vehicle in
                                    CarCellView(
                                        vehicle: vehicle,
                                        booking: nextBooking(for: vehicle)
                                    )
                                }
                            }
                        
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 36)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .scrollIndicators(.hidden)
            .avtBackground()
            .navigationTitle("Serviceübersicht")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .onAppear {
                serviceViewModel.observeBookings()
            }
            .onDisappear {
                serviceViewModel.stopObservingBookings()
            }
        }
        .environment(\.locale, Locale(identifier: "de_DE"))
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 14) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 46))
                .foregroundStyle(accentColor)

            Text("Alles im grünen Bereich")
                .font(.headline)
                .foregroundStyle(.white)

            Text(
                "Aktuell steht bei keinem Fahrzeug eine Wartung oder ein Servicetermin an."
            )
            .font(.subheadline)
            .foregroundStyle(.white.opacity(0.6))
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
        .avtCardStyle()
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Vehicle.self, ServiceRecord.self,
        configurations: ModelConfiguration(
            isStoredInMemoryOnly: true
        )
    )

    DashboardView()
        .modelContainer(container)
}
