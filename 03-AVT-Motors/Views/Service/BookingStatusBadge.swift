//
//  BookingStatusBadge.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//

import SwiftUI

struct BookingStatusBadge: View {

    let status: BookingStatus

    private var title: String {
        switch status {
        case .pending:
            "Bestätigung ausstehend"
        case .confirmed:
            "Termin bestätigt"
        case .completed:
            "Abgeschlossen"
        }
    }

    private var iconName: String {
        switch status {
        case .pending:
            "clock.fill"
        case .confirmed:
            "checkmark.circle.fill"
        case .completed:
            "checkmark.seal.fill"
        }
    }

    private var statusColor: Color {
        switch status {
        case .pending:
            .orange
        case .confirmed:
            .green
        case .completed:
            AVTTheme.accentColor
        }
    }

    var body: some View {
        Label(title, systemImage: iconName)
            .font(.caption.weight(.medium))
            .foregroundStyle(statusColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                statusColor.opacity(0.12),
                in: Capsule()
            )
    }
}


//#Preview {
//    BookingStatusBadge()
//}
