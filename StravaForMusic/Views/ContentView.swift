//
//  ContentView.swift
//  StravaForMusic
//
//  Main content view with TabView navigation
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var activityViewModel: ActivityViewModel
    @State private var selectedTab: Int = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem {
                    Label("Feed", systemImage: "house.fill")
                }
                .tag(0)

            RecorderView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Record", systemImage: "mic.circle.fill")
                }
                .tag(1)
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
        .environmentObject(ActivityViewModel())
}
