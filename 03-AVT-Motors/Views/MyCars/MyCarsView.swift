//
//  MyCarsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 06.10.26.
//


import SwiftUI
import SwiftData

struct MyCarsView: View {

    @Environment(\.modelContext) private var context
    @Query private var vehicles: [Vehicle]

    @State private var showAddCarView = false

    @State private var serviceViewModel = ServiceViewModel(
        repository: FirebaseServiceRepository()
    )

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
                            "MEINE FAHRZEUGE",
                            systemImage: "car.fill"
                        )
                        .font(.caption.weight(.bold))
                        .tracking(1.5)
                        .foregroundStyle(AVTTheme.accentColor)

                        Text("Meine Fahrzeugübersicht")
                            .font(.title2.bold())
                            .foregroundStyle(.white)

                        Text(
                            "Verwalte deine Fahrzeuge, Wartungen und Servicetermine."
                        )
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.6))
                    }

                    // MARK: - Vehicles

                    if vehicles.isEmpty {
                        emptyState
                    } else {
                        LazyVStack(spacing: 16) {
                            ForEach(vehicles) { vehicle in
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
            .navigationTitle("Meine Fahrzeuge")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddCarView = true
                    } label: {
                        Image(systemName: "plus")
                            .foregroundStyle(AVTTheme.accentColor)
                    }
                    .accessibilityLabel("Fahrzeug hinzufügen")
                }
            }
            .sheet(isPresented: $showAddCarView) {
                AddVehicleView(
                    viewModel: MyCarsViewModel(context: context)
                )
            }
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
            Image(systemName: "car.side.fill")
                .font(.system(size: 46))
                .foregroundStyle(AVTTheme.accentColor)

            Text("Noch keine Fahrzeuge")
                .font(.headline)
                .foregroundStyle(.white)

            Text(
                "Füge dein erstes Fahrzeug hinzu, um Wartungen und Servicetermine zu verwalten."
            )
            .font(.subheadline)
            .foregroundStyle(.white.opacity(0.6))
            .multilineTextAlignment(.center)

            Button {
                showAddCarView = true
            } label: {
                Label(
                    "Fahrzeug hinzufügen",
                    systemImage: "plus"
                )
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .foregroundStyle(.black)
                .background(
                    AVTTheme.accentColor,
                    in: RoundedRectangle(
                        cornerRadius: AVTTheme.buttonCornerRadius
                    )
                )
            }
            .padding(.top, 8)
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

    MyCarsView()
        .modelContainer(container)
}

