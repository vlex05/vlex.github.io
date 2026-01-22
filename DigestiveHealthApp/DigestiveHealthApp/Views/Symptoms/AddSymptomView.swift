//
//  AddSymptomView.swift
//  DigestiveHealthApp
//

import SwiftUI
import SwiftData

struct AddSymptomView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let selectedDate: Date
    @State private var symptoms: [SymptomEntry]

    init(selectedDate: Date) {
        self.selectedDate = selectedDate
        // Initialize with all symptoms at 0 severity
        _symptoms = State(initialValue: SymptomEntry.allSymptoms.map { name in
            SymptomEntry(name: name, severity: 0)
        })
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 20))

                    Text("Symptoms")
                        .font(.headline)
                        .foregroundColor(.white)

                    Spacer()

                    Text(formatTime(selectedDate))
                        .font(.subheadline)
                        .foregroundColor(.white)

                    Text(formatDate(selectedDate))
                        .font(.subheadline)
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color.orange)

                // Symptoms list
                ScrollView {
                    VStack(spacing: 0) {
                        Text("SYMPTOMS")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                            .padding(.top, 16)

                        ForEach($symptoms) { $symptom in
                            SymptomSliderRow(symptom: $symptom)
                        }

                        Text("Organize symptoms...")
                            .font(.subheadline)
                            .foregroundColor(.orange)
                            .padding(.vertical, 20)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.orange)
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        saveSymptoms()
                    }
                    .foregroundColor(.orange)
                }
            }
        }
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE dd MMM yyyy"
        return formatter.string(from: date)
    }

    private func saveSymptoms() {
        // Filter symptoms with severity > 0
        let activeSymptoms = symptoms.filter { $0.severity > 0 }

        if !activeSymptoms.isEmpty {
            // Create symptom entry
            let symptomEntry = Symptom(date: selectedDate, symptoms: activeSymptoms)
            modelContext.insert(symptomEntry)

            // Create diary entry for each symptom
            for symptom in activeSymptoms {
                let entry = DiaryEntry(
                    date: selectedDate,
                    type: "symptom",
                    title: "SYMPTOM",
                    subtitle: symptom.name,
                    iconName: "exclamationmark.triangle.fill",
                    iconColor: "red",
                    details: "\(symptom.name) (\(symptom.severity))"
                )
                modelContext.insert(entry)
            }
        }

        dismiss()
    }
}

struct SymptomSliderRow: View {
    @Binding var symptom: SymptomEntry

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(symptom.name)
                    .font(.system(size: 15))

                Spacer()

                Text("\(symptom.severity)")
                    .font(.system(size: 15, weight: .semibold))
            }
            .padding(.horizontal)

            HStack(spacing: 8) {
                Text("LOW")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(width: 40, alignment: .leading)

                Slider(value: Binding(
                    get: { Double(symptom.severity) },
                    set: { symptom.severity = Int($0) }
                ), in: 0...10, step: 1)
                .accentColor(.orange)

                Text("HIGH")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(width: 40, alignment: .trailing)
            }
            .padding(.horizontal)
            .padding(.bottom, 12)
        }
    }
}

#Preview {
    AddSymptomView(selectedDate: Date())
        .modelContainer(for: [DiaryEntry.self, Meal.self, Symptom.self, Food.self])
}
