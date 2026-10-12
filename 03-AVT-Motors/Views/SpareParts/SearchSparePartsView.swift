//
//  SearchSparePartsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 08.10.26.
//

import SwiftUI

struct SearchSparePartsView: View {
    
    @State private var sparePartsVM: SparePartsViewModel
    @State private var searchByArticleNo = ""
    @FocusState private var isSearchFocused: Bool
    
    private let accentColor = Color(
        red: 0.08,
        green: 0.25,
        blue: 0.50
    )
    
    init() {
        _sparePartsVM = State(
            initialValue: SparePartsViewModel(
                repository: SparePartsMockRepository()
            )
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // MARK: - Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Ersatzteile suchen")
                        .font(.largeTitle.bold())
                    
                    Text("Finde passende Ersatzteile anhand der Artikelnummer.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                // MARK: - Search Field
                VStack(alignment: .leading, spacing: 12) {
                    Text("Artikelnummer")
                        .font(.headline)
                    
                    TextField("z. B. C 2029", text: $searchByArticleNo)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .focused($isSearchFocused)
                        .submitLabel(.search)
                        .onSubmit {
                            searchParts()
                        }
                }
                
                // MARK: - Search Button
                Button {
                    searchParts()
                } label: {
                    HStack(spacing: 10) {
                        if sparePartsVM.isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Image(systemName: "magnifyingglass")
                        }
                        
                        Text(
                            sparePartsVM.isLoading
                            ? "Suche läuft..."
                            : "Suchen"
                        )
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(
                    searchByArticleNo
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .isEmpty || sparePartsVM.isLoading
                )
                
                // MARK: - Search Results
                if sparePartsVM.isLoading {
                    ProgressView("Suche läuft...")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                    
                } else if let errorMessage = sparePartsVM.errorMessage {
                    ContentUnavailableView(
                        "Fehler",
                        systemImage: "exclamationmark.triangle",
                        description: Text(errorMessage)
                    )
                    .padding(.top, 8)
                    
                } else if sparePartsVM.hasSearched &&
                            sparePartsVM.articles.isEmpty {
                    ContentUnavailableView(
                        "Keine Ersatzteile gefunden",
                        systemImage: "magnifyingglass",
                        description: Text(
                            "Versuche eine andere Artikelnummer."
                        )
                    )
                    .padding(.top, 8)
                    
                } else if !sparePartsVM.articles.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Suchergebnisse")
                            .font(.title3.bold())
                        
                        LazyVStack(spacing: 12) {
                            ForEach(sparePartsVM.articles) { article in
                                NavigationLink {
                                    SparePartDetailView(article: article)
                                } label: {
                                    SparePartsCellView(article: article)
                                        .foregroundStyle(.primary)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Ersatzteile")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Search
    private func searchParts() {
        isSearchFocused = false
        
        Task {
            await sparePartsVM.searchSpareParts(
                articleNo: searchByArticleNo
            )
        }
    }
}

#Preview {
    NavigationStack {
        SearchSparePartsView()
    }
}

