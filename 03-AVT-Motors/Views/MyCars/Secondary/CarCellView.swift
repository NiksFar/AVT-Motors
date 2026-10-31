//
//  CarCellView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//


import SwiftUI

struct CarCellView: View {

    let vehicle: Vehicle
    let booking: ServiceBooking?

    private let accentColor = AVTTheme.accentColor

    init(vehicle: Vehicle, booking: ServiceBooking? = nil) {
        self.vehicle = vehicle
        self.booking = booking
    }

    var body: some View {
        NavigationLink {
            VehicleDetailView(vehicle: vehicle)
        } label: {
            VStack(alignment: .leading, spacing: 16) {

                // MARK: - Vehicle Header

                HStack(spacing: 14) {

                    vehicleImage

                    VStack(alignment: .leading, spacing: 5) {

                        Text("\(vehicle.carBrand) \(vehicle.model)")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.leading)

                        Text("\(String(vehicle.year)) · \(vehicle.licensePlate)")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.6))
                    }

                    Spacer(minLength: 4)

                    Image(systemName: "chevron.right")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(accentColor)
                }

                Divider()
                    .overlay(.white.opacity(0.12))

                // MARK: - Mileage

                HStack(alignment: .top, spacing: 16) {

                    VStack(alignment: .leading, spacing: 5) {

                        Text("Aktueller Kilometerstand")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.6))

                        Text("\(vehicle.currentMileage.formatted()) km")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(alignment: .trailing, spacing: 5) {

                        Text("Nächste Wartung")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.6))

                        Text("\(vehicle.nextServiceMileage.formatted()) km")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }

                // MARK: - Service Progress

                VStack(spacing: 10) {

                    HStack(spacing: 8) {

                        Text(vehicle.serviceStatus.rawValue)
                            .font(.subheadline.weight(.medium))

                        Spacer(minLength: 4)

                        Text(
                            vehicle.remainingMileage < 0
                            ? "\(abs(vehicle.remainingMileage).formatted()) km überfällig"
                            : "\(vehicle.remainingMileage.formatted()) km verbleibend"
                        )
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                    }

                    ProgressView(
                        value: min(max(vehicle.serviceProgress, 0), 1)
                    )
                    .progressViewStyle(ServiceProgressViewStyle())
                }
                .foregroundStyle(.white)

                // MARK: - Upcoming Booking

                if let booking,
                   let startTime = booking.startTime,
                   startTime > Date(),
                   booking.status == .pending ||
                   booking.status == .confirmed {

                    Divider()
                        .overlay(.white.opacity(0.12))

                    BookingSummaryView(
                        booking: booking,
                        startTime: startTime
                    )
                }
            }
            .padding(16)
            .avtCardStyle()
        }
        .buttonStyle(.plain)
    }

    // MARK: - Vehicle Image

    private var vehicleImage: some View {
        Group {
            if let photoData = vehicle.photoData,
               let uiImage = UIImage(data: photoData) {

                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 68, height: 68)
                    .clipped()

            } else {

                Image(systemName: "truck.box.fill")
                    .font(.system(size: 27))
                    .foregroundStyle(accentColor)
                    .frame(width: 68, height: 68)
                    .background(accentColor.opacity(0.12))
            }
        }
        .frame(width: 68, height: 68)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    CarCellView(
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
    .padding()
    .avtBackground()
}

