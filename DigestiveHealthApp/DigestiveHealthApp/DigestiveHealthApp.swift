//
//  DigestiveHealthApp.swift
//  DigestiveHealthApp
//
//  Created on 2026-01-22.
//

import SwiftUI
import SwiftData

@main
struct DigestiveHealthApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [DiaryEntry.self, Meal.self, Symptom.self, Food.self])
    }
}
