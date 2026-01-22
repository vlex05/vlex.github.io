//
//  DiaryView.swift
//  DigestiveHealthApp
//

import SwiftUI
import SwiftData

struct DiaryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \DiaryEntry.date, order: .reverse) private var entries: [DiaryEntry]
    @State private var selectedDate = Date()
    @State private var showingAddMenu = false

    var filteredEntries: [DiaryEntry] {
        entries.filter { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    // Date selector
                    HStack {
                        Button(action: { selectedDate = Calendar.current.date(byAdding: .day, value: -1, to: selectedDate) ?? selectedDate }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                        }

                        Spacer()

                        Text(formatDate(selectedDate))
                            .font(.headline)
                            .foregroundColor(.white)

                        Spacer()

                        Button(action: { selectedDate = Calendar.current.date(byAdding: .day, value: 1, to: selectedDate) ?? selectedDate }) {
                            Image(systemName: "chevron.right")
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    .background(Color.orange)

                    // Entry list
                    if filteredEntries.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "book.closed")
                                .font(.system(size: 60))
                                .foregroundColor(.gray)
                            Text("No entries for this day")
                                .font(.headline)
                                .foregroundColor(.gray)
                            Text("Tap + to add an entry")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        List {
                            ForEach(filteredEntries) { entry in
                                DiaryEntryRow(entry: entry)
                            }
                            .onDelete(perform: deleteEntries)
                        }
                        .listStyle(.plain)
                    }
                }

                // Floating add button
                Button(action: { showingAddMenu = true }) {
                    Image(systemName: "plus")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Color.orange)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding(.bottom, 20)
            }
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingAddMenu) {
                AddEntryView(selectedDate: selectedDate)
            }
        }
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE MMM dd"
        return formatter.string(from: date)
    }

    private func deleteEntries(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(filteredEntries[index])
        }
    }
}

#Preview {
    DiaryView()
        .modelContainer(for: [DiaryEntry.self, Meal.self, Symptom.self, Food.self])
}
