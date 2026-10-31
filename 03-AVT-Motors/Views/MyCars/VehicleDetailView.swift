//
//  VehicleDetailView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 07.10.26.
//

import SwiftUI
import SwiftData

struct VehicleDetailView: View {

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var showEditView = false
    @State private var showDeleteConfirmation = false

    @State private var serviceViewModel = ServiceViewModel(
        repository: FirebaseServiceRepository()
    )

    let vehicle: Vehicle
    private var myCarsViewModel: MyCarsViewModel {
        MyCarsViewModel(context: context)
    }
    // MARK: - Bookings

    private var upcomingBookings: [ServiceBooking] {
        serviceViewModel.bookings
            .filter { booking in
                guard let date = booking.startTime else {
                    return false
                }

                return booking.vehicleId == vehicle.id
                    && date > Date()
                    && (
                        booking.status == .pending ||
                        booking.status == .confirmed
                    )
            }
            .sorted {
                ($0.startTime ?? .distantFuture) <
                ($1.startTime ?? .distantFuture)
            }
    }

    private var completedBookings: [ServiceBooking] {
        serviceViewModel.bookings
            .filter {
                $0.vehicleId == vehicle.id &&
                $0.status == .completed
            }
            .sorted {
                ($0.startTime ?? .distantPast) >
                ($1.startTime ?? .distantPast)
            }
    }

    private var serviceHistory: [ServiceRecord] {
        vehicle.serviceRecords.sorted {
            $0.date > $1.date
        }
    }

    // MARK: - Body

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                vehicleHeader

                vehicleInformation

                maintenanceSection

                upcomingBookingsSection

                completedBookingsSection

                serviceHistorySection
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 36)
        }
        .scrollIndicators(.hidden)
        .avtBackground()
        .navigationTitle("Fahrzeugdetails")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button("Bearbeiten", systemImage: "pencil") {
                        showEditView = true
                    }

                    Button(
                        "Fahrzeug löschen",
                        systemImage: "trash",
                        role: .destructive
                    ) {
                        showDeleteConfirmation = true
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .foregroundStyle(AVTTheme.accentColor)
                }
            }
        }
        .sheet(isPresented: $showEditView) {
            AddVehicleView(
                vehicle: vehicle,
                viewModel: myCarsViewModel
            )
        }
        .alert(
            "Fahrzeug löschen?",
            isPresented: $showDeleteConfirmation
        ) {
            Button("Abbrechen", role: .cancel) {}

            Button("Löschen", role: .destructive) {
                do {
                    try myCarsViewModel.deleteVehicle(vehicle: vehicle)
                    dismiss()
                } catch {
                    print("Fehler beim Löschen: \(error.localizedDescription)")
                }
            }
        } message: {
            Text(
                "Möchtest du dieses Fahrzeug wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden."
            )
        }
        .onAppear {
            serviceViewModel.observeBookings()
        }
        .onDisappear {
            serviceViewModel.stopObservingBookings()
        }
        .environment(\.locale, Locale(identifier: "de_DE"))
    }

    // MARK: - Vehicle Header

    private var vehicleHeader: some View {
        VStack(spacing: 14) {

            Group {
                if let photoData = vehicle.photoData,
                   let image = UIImage(data: photoData) {

                    GeometryReader { geometry in
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(
                                width: geometry.size.width,
                                height: 200
                            )
                            .clipped()
                    }
                    .frame(height: 200)

                } else {
                    Image(systemName: "truck.box.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(AVTTheme.accentColor)
                        .frame(maxWidth: .infinity)
                        .frame(height: 200)
                        .background(
                            AVTTheme.accentColor.opacity(0.10)
                        )
                }
            }
            .clipShape(
                RoundedRectangle(cornerRadius: 16)
            )

            VStack(spacing: 6) {
                Text("\(vehicle.carBrand) \(vehicle.model)")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text("\(String(vehicle.year)) · \(vehicle.licensePlate)")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Vehicle Information

    private var vehicleInformation: some View {
        VStack(alignment: .leading, spacing: 16) {

            sectionTitle(
                "Fahrzeuginformationen",
                icon: "car.side.fill"
            )

            infoRow("Baujahr", value: String(vehicle.year))

            infoRow(
                "Kennzeichen",
                value: vehicle.licensePlate
            )

            infoRow("VIN", value: vehicle.vin)

            infoRow(
                "Kilometerstand",
                value: "\(vehicle.currentMileage.formatted()) km"
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Maintenance

    private var maintenanceSection: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack {
                sectionTitle(
                    "Wartungsübersicht",
                    icon: "wrench.and.screwdriver.fill"
                )

                Spacer()

                Text(vehicle.serviceStatus.rawValue)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AVTTheme.accentColor)
            }

            infoRow(
                "Wartungsintervall",
                value: "\(vehicle.serviceInterval.formatted()) km"
            )

            infoRow(
                "Nächste Wartung",
                value: "\(vehicle.nextServiceMileage.formatted()) km"
            )

            infoRow(
                "Verbleibend",
                value: vehicle.remainingMileage < 0
                    ? "\(abs(vehicle.remainingMileage).formatted()) km überfällig"
                    : "\(vehicle.remainingMileage.formatted()) km"
            )

            ProgressView(
                value: min(max(vehicle.serviceProgress, 0), 1)
            )
            .progressViewStyle(ServiceProgressViewStyle())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Upcoming Appointments

    private var upcomingBookingsSection: some View {
        VStack(alignment: .leading, spacing: 14) {

            sectionTitle(
                "Anstehende Servicetermine",
                icon: "calendar.badge.clock"
            )

            if upcomingBookings.isEmpty {
                Text("Keine bevorstehenden Servicetermine.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            } else {
                ForEach(upcomingBookings) { booking in
                    bookingLink(booking)

                    if booking.id != upcomingBookings.last?.id {
                        Divider()
                            .overlay(.white.opacity(0.12))
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Booking History

    private var completedBookingsSection: some View {
        VStack(alignment: .leading, spacing: 14) {

            sectionTitle(
                "Terminhistorie",
                icon: "calendar-check"
            )

            if completedBookings.isEmpty {
                Text("Keine abgeschlossenen Servicetermine.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            } else {
                ForEach(completedBookings) { booking in
                    bookingLink(booking)

                    if booking.id != completedBookings.last?.id {
                        Divider()
                            .overlay(.white.opacity(0.12))
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Service History

    
    private var serviceHistorySection: some View {
        VStack(alignment: .leading, spacing: 14) {

            sectionTitle(
                "Servicehistorie",
                icon: "clock.arrow.circlepath"
            )

            if serviceHistory.isEmpty {
                Text("Noch keine Wartungen dokumentiert.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            } else {
                ForEach(serviceHistory) { record in
                    VStack(alignment: .leading, spacing: 12) {

                        HStack(spacing: 10) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(AVTTheme.accentColor)

                            Text(
                                record.date,
                                format: .dateTime
                                    .day()
                                    .month(.wide)
                                    .year()
                            )
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                        }

                        infoRow(
                            "Kilometerstand",
                            value: "\(record.actualMileage.formatted()) km"
                        )

                        infoRow(
                            "Geplante Wartung",
                            value: "\(record.scheduledMileage.formatted()) km"
                        )
                        
                        infoRow(
                            "Serviceort",
                            value: record.serviceLocationType == .officialDealer
                                ? "Vertragshändler"
                                : "Andere Werkstatt"
                        )

                        if let dealerName = record.dealerName,
                           !dealerName.isEmpty {
                            infoRow(
                                "Werkstatt",
                                value: dealerName
                            )
                        }
                    }

                    if record.id != serviceHistory.last?.id {
                        Divider()
                            .overlay(.white.opacity(0.12))
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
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

    private func bookingLink(
        _ booking: ServiceBooking
    ) -> some View {
        NavigationLink {
            ServiceBookingDetailView(booking: booking)
        } label: {
            HStack(spacing: 12) {

                VStack(alignment: .leading, spacing: 6) {

                    if let startTime = booking.startTime {
                        Text(
                            startTime,
                            format: .dateTime
                                .day()
                                .month(.abbreviated)
                                .year()
                                .hour()
                                .minute()
                        )
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white)
                    } else {
                        Text("Datum nicht verfügbar")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }

                    Text(booking.serviceType.displayName)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.6))

                    BookingStatusBadge(status: booking.status)
                }

                Spacer(minLength: 8)

                Image(systemName: "chevron.right")
                    .foregroundStyle(AVTTheme.accentColor)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Vehicle.self, ServiceRecord.self,
        configurations: ModelConfiguration(
            isStoredInMemoryOnly: true
        )
    )

    VehicleDetailView(
        vehicle: Vehicle(
            carBrand: "Mercedes-Benz",
            model: "Actros",
            year: 2019,
            vin: "WDB9634031L123456",
            licensePlate: "B-AV 1234",
            currentMileage: 44900,
            serviceInterval: 15000
        )
    )
    .modelContainer(container)
}

