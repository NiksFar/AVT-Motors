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
                        
                        Text("Finde und verwalte die passenden Ersatzteile für deine Fahrzeuge.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    // MARK: - Navigation Cards
                    VStack(spacing: 16) {
                        
                        NavigationLink {
                            SearchSparePartsView()
                        } label: {
                            SparePartsMenuCard(
                                title: "Ersatzteile suchen",
                                subtitle: "Suche nach Artikelnummer und finde passende Produkte.",
                                icon: "magnifyingglass",
                                tint: Color(red: 0.08, green: 0.25, blue: 0.50)
                            )
                        }
                        .foregroundStyle(.primary)
                        
                        NavigationLink {
                            SearchOEMSparePartsView()
                        } label: {
                            SparePartsMenuCard(
                                title: "OEM-Nummer suchen",
                                subtitle: "Finde passende Ersatzteile anhand der Originalteilenummer.",
                                icon: "barcode.viewfinder",
                                tint: Color(red: 0.08, green: 0.25, blue: 0.50)
                            )
                        }
                        .foregroundStyle(.primary)
                        
                        NavigationLink {
                            FavoriteSparePartsView()
                        } label: {
                            SparePartsMenuCard(
                                title: "Favoriten",
                                subtitle: "Deine gespeicherten Ersatzteile auf einen Blick.",
                                icon: "bookmark",
                                tint: .red
                            )
                        }
                        .foregroundStyle(.primary)
                    }
                    
                    // MARK: - Footer
                    HStack(spacing: 10) {
                        Image(systemName: "info.circle")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        
                        Text("Speichere wichtige Ersatzteile in deinen Favoriten, um sie später schnell wiederzufinden.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SparePartsView()
}
