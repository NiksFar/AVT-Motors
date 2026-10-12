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
        Group {
            if favorites.isEmpty {
                ContentUnavailableView(
                    "Keine Favoriten",
                    systemImage: "heart",
                    description: Text(
                        "Deine gespeicherten Ersatzteile erscheinen hier."
                    )
                )
            } else {
                List {
                    
                    ForEach(favorites) { favorite in
                        NavigationLink {
                            SparePartDetailView(article: favorite)
                        } label: {
                            SparePartsCellView(article: favorite)
                        }
                    }
                    .onDelete(perform: deleteFavorites)

                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Favoriten")
    }
    
    private func deleteFavorites(at offsets: IndexSet) {
        
        for index in offsets {
            let element = favorites[index]
            context.delete(element)
        }
        
        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
        
    }
    
}

#Preview {
    NavigationStack {
        FavoriteSparePartsView()
    }
}
