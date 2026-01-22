# Digestive Health App

A SwiftUI application for tracking digestive health, meals, symptoms, and identifying potential food triggers.

## Features

### 1. Daily Diary
- Track daily activities including:
  - Sleep quality
  - Exercise
  - Meals (breakfast, lunch, dinner, snacks)
  - Drinks
  - Symptoms
  - Stress levels
- Navigate between days to view historical data
- Add new entries with a simple tap

### 2. Meal Tracking
- Add detailed meal information:
  - Meal name and brand
  - Barcode scanning capability (placeholder)
  - Recipe ingredients with quantities
  - Additional notes
- Track meals as recipes or individual items

### 3. Symptom Tracking
- Monitor 11 common symptoms:
  - Nausea
  - Vomiting
  - Diarrhea
  - Stomach pain
  - Headache
  - Bloating
  - Eczema
  - Constipation
  - Hayfever
  - Asthma
  - Heartburn
- Rate each symptom on a scale of 0-10
- Track symptoms over time

### 4. Food Analysis
- Identify suspect foods based on symptom correlation
- Visual charts showing:
  - Top suspect foods for specific symptoms
  - Food consumption patterns
  - Symptom trends over time
- Simple correlation analysis (foods consumed within 6 hours before symptoms)

## Technical Details

### Architecture
- **SwiftUI** for the user interface
- **SwiftData** for local data persistence
- **Swift Charts** for data visualization

### Data Models
- `DiaryEntry`: Represents all diary entries (sleep, exercise, meals, symptoms, stress)
- `Meal`: Stores meal information with ingredients
- `Symptom`: Tracks symptoms with severity ratings
- `Food`: Individual food items for analysis

### Project Structure
```
DigestiveHealthApp/
├── DigestiveHealthApp.swift      # Main app entry point
├── ContentView.swift              # Tab view container
├── Models/
│   ├── DiaryEntry.swift          # Diary entry model
│   ├── Meal.swift                # Meal and ingredients model
│   ├── Symptom.swift             # Symptom tracking model
│   ├── Food.swift                # Food item model
│   └── SampleData.swift          # Sample data generator
├── Views/
│   ├── Diary/
│   │   ├── DiaryView.swift       # Main diary screen
│   │   └── AddEntryView.swift    # Add new entry menu
│   ├── Analysis/
│   │   └── AnalysisView.swift    # Food analysis screen
│   ├── Meals/
│   │   └── AddMealView.swift     # Meal entry form
│   └── Symptoms/
│       └── AddSymptomView.swift  # Symptom tracking form
└── Components/
    └── DiaryEntryRow.swift       # Reusable entry row component
```

## Requirements
- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## How to Run

1. Open the project in Xcode
2. Select a simulator or device
3. Build and run (Cmd + R)

## Sample Data

To populate the app with sample data for testing:
1. Import `SampleData` in your view
2. Call `SampleData.createSampleData(modelContext: modelContext)`
3. This will create 3 days of sample entries including meals, symptoms, and activities

## Future Enhancements

- Cloud sync with iCloud
- Export data to CSV/PDF
- More sophisticated analysis algorithms
- Photo attachments for meals
- Barcode scanning integration
- Custom symptom definitions
- Reminder notifications
- Dark mode support
- Widget for quick entry

## Design Inspiration

This app is based on food diary and symptom tracking apps that help users identify food sensitivities and intolerances through systematic tracking and correlation analysis.

## License

This is a prototype/mockup implementation for educational purposes.
