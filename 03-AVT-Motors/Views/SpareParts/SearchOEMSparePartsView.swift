//
//  SearchOEMSparePartsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import SwiftUI

struct SearchOEMSparePartsView: View {

    @State private var oemSparePartsVM: OEMSparePartsViewModel
    @State private var searchByOEMNumber = ""
    @FocusState private var isSearchFocused: Bool

    init() {
        _oemSparePartsVM = State(
            initialValue: OEMSparePartsViewModel(
                repository: OEMSparePartsMockRepository()
            )
        )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // MARK: - Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("OEM-Nummer suchen")
                        .font(.largeTitle.bold())

                    Text("Finde passende Ersatzteile anhand der Originalteilenummer.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                // MARK: - Search Field
                VStack(alignment: .leading, spacing: 12) {
                    Text("Originalteilenummer")
                        .font(.headline)

                    TextField(
                        "z. B. 8F0513035N",
                        text: $searchByOEMNumber
                    )
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
                    .submitLabel(.search)
                    .focused($isSearchFocused)
                    .onSubmit {
                        searchParts()
                    }
                }

                // MARK: - Search Button
                Button {
                    searchParts()
                } label: {
                    HStack {
                        if oemSparePartsVM.isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Label("Suchen", systemImage: "magnifyingglass")
                        }
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(
                        Color(red: 0.08, green: 0.25, blue: 0.50)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(
                    searchByOEMNumber
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .isEmpty || oemSparePartsVM.isLoading
                )

                // MARK: - Search Results
                if oemSparePartsVM.isLoading {
                    ProgressView("Ersatzteile werden gesucht...")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical)

                } else if let errorMessage = oemSparePartsVM.errorMessage {
                    ContentUnavailableView(
                        "Fehler bei der Suche",
                        systemImage: "exclamationmark.triangle",
                        description: Text(errorMessage)
                    )

                } else if oemSparePartsVM.hasSearched
                            && oemSparePartsVM.articles.isEmpty {
                    ContentUnavailableView(
                        "Keine Ersatzteile gefunden",
                        systemImage: "magnifyingglass",
                        description: Text(
                            "Für diese OEM-Nummer wurden keine passenden Ersatzteile gefunden."
                        )
                    )

                } else if !oemSparePartsVM.articles.isEmpty {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Suchergebnisse")
                            .font(.title3.bold())

                        LazyVStack(spacing: 12) {
                            ForEach(oemSparePartsVM.articles) { article in
                                NavigationLink {
                                    SparePartDetailView(article: article)
                                } label: {
                                    SparePartsCellView(article: article)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }

                Spacer(minLength: 0)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("OEM-Suche")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Search
    private func searchParts() {
        isSearchFocused = false

        Task {
            await oemSparePartsVM.searchSpareParts(
                oemNumber: searchByOEMNumber
            )
        }
    }
}

#Preview {
    NavigationStack {
        SearchOEMSparePartsView()
    }
}
