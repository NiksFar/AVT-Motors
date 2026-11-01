//
//  SparePartsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//


import SwiftUI

struct SparePartsView: View {
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // MARK: - Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Ersatzteile")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                        
                        Text("Finde und verwalte die passenden Ersatzteile für deine Fahrzeuge.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    
                    // MARK: - Navigation Cards
                    VStack(spacing: 16) {
                        
                        NavigationLink {
                            SearchSparePartsView()
                        } label: {
                            SparePartsMenuCard(
                                title: "Ersatzteile suchen",
                                subtitle: "Suche nach Artikelnummer und finde passende Produkte.",
                                icon: "magnifyingglass"
                            )
                        }
                        .buttonStyle(.plain)
                        
                        NavigationLink {
                            SearchOEMSparePartsView()
                        } label: {
                            SparePartsMenuCard(
                                title: "OEM-Nummer suchen",
                                subtitle: "Finde passende Ersatzteile anhand der Originalteilenummer.",
                                icon: "barcode.viewfinder"
                            )
                        }
                        .buttonStyle(.plain)
                        
                        NavigationLink {
                            FavoriteSparePartsView()
                        } label: {
                            SparePartsMenuCard(
                                title: "Favoriten",
                                subtitle: "Deine gespeicherten Ersatzteile auf einen Blick.",
                                icon: "bookmark"
                            )
                        }
                        .buttonStyle(.plain)
                    }
                    
                    // MARK: - Footer
                    HStack(spacing: 10) {
                        Image(systemName: "info.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.white.opacity(0.6))
                        
                        Text("Speichere wichtige Ersatzteile in deinen Favoriten, um sie später schnell wiederzufinden.")
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .avtCardStyle()
                }
                .padding()
            }
            .avtBackground()
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SparePartsView()
}
