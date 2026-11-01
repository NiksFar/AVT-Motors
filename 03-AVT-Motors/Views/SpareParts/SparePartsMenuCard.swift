//
//  SparePartsMenuCard.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import SwiftUI

struct SparePartsMenuCard: View {

    let title: String
    let subtitle: String
    let icon: String

    var body: some View {
        HStack(spacing: 16) {

            Image(systemName: icon)
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(AVTTheme.accentColor)
                .frame(width: 52, height: 52)
                .background(
                    AVTTheme.accentColor.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 16)
                )

            VStack(alignment: .leading, spacing: 6) {

                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AVTTheme.accentColor)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .avtCardStyle()
        .contentShape(
            RoundedRectangle(cornerRadius: AVTTheme.cardCornerRadius)
        )
    }
}

#Preview {
    SparePartsMenuCard(
        title: "Ersatzteile suchen",
        subtitle: "Suche nach Artikelnummer und finde passende Produkte.",
        icon: "magnifyingglass"
    )
    .padding()
    .avtBackground()
}

