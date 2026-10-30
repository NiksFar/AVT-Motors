//
//  ServiceView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 26.10.26.
//


import SwiftUI

struct ServiceView: View {

    @State private var viewModel = ServiceViewModel(
        repository: FirebaseServiceRepository()
    )

    @State private var selectedDate = Date()
    @State private var selectedSlot: ServiceSlot?
    @State private var didSelectInitialDate = false

    private let accentColor = Color(
        red: 0.24,
        green: 0.82,
        blue: 0.88
    )

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    private var filteredSlots: [ServiceSlot] {
        viewModel.slots
            .filter { slot in
                Calendar.current.isDate(
                    slot.startTime,
                    inSameDayAs: selectedDate
                ) && slot.startTime > Date()
            }
            .sorted { $0.startTime < $1.startTime }
    }

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background

                LinearGradient(
                    colors: [
                        Color(red: 0.04, green: 0.12, blue: 0.22),
                        Color(red: 0.07, green: 0.21, blue: 0.33),
                        Color(red: 0.03, green: 0.09, blue: 0.17)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 28) {

                        // MARK: - Header

                        VStack(alignment: .leading, spacing: 12) {

                            HStack(spacing: 10) {
                                Image(systemName: "wrench.and.screwdriver.fill")
                                    .font(.title2)
                                    .foregroundStyle(accentColor)

                                Text("AVT MOTORS")
                                    .font(.caption.weight(.bold))
                                    .tracking(2.5)
                                    .foregroundStyle(accentColor)
                            }

                            Text("Servicetermin buchen")
                                .font(.system(
                                    size: 30,
                                    weight: .bold,
                                    design: .rounded
                                ))
                                .foregroundStyle(.white)

                            Text("Wählen Sie einen passenden Termin für Ihr Fahrzeug.")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.65))
                        }

                        // MARK: - Calendar

                        WeekCalendarView(selectedDate: $selectedDate)

                        // MARK: - Available Slots

                        VStack(alignment: .leading, spacing: 18) {

                            HStack {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Verfügbare Termine")
                                        .font(.title3.bold())
                                        .foregroundStyle(.white)

                                    Text("Wählen Sie Ihre gewünschte Uhrzeit")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.6))
                                }

                                Spacer()

                                Text("\(filteredSlots.count) Termine")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(accentColor)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(
                                        accentColor.opacity(0.12),
                                        in: Capsule()
                                    )
                            }

                            if filteredSlots.isEmpty {
                                emptyState
                            } else {
                                LazyVGrid(
                                    columns: columns,
                                    spacing: 12
                                ) {
                                    ForEach(filteredSlots) { slot in
                                        Button {
                                            selectedSlot = slot
                                        } label: {
                                            ServiceSlotCell(slot: slot)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }

                        // MARK: - Info

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "info.circle")
                                .foregroundStyle(accentColor)

                            Text("Alle Servicetermine dauern 90 Minuten. Bitte erscheinen Sie pünktlich zu Ihrem Termin.")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.6))
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            .white.opacity(0.05),
                            in: RoundedRectangle(cornerRadius: 16)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                    .padding(.bottom, 40)
                }
                .scrollIndicators(.hidden)
            }
            .toolbar(.hidden, for: .navigationBar)
            
            .sheet(item: $selectedSlot) { slot in
                BookingView(
                    slot: slot,
                    serviceViewModel: viewModel
                )
                .presentationDetents([.large])
            }
            
        }
        .onAppear {
            viewModel.observeSlots()
        }
        .onDisappear {
            viewModel.stopObservingSlots()
        }
        .onChange(of: viewModel.slots.count) { _, count in
            guard !didSelectInitialDate, count > 0 else {
                return
            }

            didSelectInitialDate = true

            if let firstSlot = viewModel.slots
                .filter({ $0.startTime > Date() })
                .min(by: { $0.startTime < $1.startTime }) {

                selectedDate = firstSlot.startTime
            }
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 14) {

            Image(systemName: "calendar.badge.exclamationmark")
                .font(.system(size: 36))
                .foregroundStyle(accentColor)

            Text("Keine verfügbaren Termine")
                .font(.headline)
                .foregroundStyle(.white)

            Text("Für diesen Tag sind keine freien Termine verfügbar. Bitte wählen Sie einen anderen Tag.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.6))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 42)
        .padding(.horizontal, 20)
        .background(
            Color.white.opacity(0.05),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}

#Preview {
    ServiceView()
}

