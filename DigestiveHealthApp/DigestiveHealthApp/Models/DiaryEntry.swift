//
//  DiaryEntry.swift
//  DigestiveHealthApp
//

import Foundation
import SwiftData

@Model
final class DiaryEntry {
    var id: UUID
    var date: Date
    var type: String // "sleep", "exercise", "breakfast", "snack", "lunch", "dinner", "drink", "symptom", "stress"
    var title: String
    var subtitle: String?
    var iconName: String
    var iconColor: String
    var details: String?
    var value: Double? // For numeric values like intensity, duration, quality

    init(id: UUID = UUID(), date: Date, type: String, title: String, subtitle: String? = nil, iconName: String, iconColor: String, details: String? = nil, value: Double? = nil) {
        self.id = id
        self.date = date
        self.type = type
        self.title = title
        self.subtitle = subtitle
        self.iconName = iconName
        self.iconColor = iconColor
        self.details = details
        self.value = value
    }
}
