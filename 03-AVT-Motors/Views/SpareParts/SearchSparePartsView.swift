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
                repository: SparePartsAPIRepository()
            )
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // MARK: - Header
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text("Ersatzteile suchen")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                    
                    Text(
                        "Finde passende Ersatzteile anhand der Artikelnummer."
                    )
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
                }
                
                // MARK: - Search Card
                
                searchSection
                
                // MARK: - Search Results
                
                searchResultsSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 36)
        }
        .scrollIndicators(.hidden)
        .scrollDismissesKeyboard(.interactively)
        .avtBackground()
        .navigationTitle("Ersatzteile suchen")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
    
    // MARK: - Search Section
    
    private var searchSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Label(
                "Artikelnummer",
                systemImage: "magnifyingglass"
            )
            .font(.headline)
            .foregroundStyle(AVTTheme.accentColor)
            
            TextField(
                "",
                text: $searchByArticleNo,
                prompt: Text("z. B. C 2029")
                    .foregroundStyle(.white.opacity(0.4))
            )
            .font(.body)
            .foregroundStyle(.white)
            .tint(AVTTheme.accentColor)
            .textInputAutocapitalization(.characters)
            .autocorrectionDisabled()
            .focused($isSearchFocused)
            .submitLabel(.search)
            .onSubmit {
                searchParts()
            }
            .padding(14)
            .background(
                Color.black.opacity(0.22),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(
                        isSearchFocused
                        ? AVTTheme.accentColor
                        : .white.opacity(0.10),
                        lineWidth: 1
                    )
            }
            
            // MARK: - Search Button
            
            Button {
                searchParts()
            } label: {
                HStack(spacing: 10) {
                    
                    if sparePartsVM.isLoading {
                        ProgressView()
                            .tint(AVTTheme.cardColor)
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
                .foregroundStyle(AVTTheme.cardColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(
                    AVTTheme.accentColor,
                    in: RoundedRectangle(
                        cornerRadius: AVTTheme.buttonCornerRadius
                    )
                )
                .opacity(isSearchDisabled ? 0.5 : 1)
            }
            .buttonStyle(.plain)
            .disabled(isSearchDisabled)
        }
        .padding(16)
        .avtCardStyle()
    }
    
    // MARK: - Search Results
    
    @ViewBuilder
    private var searchResultsSection: some View {
        
        if sparePartsVM.isLoading {
            
            statusView(
                title: "Suche läuft...",
                message: "Ersatzteile werden gesucht.",
                icon: "magnifyingglass"
            )
            
        } else if let errorMessage = sparePartsVM.errorMessage {
            
            statusView(
                title: "Fehler bei der Suche",
                message: errorMessage,
                icon: "exclamationmark.triangle"
            )
            
        } else if sparePartsVM.hasSearched &&
                    sparePartsVM.articles.isEmpty {
            
            statusView(
                title: "Keine Ersatzteile gefunden",
                message: "Versuche eine andere Artikelnummer.",
                icon: "shippingbox"
            )
            
        } else if !sparePartsVM.articles.isEmpty {
            
            VStack(alignment: .leading, spacing: 16) {
                
                HStack(spacing: 10) {
                    
                    Image(systemName: "shippingbox.fill")
                        .foregroundStyle(AVTTheme.accentColor)
                    
                    Text("Suchergebnisse")
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    Spacer()
                    
                    Text("\(sparePartsVM.articles.count)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AVTTheme.accentColor)
                }
                
                VStack(spacing: 12) {
                    
                    ForEach(sparePartsVM.articles) { article in
                        
                        NavigationLink {
                            SparePartDetailView(article: article)
                        } label: {
                            SparePartsCellView(article: article)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            
        } else {
            
            statusView(
                title: "Ersatzteile finden",
                message: "Gib eine Artikelnummer ein, um die Suche zu starten.",
                icon: "shippingbox"
            )
        }
    }
    
    // MARK: - Status View
    
    private func statusView(
        title: String,
        message: String,
        icon: String
    ) -> some View {
        VStack(spacing: 12) {
            
            Image(systemName: icon)
                .font(.system(size: 36))
                .foregroundStyle(AVTTheme.accentColor)
                .frame(width: 72, height: 72)
                .background(
                    AVTTheme.accentColor.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 20)
                )
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
            
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.6))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .avtCardStyle()
    }
    
    // MARK: - Validation
    
    private var isSearchDisabled: Bool {
        searchByArticleNo
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty || sparePartsVM.isLoading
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


