//
//  ServiceSlotCell.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 30.10.26.
//


import SwiftUI

struct ServiceSlotCell: View {

    let slot: ServiceSlot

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

    private var statusColor: Color {
        slot.isAvailable ? .green : .orange
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {

            // MARK: - Header

            HStack {
                Image(systemName: "clock")
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(accentColor)

                Spacer()

                Text("\(ServiceSlot.durationMins) MIN")
                    .font(.system(size: 10, weight: .semibold))
                    .tracking(1)
                    .foregroundStyle(accentColor)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 6)
                    .background(
                        accentColor.opacity(0.12),
                        in: Capsule()
                    )
            }

            Spacer(minLength: 0)

            // MARK: - Time

            VStack(alignment: .leading, spacing: 3) {
                Text(slot.startTime, format: .dateTime.hour().minute())
                    .font(.system(size: 27, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text("bis \(slot.endTime.formatted(date: .omitted, time: .shortened))")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            }

            // MARK: - Availability

            HStack(spacing: 7) {
                Circle()
                    .fill(statusColor)
                    .frame(width: 7, height: 7)

                Text(slot.isAvailable ? "Verfügbar" : "Belegt")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(statusColor)

                Spacer()

                Image(systemName: "arrow.up.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(accentColor.opacity(0.7))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 166)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(cardColor)
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(
                            accentColor.opacity(0.16),
                            lineWidth: 1
                        )
                }
        }
        .opacity(slot.isAvailable ? 1 : 0.55)
    }
}

// MARK: - Preview

#Preview {
    let startTime = Calendar.current.date(
        from: DateComponents(
            year: 2026,
            month: 11,
            day: 2,
            hour: 8,
            minute: 0
        )
    ) ?? Date()

    let slot = ServiceSlot(
        startTime: startTime,
        endTime: startTime.addingTimeInterval(90 * 60),
        isAvailable: true,
        createdAt: Date()
    )

    ServiceSlotCell(slot: slot)
        .frame(width: 175)
        .padding()
        .background(
            Color(red: 0.04, green: 0.12, blue: 0.22)
        )
        .environment(\.locale, Locale(identifier: "de_DE"))
}

