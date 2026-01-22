//
//  AnalysisView.swift
//  DigestiveHealthApp
//

import SwiftUI
import SwiftData
import Charts

struct AnalysisView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var meals: [Meal]
    @Query private var symptoms: [Symptom]

    @State private var selectedSymptom = "Stomach Pain"
    @State private var searchText = ""
    @State private var selectedTab = 0

    var suspectFoods: [(String, Double)] {
        // Simple correlation analysis
        var foodScores: [String: (count: Int, symptomCount: Int)] = [:]

        // Get all ingredients from meals
        for meal in meals {
            let mealTime = meal.date

            // Check if symptoms occurred within 6 hours of this meal
            let hasSymptom = symptoms.contains { symptom in
                let timeDiff = abs(symptom.date.timeIntervalSince(mealTime))
                return timeDiff <= 6 * 3600 && symptom.symptoms.contains { $0.name == selectedSymptom }
            }

            for ingredient in meal.ingredients {
                if foodScores[ingredient.name] == nil {
                    foodScores[ingredient.name] = (0, 0)
                }
                foodScores[ingredient.name]!.count += 1
                if hasSymptom {
                    foodScores[ingredient.name]!.symptomCount += 1
                }
            }
        }

        // Calculate scores (percentage of times food was followed by symptom)
        let scores = foodScores.map { (name, data) -> (String, Double) in
            let score = data.count > 0 ? Double(data.symptomCount) / Double(data.count) * 100 : 0
            return (name, score)
        }

        return scores.sorted { $0.1 > $1.1 }.prefix(15).map { $0 }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Tab selector
                Picker("View", selection: $selectedTab) {
                    Text("Analysis").tag(0)
                    Text("Results").tag(1)
                    Text("Configure").tag(2)
                }
                .pickerStyle(.segmented)
                .padding()
                .background(Color.orange)

                if selectedTab == 0 {
                    // Analysis view
                    VStack(spacing: 16) {
                        // Search and filters
                        HStack {
                            TextField("Search", text: $searchText)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 100)

                            Button("SCORES") {}
                                .buttonStyle(.bordered)

                            Button("RATIO") {}
                                .buttonStyle(.bordered)

                            Button("Analyze") {}
                                .buttonStyle(.borderedProminent)
                                .tint(.orange)
                        }
                        .padding(.horizontal)

                        // Symptom selector
                        HStack {
                            Image(systemName: "line.3.horizontal.decrease")
                                .foregroundColor(.gray)

                            VStack(alignment: .leading) {
                                Text("TOP SUSPECTS FOR")
                                    .font(.caption)
                                    .foregroundColor(.secondary)

                                Text(selectedSymptom)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }

                            Spacer()
                        }
                        .padding(.horizontal)

                        // Suspect foods list
                        if suspectFoods.isEmpty {
                            VStack(spacing: 16) {
                                Image(systemName: "chart.bar")
                                    .font(.system(size: 50))
                                    .foregroundColor(.gray)
                                Text("No data available")
                                    .foregroundColor(.gray)
                                Text("Add meals and symptoms to see analysis")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        } else {
                            ScrollView {
                                VStack(spacing: 0) {
                                    ForEach(Array(suspectFoods.enumerated()), id: \.element.0) { index, food in
                                        FoodSuspectRow(
                                            foodName: food.0,
                                            score: food.1,
                                            color: getColor(for: index)
                                        )
                                    }
                                }
                            }
                        }

                        Spacer()
                    }
                } else if selectedTab == 1 {
                    // Results view with chart
                    ResultsDetailView(suspectFoods: suspectFoods)
                } else {
                    // Configure view
                    Text("Configure analysis settings")
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func getColor(for index: Int) -> Color {
        let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]
        return colors[index % colors.count]
    }
}

struct FoodSuspectRow: View {
    let foodName: String
    let score: Double
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)

            Text(foodName)
                .font(.system(size: 15))

            Spacer()

            // Score bar
            GeometryReader { geometry in
                HStack(spacing: 0) {
                    Rectangle()
                        .fill(color)
                        .frame(width: geometry.size.width * (score / 100), height: 20)

                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: geometry.size.width * (1 - score / 100), height: 20)
                }
            }
            .frame(width: 150, height: 20)
            .cornerRadius(4)

            Text("\(Int(score))%")
                .font(.system(size: 13))
                .foregroundColor(.secondary)
                .frame(width: 40, alignment: .trailing)
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
}

struct ResultsDetailView: View {
    let suspectFoods: [(String, Double)]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Chart
                if !suspectFoods.isEmpty {
                    VStack(alignment: .leading) {
                        Text("SYMPTOM")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Text("⚠ Stomach pain")
                            .font(.subheadline)
                            .fontWeight(.semibold)

                        Chart {
                            ForEach(Array(suspectFoods.prefix(10).enumerated()), id: \.element.0) { index, food in
                                BarMark(
                                    x: .value("Food", food.0),
                                    y: .value("Score", food.1)
                                )
                                .foregroundStyle(Color.orange)
                            }
                        }
                        .frame(height: 200)
                    }
                    .padding()
                }

                // Symptom & Item Trends
                VStack(alignment: .leading) {
                    Text("SYMPTOM & ITEM TRENDS")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)

                    HStack(spacing: 8) {
                        Button("4 mo.") {}
                            .buttonStyle(.bordered)
                            .tint(.gray)

                        Button("8 mo.") {}
                            .buttonStyle(.bordered)
                            .tint(.gray)

                        Button("12 mo.") {}
                            .buttonStyle(.bordered)
                            .tint(.orange)
                    }
                    .padding(.horizontal)

                    // Timeline chart placeholder
                    Chart {
                        LineMark(
                            x: .value("Month", "Dec"),
                            y: .value("Count", 2)
                        )
                        LineMark(
                            x: .value("Month", "Jan"),
                            y: .value("Count", 8)
                        )
                        LineMark(
                            x: .value("Month", "Feb"),
                            y: .value("Count", 5)
                        )
                    }
                    .foregroundStyle(Color.green)
                    .frame(height: 150)
                    .padding()
                }

                // Legend
                HStack(spacing: 16) {
                    HStack {
                        Circle()
                            .fill(Color.orange)
                            .frame(width: 8, height: 8)
                        Text("Stomach pain")
                            .font(.caption)
                    }

                    HStack {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 8, height: 8)
                        Text("Dairy")
                            .font(.caption)
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    AnalysisView()
        .modelContainer(for: [DiaryEntry.self, Meal.self, Symptom.self, Food.self])
}
