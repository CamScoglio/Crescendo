//
//  StravaForMusicApp.swift
//  StravaForMusic
//
//  A high-fidelity investor demo for "Strava for Music"
//  Built with SwiftUI - No external dependencies
//

import SwiftUI

@main
struct StravaForMusicApp: App {
    @StateObject private var activityViewModel = ActivityViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(activityViewModel)
        }
    }
}
