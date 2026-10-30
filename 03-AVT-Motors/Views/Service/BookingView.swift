//
//  BookingView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 30.10.26.
//


import SwiftUI
import SwiftData

struct BookingView: View {

    @Environment(\.dismiss) private var dismiss
    @Query private var vehicles: [Vehicle]

    let slot: ServiceSlot

    @State private var selectedVehicleID: UUID?
    @State private var selectedServiceType: ServiceType?
    @State private var comment = ""
    @State private var isBooking = false
    @State private var showBookingResult = false
    @State private var bookingMessage = ""
    @State private var isBookingSuccess = false
    
    let serviceViewModel: ServiceViewModel
    
    private let accentColor = Color(
        red: 0.24,
        green: 0.82,
        blue: 0.88
    )

    private let cardColor = Color(
        red: 0.07,
        green: 0.17,
        blue: 0.25
    )

    private var canBook: Bool {
        selectedVehicleID != nil &&
        selectedServiceType != nil &&
        slot.isAvailable
    }

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background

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
                    VStack(alignment: .leading, spacing: 24) {

                        // MARK: - Header

                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 8) {
                                Image(systemName: "wrench.and.screwdriver.fill")

                                Text("AVT MOTORS")
                                    .tracking(2)
                            }
                            .font(.caption.weight(.bold))
                            .foregroundStyle(accentColor)

                            Text("Terminbuchung")
                                .font(.system(
                                    size: 30,
                                    weight: .bold,
                                    design: .rounded
                                ))
                                .foregroundStyle(.white)

                            Text("Vervollständigen Sie Ihre Buchungsdetails.")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.65))
                        }

                        // MARK: - Appointment

                        appointmentCard

                        // MARK: - Vehicle

                        vehicleCard

                        // MARK: - Service Type

                        serviceTypeCard

                        // MARK: - Comment

                        commentCard

                        // MARK: - Information

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "info.circle")
                                .foregroundStyle(accentColor)

                            Text("Ihr Termin wird nach der Buchung von unserem Serviceteam bestätigt.")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.65))
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            .white.opacity(0.05),
                            in: RoundedRectangle(cornerRadius: 16)
                        )

                        // MARK: - Booking Button

                        Button {
                            Task {
                                await bookAppointment()
                            }
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "calendar.badge.checkmark")

                                Text("Termin buchen")

                                Spacer()

                                Image(systemName: "arrow.right")
                            }
                            .font(.headline)
                            .foregroundStyle(.black)
                            .padding(.horizontal, 20)
                            .frame(height: 56)
                            .background(
                                accentColor,
                                in: RoundedRectangle(cornerRadius: 16)
                            )
                        }
                        .disabled(!canBook || isBooking)
                        .opacity(canBook && !isBooking ? 1 : 0.5)

                        Text("Bitte wählen Sie ein Fahrzeug und eine Serviceart aus.")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.45))
                            .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                    .padding(.bottom, 36)
                }
                .scrollIndicators(.hidden)
                .scrollDismissesKeyboard(.interactively)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    .accessibilityLabel("Schließen")
                }
            }
        }
        .alert("Terminbuchung", isPresented: $showBookingResult) {
            Button("OK") {
                if isBookingSuccess {
                    dismiss()
                }
            }
        } message: {
            Text(bookingMessage)
        }
        
        .environment(\.locale, Locale(identifier: "de_DE"))
    }

    // MARK: - Appointment Card

    private var appointmentCard: some View {
        VStack(alignment: .leading, spacing: 18) {

            HStack {
                Label("GEWÄHLTER TERMIN", systemImage: "calendar")
                    .font(.caption.weight(.semibold))
                    .tracking(1)
                    .foregroundStyle(accentColor)

                Spacer()

                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            }

            Text(
                slot.startTime.formatted(
                    .dateTime
                        .weekday(.wide)
                        .day()
                        .month(.wide)
                        .year()
                )
            )
            .font(.title3.bold())
            .foregroundStyle(.white)

            HStack(spacing: 16) {
                Label {
                    Text(slot.startTime, format: .dateTime.hour().minute())
                } icon: {
                    Image(systemName: "clock")
                }

                Image(systemName: "arrow.right")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.4))

                Text(slot.endTime, format: .dateTime.hour().minute())
            }
            .font(.headline)
            .foregroundStyle(.white)

            HStack(spacing: 6) {
                Circle()
                    .fill(.green)
                    .frame(width: 7, height: 7)

                Text("Verfügbar")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.green)

                Spacer()

                Text("\(ServiceSlot.durationMins) Minuten")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.55))
            }
        }
        .padding(20)
        .background(
            cardColor,
            in: RoundedRectangle(cornerRadius: 22)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(
                    accentColor.opacity(0.25),
                    lineWidth: 1
                )
        }
    }

    // MARK: - Vehicle Card

    private var vehicleCard: some View {
        VStack(alignment: .leading, spacing: 16) {

            sectionHeader(
                title: "Fahrzeug auswählen",
                subtitle: "Für welches Fahrzeug benötigen Sie Service?",
                icon: "car.fill"
            )

            if vehicles.isEmpty {
                Label {
                    Text("Bitte fügen Sie zuerst ein Fahrzeug unter „Fahrzeuge“ hinzu.")
                } icon: {
                    Image(systemName: "exclamationmark.circle")
                }
                .font(.subheadline)
                .foregroundStyle(.orange)
            } else {
                HStack(spacing: 12) {
                    Image(systemName: "car.side.fill")
                        .foregroundStyle(accentColor)

                    Picker("Fahrzeug", selection: $selectedVehicleID) {
                        Text("Bitte wählen")
                            .tag(nil as UUID?)

                        ForEach(vehicles) { vehicle in
                            Text("\(vehicle.carBrand) \(vehicle.model)")
                                .tag(vehicle.id as UUID?)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(16)
                .background(
                    .white.opacity(0.07),
                    in: RoundedRectangle(cornerRadius: 14)
                )
            }
        }
        .padding(20)
        .background(
            cardColor,
            in: RoundedRectangle(cornerRadius: 22)
        )
    }

    // MARK: - Service Type Card

    private var serviceTypeCard: some View {
        VStack(alignment: .leading, spacing: 16) {

            sectionHeader(
                title: "Serviceart",
                subtitle: "Welche Leistung benötigen Sie?",
                icon: "wrench.adjustable"
            )

            HStack(spacing: 12) {
                Image(systemName: "wrench.and.screwdriver")
                    .foregroundStyle(accentColor)

                Picker("Serviceart", selection: $selectedServiceType) {
                    Text("Bitte wählen")
                        .tag(nil as ServiceType?)

                    ForEach(ServiceType.allCases, id: \.self) { type in
                        Text(type.displayName)
                            .tag(type as ServiceType?)
                    }
                }
                .pickerStyle(.menu)
                .tint(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(16)
            .background(
                .white.opacity(0.07),
                in: RoundedRectangle(cornerRadius: 14)
            )
        }
        .padding(20)
        .background(
            cardColor,
            in: RoundedRectangle(cornerRadius: 22)
        )
    }

    // MARK: - Comment Card

    private var commentCard: some View {
        VStack(alignment: .leading, spacing: 16) {

            sectionHeader(
                title: "Kommentar",
                subtitle: "Zusätzliche Informationen (optional)",
                icon: "text.bubble"
            )

            ZStack(alignment: .topLeading) {
                TextEditor(text: $comment)
                    .scrollContentBackground(.hidden)
                    .foregroundStyle(.white)
                    .tint(accentColor)
                    .frame(height: 110)

                if comment.isEmpty {
                    Text("Beschreiben Sie kurz Ihr Anliegen...")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.35))
                        .padding(.top, 8)
                        .padding(.leading, 5)
                        .allowsHitTesting(false)
                }
            }
            .padding(12)
            .background(
                .white.opacity(0.07),
                in: RoundedRectangle(cornerRadius: 14)
            )
        }
        .padding(20)
        .background(
            cardColor,
            in: RoundedRectangle(cornerRadius: 22)
        )
    }

    // MARK: - Section Header

    private func sectionHeader(
        title: String,
        subtitle: String,
        icon: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .foregroundStyle(accentColor)

                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
            }

            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.6))
        }
    }
    
    private func bookAppointment() async {
        guard !isBooking else { return }
        isBooking = true
        defer { isBooking = false }
        
        guard let auto = vehicles.first(where: { $0.id == selectedVehicleID }) else {
            return
        }
        
        guard let serviceType = selectedServiceType else { return }
        
        guard let userId = FirebaseManager.shared.userId else { return }
        
        guard let slotId = slot.id else { return }
        
        let bookingId = UUID().uuidString
        
        let booking = ServiceBooking(id: bookingId, slotId: slotId, userId: userId, vehicleId: auto.id, carBrand: auto.carBrand, carModel: auto.model, vehicleYear: auto.year, vin: auto.vin, licensePlate: auto.licensePlate, serviceType: serviceType, comment: comment, status: .pending, createdAt: Date())
        
        do {
            try await serviceViewModel.bookSlot(booking)
            isBookingSuccess = true
            bookingMessage = "Buchung erfolgreich erstellt"
            showBookingResult = true
        } catch {
            isBookingSuccess = false
            bookingMessage = error.localizedDescription
            showBookingResult = true
        }
    }
    
}


#Preview {
    let startTime = Calendar.current.date(
        from: DateComponents(
            year: 2026,
            month: 11,
            day: 2,
            hour: 8
        )
    ) ?? Date()

    BookingView(
        slot: ServiceSlot(
            startTime: startTime,
            endTime: startTime.addingTimeInterval(90 * 60),
            isAvailable: true,
            createdAt: Date()
        ), serviceViewModel: ServiceViewModel(
            repository: FirebaseServiceRepository()
        )
    )
    .modelContainer(
        for: [Vehicle.self, ServiceRecord.self],
        inMemory: true
    )
}
