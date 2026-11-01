//
//  FavoriteSparePartsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import SwiftUI
import SwiftData

struct FavoriteSparePartsView: View {

    @Query private var favorites: [FavoriteSparePart]

    @Environment(\.modelContext) private var context

    var body: some View {
        List {

            // MARK: - Header

            headerSection
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
                .listRowInsets(
                    EdgeInsets(
                        top: 16,
                        leading: 20,
                        bottom: 12,
                        trailing: 20
                    )
                )

            // MARK: - Favorites

            if favorites.isEmpty {

                emptyState
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(
                        EdgeInsets(
                            top: 8,
                            leading: 20,
                            bottom: 8,
                            trailing: 20
                        )
                    )

            } else {

                ForEach(favorites) { favorite in

                    NavigationLink {
                        SparePartDetailView(article: favorite)
                    } label: {
                        SparePartsCellView(article: favorite)
                    }
                    .buttonStyle(.plain)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(
                        EdgeInsets(
                            top: 6,
                            leading: 20,
                            bottom: 6,
                            trailing: 0
                        )
                    )
                }
                .onDelete(perform: deleteFavorites)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollIndicators(.hidden)
        .avtBackground()
        .navigationTitle("Favoriten")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {

            Text("Meine Favoriten")
                .font(.title2.bold())
                .foregroundStyle(.white)

            Text(
                "Hier findest du deine gespeicherten Ersatzteile."
            )
            .font(.subheadline)
            .foregroundStyle(.white.opacity(0.6))

            if !favorites.isEmpty {

                Label(
                    "\(favorites.count) gespeicherte Ersatzteile",
                    systemImage: "heart.fill"
                )
                .font(.caption.weight(.semibold))
                .foregroundStyle(AVTTheme.accentColor)
                .padding(.top, 6)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 14) {

            Image(systemName: "heart")
                .font(.system(size: 40))
                .foregroundStyle(AVTTheme.accentColor)
                .frame(width: 80, height: 80)
                .background(
                    AVTTheme.accentColor.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 22)
                )

            Text("Noch keine Favoriten")
                .font(.headline)
                .foregroundStyle(.white)

            Text(
                "Speichere interessante Ersatzteile über das Herzsymbol, um sie hier schnell wiederzufinden."
            )
            .font(.subheadline)
            .foregroundStyle(.white.opacity(0.6))
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .avtCardStyle()
    }

    // MARK: - Delete Favorites

    private func deleteFavorites(at offsets: IndexSet) {

        for index in offsets {
            let favorite = favorites[index]
            context.delete(favorite)
        }

        do {
            try context.save()
        } catch {
            print(
                "Fehler beim Löschen der Favoriten: \(error.localizedDescription)"
            )
        }
    }
}

// MARK: - Preview

#Preview {

    let container = try! ModelContainer(
        for: FavoriteSparePart.self,
        configurations: ModelConfiguration(
            isStoredInMemoryOnly: true
        )
    )

    NavigationStack {
        FavoriteSparePartsView()
    }
    .modelContainer(container)
}

