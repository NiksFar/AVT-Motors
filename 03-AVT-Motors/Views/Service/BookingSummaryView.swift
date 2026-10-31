//
//  BookingSummaryView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//

import SwiftUI

struct BookingSummaryView: View {

    let booking: ServiceBooking
    let startTime: Date

    private let accentColor = AVTTheme.accentColor

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // MARK: - Title

            HStack(spacing: 9) {

                Image(systemName: "calendar.badge.clock")
                    .font(.title3)
                    .foregroundStyle(accentColor)

                Text("Nächster Servicetermin")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
            }

            // MARK: - Date & Time

            HStack(spacing: 8) {

                Image(systemName: "calendar")
                    .foregroundStyle(accentColor)

                Text(
                    startTime,
                    format: .dateTime
                        .day()
                        .month(.abbreviated)
                        .year()
                )

                Spacer(minLength: 8)

                Image(systemName: "clock")
                    .foregroundStyle(accentColor)

                Text(
                    startTime,
                    format: .dateTime.hour().minute()
                )
            }
            .font(.subheadline)
            .foregroundStyle(.white)

            // MARK: - Service Type & Status

            HStack(spacing: 10) {

                Text(booking.serviceType.displayName)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                    .lineLimit(1)

                Spacer(minLength: 4)

                Label(
                    booking.status == .confirmed
                        ? "Bestätigt"
                        : "Ausstehend",
                    systemImage: booking.status == .confirmed
                        ? "checkmark.circle.fill"
                        : "clock.fill"
                )
                .font(.caption.weight(.semibold))
                .foregroundStyle(
                    booking.status == .confirmed
                        ? Color.green
                        : Color.orange
                )
            }
        }
    }
}
