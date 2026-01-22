//
//  AddMealView.swift
//  DigestiveHealthApp
//

import SwiftUI
import SwiftData

struct AddMealView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let selectedDate: Date
    let mealType: String

    @State private var mealName = ""
    @State private var brand = ""
    @State private var barcode = ""
    @State private var isRecipe = false
    @State private var ingredients: [MealIngredient] = []
    @State private var notes = ""
    @State private var showingAddIngredient = false
    @State private var newIngredientName = ""
    @State private var newIngredientQuantity = ""

    var body: some View {
        Form {
            Section {
                TextField("Name", text: $mealName)
                TextField("Brand", text: $brand)
                TextField("Barcode", text: $barcode)
                    .keyboardType(.numberPad)

                Toggle("Is Recipe?", isOn: $isRecipe)
            }

            Section(header: Text("INGREDIENTS")) {
                ForEach(ingredients, id: \.name) { ingredient in
                    HStack {
                        Text("Quantity")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Circle()
                            .fill(Color.orange)
                            .frame(width: 8, height: 8)

                        Text(ingredient.name)
                            .font(.system(size: 15))

                        Spacer()

                        Text(ingredient.quantity)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .onDelete { offsets in
                    ingredients.remove(atOffsets: offsets)
                }

                Button(action: { showingAddIngredient = true }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.green)
                        Text("Add...")
                            .foregroundColor(.primary)
                    }
                }
            }

            Section(header: Text("NOTES")) {
                TextEditor(text: $notes)
                    .frame(minHeight: 100)
            }
        }
        .navigationTitle(mealType.capitalized)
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
                    saveMeal()
                }
                .foregroundColor(.orange)
                .disabled(mealName.isEmpty)
            }
        }
        .sheet(isPresented: $showingAddIngredient) {
            NavigationStack {
                Form {
                    TextField("Ingredient Name", text: $newIngredientName)
                    TextField("Quantity", text: $newIngredientQuantity)
                }
                .navigationTitle("Add Ingredient")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showingAddIngredient = false
                            newIngredientName = ""
                            newIngredientQuantity = ""
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            if !newIngredientName.isEmpty {
                                ingredients.append(MealIngredient(name: newIngredientName, quantity: newIngredientQuantity))
                                newIngredientName = ""
                                newIngredientQuantity = ""
                                showingAddIngredient = false
                            }
                        }
                    }
                }
            }
        }
    }

    private func saveMeal() {
        // Create meal
        let meal = Meal(
            date: selectedDate,
            name: mealName,
            brand: brand.isEmpty ? nil : brand,
            barcode: barcode.isEmpty ? nil : barcode,
            isRecipe: isRecipe,
            ingredients: ingredients,
            notes: notes.isEmpty ? nil : notes
        )
        modelContext.insert(meal)

        // Create diary entry for this meal
        let entry = DiaryEntry(
            date: selectedDate,
            type: mealType,
            title: mealType.uppercased(),
            subtitle: mealName,
            iconName: "fork.knife",
            iconColor: "orange",
            details: brand.isEmpty ? nil : brand
        )
        modelContext.insert(entry)

        dismiss()
    }
}

#Preview {
    NavigationStack {
        AddMealView(selectedDate: Date(), mealType: "dinner")
            .modelContainer(for: [DiaryEntry.self, Meal.self, Symptom.self, Food.self])
    }
}
