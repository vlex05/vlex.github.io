//
//  DiaryEntryRow.swift
//  DigestiveHealthApp
//

import SwiftUI

struct DiaryEntryRow: View {
    let entry: DiaryEntry

    var body: some View {
        HStack(spacing: 12) {
            // Icon
            ZStack {
                Circle()
                    .fill(iconBackgroundColor)
                    .frame(width: 44, height: 44)

                Image(systemName: entry.iconName)
                    .foregroundColor(.white)
                    .font(.system(size: 20))
            }

            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(entry.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)

                    if entry.type == "symptom" {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.orange)
                            .font(.system(size: 14))
                    }
                }

                if let subtitle = entry.subtitle {
                    Text(subtitle)
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)
                }

                if let details = entry.details {
                    Text(details)
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // Time
            Text(formatTime(entry.date))
                .font(.system(size: 13))
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 8)
    }

    private var iconBackgroundColor: Color {
        switch entry.iconColor {
        case "purple": return Color.purple
        case "orange": return Color.orange
        case "red": return Color.red
        case "blue": return Color.blue
        case "gray": return Color.gray
        default: return Color.orange
        }
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
}
