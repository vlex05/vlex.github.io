//
//  Meal.swift
//  DigestiveHealthApp
//

import Foundation
import SwiftData

@Model
final class Meal {
    var id: UUID
    var date: Date
    var name: String
    var brand: String?
    var barcode: String?
    var isRecipe: Bool
    var ingredients: [MealIngredient]
    var notes: String?

    init(id: UUID = UUID(), date: Date, name: String, brand: String? = nil, barcode: String? = nil, isRecipe: Bool = false, ingredients: [MealIngredient] = [], notes: String? = nil) {
        self.id = id
        self.date = date
        self.name = name
        self.brand = brand
        self.barcode = barcode
        self.isRecipe = isRecipe
        self.ingredients = ingredients
        self.notes = notes
    }
}

struct MealIngredient: Codable {
    var name: String
    var quantity: String

    init(name: String, quantity: String) {
        self.name = name
        self.quantity = quantity
    }
}
