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
                repository: OEMSparePartsAPIRepository()
            )
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // MARK: - Header
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text("OEM-Nummer suchen")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                    
                    Text(
                        "Finde passende Ersatzteile anhand der Originalteilenummer."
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
        .navigationTitle("OEM-Suche")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
    
    // MARK: - Search Section
    
    private var searchSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Label(
                "Originalteilenummer",
                systemImage: "barcode.viewfinder"
            )
            .font(.headline)
            .foregroundStyle(AVTTheme.accentColor)
            
            TextField(
                "",
                text: $searchByOEMNumber,
                prompt: Text("z. B. 8F0513035N")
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
                    
                    if oemSparePartsVM.isLoading {
                        ProgressView()
                            .tint(AVTTheme.cardColor)
                    } else {
                        Image(systemName: "magnifyingglass")
                    }
                    
                    Text(
                        oemSparePartsVM.isLoading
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
        
        if oemSparePartsVM.isLoading {
            
            statusView(
                title: "Suche läuft...",
                message: "Ersatzteile werden gesucht.",
                icon: "barcode.viewfinder"
            )
            
        } else if let errorMessage = oemSparePartsVM.errorMessage {
            
            statusView(
                title: "Fehler bei der Suche",
                message: errorMessage,
                icon: "exclamationmark.triangle"
            )
            
        } else if oemSparePartsVM.hasSearched &&
                    oemSparePartsVM.articles.isEmpty {
            
            statusView(
                title: "Keine Ersatzteile gefunden",
                message: "Für diese OEM-Nummer wurden keine passenden Ersatzteile gefunden.",
                icon: "shippingbox"
            )
            
        } else if !oemSparePartsVM.articles.isEmpty {
            
            VStack(alignment: .leading, spacing: 16) {
                
                HStack(spacing: 10) {
                    
                    Image(systemName: "shippingbox.fill")
                        .foregroundStyle(AVTTheme.accentColor)
                    
                    Text("Suchergebnisse")
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    Spacer()
                    
                    Text("\(oemSparePartsVM.articles.count)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AVTTheme.accentColor)
                }
                
                VStack(spacing: 12) {
                    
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
            
        } else {
            
            statusView(
                title: "OEM-Ersatzteile finden",
                message: "Gib eine Originalteilenummer ein, um die Suche zu starten.",
                icon: "barcode.viewfinder"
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
        searchByOEMNumber
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty || oemSparePartsVM.isLoading
    }
    
    // MARK: - Search
    
    private func searchParts() {
        guard !isSearchDisabled else { return }
        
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

