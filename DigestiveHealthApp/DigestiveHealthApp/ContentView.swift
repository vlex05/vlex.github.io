//
//  ContentView.swift
//  DigestiveHealthApp
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            DiaryView()
                .tabItem {
                    Label("Diary", systemImage: "book.fill")
                }
                .tag(0)

            AnalysisView()
                .tabItem {
                    Label("Analysis", systemImage: "chart.bar.fill")
                }
                .tag(1)

            Text("Organise")
                .tabItem {
                    Label("Organise", systemImage: "folder.fill")
                }
                .tag(2)

            Text("More")
                .tabItem {
                    Label("More", systemImage: "ellipsis")
                }
                .tag(3)
        }
        .accentColor(.orange)
    }
}

#Preview {
    ContentView()
}
