//
//  ActivityViewModel.swift
//  StravaForMusic
//
//  Observable view model for managing activities
//

import Foundation
import SwiftUI

class ActivityViewModel: ObservableObject {
    @Published var activities: [Activity] = []

    init() {
        loadMockActivities()
    }

    // Pre-populate with realistic mock data
    private func loadMockActivities() {
        let mockActivities: [Activity] = [
            Activity(
                userName: "Sarah Chen",
                timestamp: Date().addingTimeInterval(-3600), // 1 hour ago
                title: "Morning Violin Practice",
                pieceName: "Bach Partita No. 2 in D minor",
                duration: 2700, // 45 minutes
                accuracyScore: 0.92,
                likes: 24,
                comments: 5
            ),
            Activity(
                userName: "Marcus Johnson",
                timestamp: Date().addingTimeInterval(-7200), // 2 hours ago
                title: "Vocal Warmups & Scales",
                pieceName: "Vaccai Method - Lesson 3",
                duration: 1800, // 30 minutes
                accuracyScore: 0.85,
                likes: 18,
                comments: 3
            ),
            Activity(
                userName: "Emily Rodriguez",
                timestamp: Date().addingTimeInterval(-14400), // 4 hours ago
                title: "Piano Etude Session",
                pieceName: "Chopin Etude Op. 10 No. 4",
                duration: 3600, // 60 minutes
                accuracyScore: 0.78,
                likes: 42,
                comments: 8
            ),
            Activity(
                userName: "Alex Kim",
                timestamp: Date().addingTimeInterval(-28800), // 8 hours ago
                title: "Guitar Fingerpicking",
                pieceName: "Recuerdos de la Alhambra",
                duration: 2100, // 35 minutes
                accuracyScore: 0.88,
                likes: 31,
                comments: 6
            ),
            Activity(
                userName: "Jordan Taylor",
                timestamp: Date().addingTimeInterval(-86400), // 1 day ago
                title: "Cello Practice",
                pieceName: "Elgar Cello Concerto - 1st Movement",
                duration: 4200, // 70 minutes
                accuracyScore: 0.81,
                likes: 56,
                comments: 12
            )
        ]

        activities = mockActivities
    }

    // Add a new activity to the beginning of the list
    func addActivity(_ activity: Activity) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            activities.insert(activity, at: 0)
        }
    }

    // Create and add activity from recording session
    func saveRecordedActivity(
        title: String,
        pieceName: String,
        duration: TimeInterval,
        accuracyScore: Double
    ) {
        let newActivity = Activity(
            userName: "You", // Current user
            timestamp: Date(),
            title: title.isEmpty ? "Practice Session" : title,
            pieceName: pieceName.isEmpty ? "Untitled Piece" : pieceName,
            duration: duration,
            accuracyScore: accuracyScore / 100.0, // Convert from 0-100 to 0-1
            likes: 0,
            comments: 0
        )
        addActivity(newActivity)
    }
}
