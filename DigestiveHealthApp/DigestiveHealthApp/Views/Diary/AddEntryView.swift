//
//  AddEntryView.swift
//  DigestiveHealthApp
//

import SwiftUI
import SwiftData

struct AddEntryView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    let selectedDate: Date

    var body: some View {
        NavigationStack {
            List {
                Section {
                    AddEntryButton(icon: "moon.fill", title: "Sleep Quality", color: .purple) {
                        addEntry(type: "sleep", title: "Sleep Quality", iconName: "moon.fill", iconColor: "purple")
                    }

                    AddEntryButton(icon: "figure.run", title: "Exercise", color: .orange) {
                        addEntry(type: "exercise", title: "Exercise", iconName: "figure.run", iconColor: "orange")
                    }
                }

                Section(header: Text("Meals")) {
                    NavigationLink {
                        AddMealView(selectedDate: selectedDate, mealType: "breakfast")
                    } label: {
                        AddEntryButton(icon: "fork.knife", title: "Breakfast", color: .orange)
                    }

                    NavigationLink {
                        AddMealView(selectedDate: selectedDate, mealType: "lunch")
                    } label: {
                        AddEntryButton(icon: "fork.knife", title: "Lunch", color: .orange)
                    }

                    NavigationLink {
                        AddMealView(selectedDate: selectedDate, mealType: "dinner")
                    } label: {
                        AddEntryButton(icon: "fork.knife", title: "Dinner", color: .orange)
                    }

                    NavigationLink {
                        AddMealView(selectedDate: selectedDate, mealType: "snack")
                    } label: {
                        AddEntryButton(icon: "fork.knife", title: "Snack", color: .orange)
                    }

                    AddEntryButton(icon: "cup.and.saucer.fill", title: "Drink", color: .blue) {
                        addEntry(type: "drink", title: "Drink", iconName: "cup.and.saucer.fill", iconColor: "blue")
                    }
                }

                Section {
                    NavigationLink {
                        AddSymptomView(selectedDate: selectedDate)
                    } label: {
                        AddEntryButton(icon: "exclamationmark.triangle.fill", title: "Symptom", color: .red)
                    }

                    AddEntryButton(icon: "brain.head.profile", title: "Stress", color: .gray) {
                        addEntry(type: "stress", title: "Stress", iconName: "brain.head.profile", iconColor: "gray")
                    }
                }
            }
            .navigationTitle("Add Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func addEntry(type: String, title: String, iconName: String, iconColor: String) {
        let entry = DiaryEntry(
            date: selectedDate,
            type: type,
            title: title,
            iconName: iconName,
            iconColor: iconColor
        )
        modelContext.insert(entry)
        dismiss()
    }
}

struct AddEntryButton: View {
    let icon: String
    let title: String
    let color: Color
    var action: (() -> Void)? = nil

    var body: some View {
        if let action = action {
            Button(action: action) {
                entryContent
            }
        } else {
            entryContent
        }
    }

    private var entryContent: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: 40, height: 40)

                Image(systemName: icon)
                    .foregroundColor(.white)
                    .font(.system(size: 18))
            }

            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.primary)

            Spacer()
        }
    }
}

#Preview {
    AddEntryView(selectedDate: Date())
        .modelContainer(for: [DiaryEntry.self, Meal.self, Symptom.self, Food.self])
}
