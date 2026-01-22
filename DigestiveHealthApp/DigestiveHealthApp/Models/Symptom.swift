//
//  Symptom.swift
//  DigestiveHealthApp
//

import Foundation
import SwiftData

@Model
final class Symptom {
    var id: UUID
    var date: Date
    var symptoms: [SymptomEntry]

    init(id: UUID = UUID(), date: Date, symptoms: [SymptomEntry] = []) {
        self.id = id
        self.date = date
        self.symptoms = symptoms
    }
}

struct SymptomEntry: Codable, Identifiable {
    var id: UUID
    var name: String
    var severity: Int // 0-10 scale

    init(id: UUID = UUID(), name: String, severity: Int = 0) {
        self.id = id
        self.name = name
        self.severity = severity
    }
}

extension SymptomEntry {
    static let allSymptoms = [
        "Nausea",
        "Vomiting",
        "Diarrhea",
        "Stomach pain",
        "Headache",
        "Bloating",
        "Eczema",
        "Constipation",
        "Hayfever",
        "Asthma",
        "Heartburn"
    ]
}
