//
//  SampleData.swift
//  DigestiveHealthApp
//

import Foundation
import SwiftData

struct SampleData {
    static func createSampleData(modelContext: ModelContext) {
        let calendar = Calendar.current
        let today = Date()

        // Create sample entries for the last 3 days
        for dayOffset in 0..<3 {
            guard let date = calendar.date(byAdding: .day, value: -dayOffset, to: today) else { continue }

            // Sleep
            let sleepDate = calendar.date(bySettingHour: 7, minute: 15, second: 0, of: date) ?? date
            let sleepEntry = DiaryEntry(
                date: sleepDate,
                type: "sleep",
                title: "SLEEP QUALITY",
                subtitle: "Sleep Quality (7)",
                iconName: "moon.fill",
                iconColor: "purple"
            )
            modelContext.insert(sleepEntry)

            // Exercise
            let exerciseDate = calendar.date(bySettingHour: 9, minute: 30, second: 0, of: date) ?? date
            let exerciseEntry = DiaryEntry(
                date: exerciseDate,
                type: "exercise",
                title: "EXERCISE",
                subtitle: "10k run",
                iconName: "figure.run",
                iconColor: "orange",
                details: "Intensity (8)"
            )
            modelContext.insert(exerciseEntry)

            // Breakfast
            let breakfastDate = calendar.date(bySettingHour: 8, minute: 30, second: 0, of: date) ?? date
            let breakfastMeal = Meal(
                date: breakfastDate,
                name: "Oatmeal with berries",
                brand: "Homemade",
                isRecipe: true,
                ingredients: [
                    MealIngredient(name: "Oats", quantity: "1 cup"),
                    MealIngredient(name: "Cow's milk", quantity: "0.5 cup"),
                    MealIngredient(name: "Blueberries", quantity: "0.25 cup")
                ]
            )
            modelContext.insert(breakfastMeal)

            let breakfastEntry = DiaryEntry(
                date: breakfastDate,
                type: "breakfast",
                title: "BREAKFAST",
                subtitle: "Oatmeal with berries",
                iconName: "fork.knife",
                iconColor: "orange",
                details: "Homemade"
            )
            modelContext.insert(breakfastEntry)

            // Snack
            let snackDate = calendar.date(bySettingHour: 10, minute: 45, second: 0, of: date) ?? date
            let snackEntry = DiaryEntry(
                date: snackDate,
                type: "snack",
                title: "SNACK",
                subtitle: "Chocolate chip cookies",
                iconName: "fork.knife",
                iconColor: "orange"
            )
            modelContext.insert(snackEntry)

            // Lunch
            let lunchDate = calendar.date(bySettingHour: 12, minute: 30, second: 0, of: date) ?? date
            let lunchMeal = Meal(
                date: lunchDate,
                name: "Salmon sandwich",
                brand: "Homemade",
                isRecipe: true,
                ingredients: [
                    MealIngredient(name: "Salmon", quantity: "100g"),
                    MealIngredient(name: "Bread", quantity: "2 slices"),
                    MealIngredient(name: "Lettuce", quantity: "2 leaves")
                ]
            )
            modelContext.insert(lunchMeal)

            let lunchEntry = DiaryEntry(
                date: lunchDate,
                type: "lunch",
                title: "LUNCH",
                subtitle: "Salmon sandwich",
                iconName: "fork.knife",
                iconColor: "orange"
            )
            modelContext.insert(lunchEntry)

            // Symptom (only on some days)
            if dayOffset % 2 == 0 {
                let symptomDate = calendar.date(bySettingHour: 14, minute: 30, second: 0, of: date) ?? date
                let symptomEntry = DiaryEntry(
                    date: symptomDate,
                    type: "symptom",
                    title: "SYMPTOM",
                    subtitle: "Stomach pain",
                    iconName: "exclamationmark.triangle.fill",
                    iconColor: "red",
                    details: "Stomach pain (4)"
                )
                modelContext.insert(symptomEntry)

                let symptom = Symptom(
                    date: symptomDate,
                    symptoms: [
                        SymptomEntry(name: "Stomach pain", severity: 4),
                        SymptomEntry(name: "Bloating", severity: 3)
                    ]
                )
                modelContext.insert(symptom)
            }

            // Dinner
            let dinnerDate = calendar.date(bySettingHour: 19, minute: 30, second: 0, of: date) ?? date
            let dinnerMeal = Meal(
                date: dinnerDate,
                name: "Chili con carne",
                brand: "Homemade",
                isRecipe: true,
                ingredients: [
                    MealIngredient(name: "Beef, mince", quantity: "200g"),
                    MealIngredient(name: "Onion", quantity: "1"),
                    MealIngredient(name: "Chili powder", quantity: "1 tbsp"),
                    MealIngredient(name: "Mushroom", quantity: "50g"),
                    MealIngredient(name: "White rice", quantity: "0.5 cup")
                ]
            )
            modelContext.insert(dinnerMeal)

            let dinnerEntry = DiaryEntry(
                date: dinnerDate,
                type: "dinner",
                title: "DINNER",
                subtitle: "Chili con carne",
                iconName: "fork.knife",
                iconColor: "orange"
            )
            modelContext.insert(dinnerEntry)

            // Stress
            let stressDate = calendar.date(bySettingHour: 16, minute: 45, second: 0, of: date) ?? date
            let stressEntry = DiaryEntry(
                date: stressDate,
                type: "stress",
                title: "STRESS",
                subtitle: "Stress (7)",
                iconName: "brain.head.profile",
                iconColor: "gray"
            )
            modelContext.insert(stressEntry)
        }
    }
}
