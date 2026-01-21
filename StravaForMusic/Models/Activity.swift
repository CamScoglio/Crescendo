//
//  Activity.swift
//  StravaForMusic
//
//  Data model for music practice activities
//

import Foundation

struct Activity: Identifiable {
    let id: UUID
    let userName: String
    let timestamp: Date
    let title: String
    let pieceName: String
    let duration: TimeInterval // in seconds
    let accuracyScore: Double // 0.0 to 1.0
    let waveformData: [Float] // Random floats for waveform visualization
    let likes: Int
    let comments: Int

    init(
        id: UUID = UUID(),
        userName: String,
        timestamp: Date,
        title: String,
        pieceName: String,
        duration: TimeInterval,
        accuracyScore: Double,
        waveformData: [Float]? = nil,
        likes: Int = 0,
        comments: Int = 0
    ) {
        self.id = id
        self.userName = userName
        self.timestamp = timestamp
        self.title = title
        self.pieceName = pieceName
        self.duration = duration
        self.accuracyScore = min(max(accuracyScore, 0.0), 1.0)
        self.waveformData = waveformData ?? Activity.generateRandomWaveform()
        self.likes = likes
        self.comments = comments
    }

    // Generate random waveform data for visualization
    static func generateRandomWaveform(count: Int = 40) -> [Float] {
        (0..<count).map { _ in Float.random(in: 0.2...1.0) }
    }

    // Format duration as mm:ss
    var formattedDuration: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    // Format accuracy as percentage
    var formattedAccuracy: String {
        return "\(Int(accuracyScore * 100))%"
    }

    // Format timestamp as relative time
    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
