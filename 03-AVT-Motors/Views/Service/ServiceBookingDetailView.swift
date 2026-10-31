//
//  ServiceBookingDetailView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//

import SwiftUI

struct ServiceBookingDetailView: View {

    let booking: ServiceBooking

    private let observesBookings: Bool
    
    @Environment(\.dismiss) private var dismiss
    @State private var serviceViewModel: ServiceViewModel?
    @State private var showCancelConfirmation = false
    @State private var showCancelError = false
    @State private var cancelErrorMessage = ""
    @State private var isCancelling = false

    init(
        booking: ServiceBooking,
        observesBookings: Bool = true
    ) {
        self.booking = booking
        self.observesBookings = observesBookings
    }

    private var currentBooking: ServiceBooking {
        serviceViewModel?.bookings.first {
            $0.id == booking.id
        } ?? booking
    }

    private var canCancel: Bool {
        guard let startTime = currentBooking.startTime else {
            return false
        }

        return startTime > Date()
            && (
                currentBooking.status == .pending ||
                currentBooking.status == .confirmed
            )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                // MARK: - Status

                VStack(alignment: .leading, spacing: 12) {
                    Label(
                        "Servicetermin",
                        systemImage: "calendar.badge.clock"
                    )
                    .font(.headline)
                    .foregroundStyle(AVTTheme.accentColor)

                    BookingStatusBadge(
                        status: currentBooking.status
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .avtCardStyle()

                // MARK: - Appointment

                VStack(alignment: .leading, spacing: 16) {

                    sectionTitle(
                        "Termindetails",
                        icon: "calendar"
                    )

                    if let startTime = currentBooking.startTime {
                        infoRow(
                            "Datum",
                            value: startTime.formatted(
                                .dateTime
                                    .day()
                                    .month(.wide)
                                    .year()
                                    .locale(Locale(identifier: "de_DE"))
                            )
                        )

                        infoRow(
                            "Uhrzeit",
                            value: startTime.formatted(
                                .dateTime.hour().minute()
                            )
                        )
                    } else {
                        infoRow(
                            "Datum",
                            value: "Nicht verfügbar"
                        )
                    }

                    infoRow(
                        "Serviceart",
                        value: currentBooking.serviceType.displayName
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .avtCardStyle()

                // MARK: - Vehicle

                VStack(alignment: .leading, spacing: 16) {

                    sectionTitle(
                        "Fahrzeug",
                        icon: "car.fill"
                    )

                    infoRow(
                        "Modell",
                        value: "\(currentBooking.carBrand) \(currentBooking.carModel)"
                    )

                    infoRow(
                        "Baujahr",
                        value: "\(currentBooking.vehicleYear)"
                    )

                    infoRow(
                        "Kennzeichen",
                        value: currentBooking.licensePlate
                    )

                    infoRow(
                        "VIN",
                        value: currentBooking.vin
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .avtCardStyle()

                // MARK: - Comment

                if let comment = currentBooking.comment,
                   !comment.isEmpty {

                    VStack(alignment: .leading, spacing: 12) {

                        sectionTitle(
                            "Kommentar",
                            icon: "text.bubble"
                        )

                        Text(comment)
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.85))
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                            )
                    }
                    .padding(16)
                    .avtCardStyle()
                }
                
                // MARK: - Cancellation

                if canCancel {
                    Button {
                        showCancelConfirmation = true
                    } label: {
                        HStack(spacing: 10) {
                            if isCancelling {
                                ProgressView()
                                    .tint(.red)
                            } else {
                                Image(systemName: "calendar.badge.minus")
                            }

                            Text(
                                isCancelling
                                    ? "Termin wird storniert..."
                                    : "Termin stornieren"
                            )
                        }
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(
                            Color.red.opacity(0.9),
                            in: RoundedRectangle(
                                cornerRadius: AVTTheme.buttonCornerRadius
                            )
                        )
                    }
                    .buttonStyle(.plain)
                    .disabled(isCancelling || !observesBookings)
                }
                
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 36)
        }
        .scrollIndicators(.hidden)
        .avtBackground()
        .navigationTitle("Servicetermin")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .environment(\.locale, Locale(identifier: "de_DE"))
        .onAppear {
            guard observesBookings else { return }

            if serviceViewModel == nil {
                serviceViewModel = ServiceViewModel(
                    repository: FirebaseServiceRepository()
                )
            }

            serviceViewModel?.observeBookings()
        }
        .onDisappear {
            serviceViewModel?.stopObservingBookings()
        }
        
        .confirmationDialog(
            "Servicetermin stornieren?",
            isPresented: $showCancelConfirmation,
            titleVisibility: .visible
        ) {
            Button("Termin stornieren", role: .destructive) {
                Task {
                    await cancelAppointment()
                }
            }

            Button("Abbrechen", role: .cancel) {}
        } message: {
            Text(
                "Möchtest du diesen Servicetermin wirklich stornieren?"
            )
        }
        .alert(
            "Stornierung fehlgeschlagen",
            isPresented: $showCancelError
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(cancelErrorMessage)
        }
        
    }
    
    // MARK: - Cancel Appointment

    @MainActor
    private func cancelAppointment() async {
        guard !isCancelling,
              canCancel,
              let serviceViewModel else {
            return
        }

        isCancelling = true
        defer { isCancelling = false }

        do {
            try await serviceViewModel.cancelBooking(currentBooking)
            dismiss()
        } catch {
            cancelErrorMessage = error.localizedDescription
            showCancelError = true
        }
    }

    // MARK: - Reusable UI

    private func sectionTitle(
        _ title: String,
        icon: String
    ) -> some View {
        Label(title, systemImage: icon)
            .font(.headline)
            .foregroundStyle(AVTTheme.accentColor)
    }

    private func infoRow(
        _ title: String,
        value: String
    ) -> some View {
        HStack(alignment: .top, spacing: 12) {

            Text(title)
                .foregroundStyle(.white.opacity(0.6))

            Spacer(minLength: 8)

            Text(value)
                .foregroundStyle(.white)
                .multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }
}



#Preview("Ausstehender Termin") {

    let booking = ServiceBooking(
        id: UUID().uuidString,
        slotId: "preview-slot-001",
        startTime: Date().addingTimeInterval(86_400),
        userId: "preview-user",
        vehicleId: UUID(),
        carBrand: "Mercedes-Benz",
        carModel: "Actros",
        vehicleYear: 2023,
        vin: "WDB9634031L123456",
        licensePlate: "B-AV 1234",
        serviceType: .inspection,
        comment: "Bitte auch die Bremsen überprüfen.",
        status: .pending,
        createdAt: Date()
    )

    NavigationStack {
        ServiceBookingDetailView(
            booking: booking,
            observesBookings: false
        )
    }
}

