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
    
    init() {
        _sparePartsVM = State(
            initialValue: SparePartsViewModel(
                repository: SparePartsMockRepository()
            )
        )
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Artikelnummer", text: $searchByArticleNo)
                    .formTextFieldStyle()
                    .padding()
                    .focused($isSearchFocused)
                    .submitLabel(.search)
                    .onSubmit {
                        searchParts()
                    }
                
                Button {
                    searchParts()
                } label: {
                    Text("Suchen")
                }
                .buttonStyle(.borderedProminent)
                .disabled(
                    searchByArticleNo
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .isEmpty || sparePartsVM.isLoading
                )
                
                if sparePartsVM.isLoading {
                    ProgressView("Suche läuft...")
                        .padding()
                } else if let errorMessage = sparePartsVM.errorMessage {
                    ContentUnavailableView(
                        "Fehler",
                        systemImage: "exclamationmark.triangle",
                        description: Text(errorMessage)
                    )
                } else if sparePartsVM.hasSearched &&
                            sparePartsVM.articles.isEmpty {
                    ContentUnavailableView(
                        "Keine Ersatzteile gefunden",
                        systemImage: "magnifyingglass",
                        description: Text("Versuche eine andere Artikelnummer.")
                    )
                } else {
                    List {
                        
                        ForEach(sparePartsVM.articles) { article in
                            NavigationLink {
                                SparePartDetailView(article: article)
                            } label: {
                                SparePartsCellView(article: article)
                            }
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                        
                    }
                    
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Ersatzteile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    func searchParts() {
        isSearchFocused = false
        Task {
            await sparePartsVM.searchSpareParts(articleNo: searchByArticleNo)
        }
    }
    
}

#Preview {
    SearchSparePartsView()
}

