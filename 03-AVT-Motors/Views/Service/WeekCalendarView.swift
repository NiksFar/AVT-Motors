//
//  WeekCalendarView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 30.10.26.
//


import SwiftUI

struct WeekCalendarView: View {

    @Binding var selectedDate: Date

    @State private var displayedWeek = Date()

    private let accentColor = Color(red: 0.24, green: 0.82, blue: 0.88)
    private let cardColor = Color(red: 0.07, green: 0.17, blue: 0.25)

    private let weekdays = ["Mo", "Di", "Mi", "Do", "Fr", "Sa", "So"]

    private var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = Locale(identifier: "de_DE")
        calendar.timeZone = TimeZone(identifier: "Europe/Berlin")!
        calendar.firstWeekday = 2
        return calendar
    }

    private var weekDays: [Date] {
        guard let startOfWeek = calendar.dateInterval(
            of: .weekOfYear,
            for: displayedWeek
        )?.start else {
            return []
        }

        return (0..<7).compactMap { day in
            calendar.date(
                byAdding: .day,
                value: day,
                to: startOfWeek
            )
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {

            // MARK: - Header

            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("TERMIN AUSWÄHLEN")
                        .font(.caption2.weight(.semibold))
                        .tracking(2)
                        .foregroundStyle(accentColor)

                    Text(
                        displayedWeek.formatted(
                            .dateTime
                                .month(.wide)
                                .year()
                                .locale(Locale(identifier: "de_DE"))
                        )
                    )
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                }

                Spacer()

                HStack(spacing: 12) {
                    navigationButton(
                        icon: "chevron.left",
                        offset: -1
                    )

                    navigationButton(
                        icon: "chevron.right",
                        offset: 1
                    )
                }
            }

            // MARK: - Week Days

            HStack(spacing: 6) {
                ForEach(Array(weekDays.enumerated()), id: \.offset) { index, day in
                    dayButton(day, weekday: weekdays[index])
                }
            }

            // MARK: - Selected Date

            HStack(spacing: 8) {
                Image(systemName: "calendar.badge.clock")
                    .foregroundStyle(accentColor)

                Text(
                    selectedDate.formatted(
                        .dateTime
                            .weekday(.wide)
                            .day()
                            .month(.wide)
                            .locale(Locale(identifier: "de_DE"))
                    )
                )
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.white.opacity(0.85))

                Spacer()
            }
        }
        .padding(20)
        .background {
            RoundedRectangle(cornerRadius: 24)
                .fill(cardColor)
                .overlay {
                    RoundedRectangle(cornerRadius: 24)
                        .strokeBorder(
                            .white.opacity(0.1),
                            lineWidth: 1
                        )
                }
        }
        .onAppear {
            displayedWeek = selectedDate
        }
        .onChange(of: selectedDate) { _, newDate in
            displayedWeek = newDate
        }
    }

    // MARK: - Navigation Button

    private func navigationButton(
        icon: String,
        offset: Int
    ) -> some View {
        Button {
            guard let newWeek = calendar.date(
                byAdding: .weekOfYear,
                value: offset,
                to: displayedWeek
            ) else {
                return
            }

            withAnimation(.easeInOut(duration: 0.2)) {
                displayedWeek = newWeek
            }
        } label: {
            Image(systemName: icon)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(accentColor)
                .frame(width: 36, height: 36)
                .background(
                    Color.white.opacity(0.08),
                    in: RoundedRectangle(cornerRadius: 11)
                )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Day Button

    private func dayButton(
        _ date: Date,
        weekday: String
    ) -> some View {

        let isSelected = calendar.isDate(
            date,
            inSameDayAs: selectedDate
        )

        let isToday = calendar.isDateInToday(date)

        let isPast = calendar.startOfDay(for: date)
            < calendar.startOfDay(for: Date())

        let isWeekend = calendar.isDateInWeekend(date)

        let isDisabled = isPast || isWeekend

        return Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedDate = date
            }
        } label: {
            VStack(spacing: 9) {
                Text(weekday)
                    .font(.caption2.weight(.medium))

                Text("\(calendar.component(.day, from: date))")
                    .font(.system(size: 17, weight: .semibold))

                Circle()
                    .fill(isToday ? (isSelected ? cardColor : accentColor) : .clear)
                    .frame(width: 4, height: 4)
            }
            .foregroundStyle(
                isSelected
                    ? cardColor
                    : .white.opacity(isDisabled ? 0.3 : 0.9)
            )
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .background {
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        isSelected
                            ? accentColor
                            : .white.opacity(0.05)
                    )
            }
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
    }
}

// MARK: - Preview

private struct WeekCalendarPreview: View {
    @State private var selectedDate = Calendar.current.date(
        from: DateComponents(year: 2026, month: 11, day: 2)
    ) ?? Date()

    var body: some View {
        WeekCalendarView(selectedDate: $selectedDate)
            .padding()
            .background(
                Color(red: 0.04, green: 0.12, blue: 0.22)
            )
    }
}

#Preview {
    WeekCalendarPreview()
}

