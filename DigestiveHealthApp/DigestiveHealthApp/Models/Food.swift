//
//  Food.swift
//  DigestiveHealthApp
//

import Foundation
import SwiftData

@Model
final class Food {
    var id: UUID
    var name: String
    var category: String?
    var suspectScore: Double? // For analysis - correlation with symptoms
    var consumptionCount: Int

    init(id: UUID = UUID(), name: String, category: String? = nil, suspectScore: Double? = nil, consumptionCount: Int = 0) {
        self.id = id
        self.name = name
        self.category = category
        self.suspectScore = suspectScore
        self.consumptionCount = consumptionCount
    }
}
