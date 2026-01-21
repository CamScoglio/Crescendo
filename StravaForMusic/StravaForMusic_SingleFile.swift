//
//  StravaForMusic_SingleFile.swift
//  StravaForMusic
//
//  Complete single-file version for easy Xcode setup
//  A high-fidelity investor demo for "Strava for Music"
//
//  INSTRUCTIONS:
//  1. Create a new Xcode iOS App project (SwiftUI, Swift)
//  2. Delete ContentView.swift
//  3. Replace the contents of YourAppNameApp.swift with this entire file
//  4. Build and run!
//

import SwiftUI
import Foundation

// MARK: - App Entry Point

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

// MARK: - Models

struct Activity: Identifiable {
    let id: UUID
    let userName: String
    let timestamp: Date
    let title: String
    let pieceName: String
    let duration: TimeInterval
    let accuracyScore: Double
    let waveformData: [Float]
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

    static func generateRandomWaveform(count: Int = 40) -> [Float] {
        (0..<count).map { _ in Float.random(in: 0.2...1.0) }
    }

    var formattedDuration: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var formattedAccuracy: String {
        return "\(Int(accuracyScore * 100))%"
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}

// MARK: - View Models

class ActivityViewModel: ObservableObject {
    @Published var activities: [Activity] = []

    init() {
        loadMockActivities()
    }

    private func loadMockActivities() {
        let mockActivities: [Activity] = [
            Activity(
                userName: "Sarah Chen",
                timestamp: Date().addingTimeInterval(-3600),
                title: "Morning Violin Practice",
                pieceName: "Bach Partita No. 2 in D minor",
                duration: 2700,
                accuracyScore: 0.92,
                likes: 24,
                comments: 5
            ),
            Activity(
                userName: "Marcus Johnson",
                timestamp: Date().addingTimeInterval(-7200),
                title: "Vocal Warmups & Scales",
                pieceName: "Vaccai Method - Lesson 3",
                duration: 1800,
                accuracyScore: 0.85,
                likes: 18,
                comments: 3
            ),
            Activity(
                userName: "Emily Rodriguez",
                timestamp: Date().addingTimeInterval(-14400),
                title: "Piano Etude Session",
                pieceName: "Chopin Etude Op. 10 No. 4",
                duration: 3600,
                accuracyScore: 0.78,
                likes: 42,
                comments: 8
            ),
            Activity(
                userName: "Alex Kim",
                timestamp: Date().addingTimeInterval(-28800),
                title: "Guitar Fingerpicking",
                pieceName: "Recuerdos de la Alhambra",
                duration: 2100,
                accuracyScore: 0.88,
                likes: 31,
                comments: 6
            ),
            Activity(
                userName: "Jordan Taylor",
                timestamp: Date().addingTimeInterval(-86400),
                title: "Cello Practice",
                pieceName: "Elgar Cello Concerto - 1st Movement",
                duration: 4200,
                accuracyScore: 0.81,
                likes: 56,
                comments: 12
            )
        ]
        activities = mockActivities
    }

    func addActivity(_ activity: Activity) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            activities.insert(activity, at: 0)
        }
    }

    func saveRecordedActivity(
        title: String,
        pieceName: String,
        duration: TimeInterval,
        accuracyScore: Double
    ) {
        let newActivity = Activity(
            userName: "You",
            timestamp: Date(),
            title: title.isEmpty ? "Practice Session" : title,
            pieceName: pieceName.isEmpty ? "Untitled Piece" : pieceName,
            duration: duration,
            accuracyScore: accuracyScore / 100.0,
            likes: 0,
            comments: 0
        )
        addActivity(newActivity)
    }
}

// MARK: - Main Content View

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

// MARK: - Feed View

struct FeedView: View {
    @EnvironmentObject var activityViewModel: ActivityViewModel

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(activityViewModel.activities) { activity in
                        ActivityCardView(activity: activity)
                        Divider()
                            .padding(.horizontal)
                    }
                }
            }
            .background(Color(.systemBackground))
            .navigationTitle("Feed")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "bell")
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}

// MARK: - Activity Card View

struct ActivityCardView: View {
    let activity: Activity
    @State private var isLiked: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack(spacing: 12) {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 44, height: 44)
                    .foregroundColor(.gray.opacity(0.6))

                VStack(alignment: .leading, spacing: 2) {
                    Text(activity.userName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)

                    Text(activity.timeAgo)
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }

                Spacer()

                Button(action: {}) {
                    Image(systemName: "ellipsis")
                        .foregroundColor(.gray)
                }
            }

            // Body
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.primary)

                Text(activity.pieceName)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }

            // Waveform
            WaveformView(waveformData: activity.waveformData)
                .frame(height: 60)
                .padding(.vertical, 4)

            // Stats
            HStack(spacing: 0) {
                StatItemView(icon: "clock", label: "Time", value: activity.formattedDuration)
                Spacer()
                StatItemView(icon: "target", label: "Accuracy", value: activity.formattedAccuracy)
                Spacer()
            }
            .padding(.vertical, 8)

            // Footer
            HStack(spacing: 24) {
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        isLiked.toggle()
                    }
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .foregroundColor(isLiked ? .red : .gray)
                        Text("\(activity.likes + (isLiked ? 1 : 0))")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                }

                Button(action: {}) {
                    HStack(spacing: 6) {
                        Image(systemName: "bubble.right")
                            .foregroundColor(.gray)
                        Text("\(activity.comments)")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                }

                Spacer()

                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
    }
}

// MARK: - Stat Item View

struct StatItemView: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(.blue)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
                    .textCase(.uppercase)

                Text(value)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
            }
        }
    }
}

// MARK: - Waveform View

struct WaveformView: View {
    let waveformData: [Float]

    var body: some View {
        GeometryReader { geometry in
            HStack(alignment: .center, spacing: 2) {
                ForEach(0..<waveformData.count, id: \.self) { index in
                    Capsule()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [.orange, .orange.opacity(0.7)]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(
                            width: max((geometry.size.width - CGFloat(waveformData.count - 1) * 2) / CGFloat(waveformData.count), 3),
                            height: CGFloat(waveformData[index]) * geometry.size.height
                        )
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

// MARK: - Recorder View

struct RecorderView: View {
    @EnvironmentObject var activityViewModel: ActivityViewModel
    @Binding var selectedTab: Int

    @State private var isRecording: Bool = false
    @State private var showSummary: Bool = false
    @State private var elapsedTime: TimeInterval = 0
    @State private var timer: Timer?

    @State private var sessionTitle: String = ""
    @State private var pieceName: String = ""
    @State private var accuracyScore: Double = 75

    @State private var animatedWaveform: [Float] = Array(repeating: 0.3, count: 30)
    @State private var waveformTimer: Timer?

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(.systemBackground),
                        Color(.systemGray6)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                if showSummary {
                    summaryView
                        .transition(.asymmetric(
                            insertion: .move(edge: .trailing).combined(with: .opacity),
                            removal: .move(edge: .leading).combined(with: .opacity)
                        ))
                } else {
                    recordingView
                        .transition(.asymmetric(
                            insertion: .move(edge: .leading).combined(with: .opacity),
                            removal: .move(edge: .trailing).combined(with: .opacity)
                        ))
                }
            }
            .navigationTitle(showSummary ? "Save Session" : "Practice")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if showSummary {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Cancel") {
                            resetSession()
                        }
                        .foregroundColor(.red)
                    }
                }
            }
        }
    }

    // MARK: - Recording View

    private var recordingView: some View {
        VStack(spacing: 40) {
            Spacer()

            // Timer
            Text(formatTime(elapsedTime))
                .font(.system(size: 72, weight: .thin, design: .monospaced))
                .foregroundColor(.primary)
                .monospacedDigit()

            // Waveform
            HStack(alignment: .center, spacing: 3) {
                ForEach(0..<animatedWaveform.count, id: \.self) { index in
                    Capsule()
                        .fill(
                            isRecording ?
                            LinearGradient(
                                gradient: Gradient(colors: [.blue, .purple]),
                                startPoint: .bottom,
                                endPoint: .top
                            ) :
                            LinearGradient(
                                gradient: Gradient(colors: [.gray.opacity(0.3), .gray.opacity(0.5)]),
                                startPoint: .bottom,
                                endPoint: .top
                            )
                        )
                        .frame(width: 8, height: CGFloat(animatedWaveform[index]) * 100)
                        .animation(.easeInOut(duration: 0.15), value: animatedWaveform[index])
                }
            }
            .frame(height: 100)
            .padding(.horizontal)

            // Status
            HStack(spacing: 8) {
                if isRecording {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 12, height: 12)

                    Text("Recording")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.red)
                } else {
                    Text("Ready to Practice")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.gray)
                }
            }

            Spacer()

            // Control Button
            if isRecording {
                Button(action: stopRecording) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [.blue, .purple]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 80, height: 80)
                            .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5)

                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.white)
                            .frame(width: 28, height: 28)
                    }
                }
            } else {
                Button(action: startRecording) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [.blue, .purple]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 80, height: 80)
                            .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5)

                        Circle()
                            .fill(Color.white)
                            .frame(width: 28, height: 28)
                    }
                }
            }

            Spacer()
                .frame(height: 40)
        }
        .padding()
    }

    // MARK: - Summary View

    private var summaryView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Stats Card
                VStack(spacing: 16) {
                    VStack(spacing: 4) {
                        Text("Session Duration")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .textCase(.uppercase)

                        Text(formatTime(elapsedTime))
                            .font(.system(size: 48, weight: .bold, design: .monospaced))
                            .foregroundColor(.primary)
                    }

                    HStack(alignment: .center, spacing: 2) {
                        ForEach(0..<30, id: \.self) { _ in
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [.orange, .orange.opacity(0.7)]),
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(width: 6, height: CGFloat.random(in: 15...50))
                        }
                    }
                    .frame(height: 50)
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemBackground))
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
                )

                // Form
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Session Title")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.gray)

                        TextField("e.g., Morning Practice", text: $sessionTitle)
                            .font(.system(size: 17))
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.systemGray6))
                            )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Piece / Exercise")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.gray)

                        TextField("e.g., Bach Prelude in C", text: $pieceName)
                            .font(.system(size: 17))
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.systemGray6))
                            )
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Self-Rated Accuracy")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.gray)

                            Spacer()

                            Text("\(Int(accuracyScore))%")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(accuracyColor)
                        }

                        Slider(value: $accuracyScore, in: 0...100, step: 1)
                            .tint(.blue)

                        HStack {
                            Text("Needs Work")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)

                            Spacer()

                            Text("Nailed It!")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                }

                // Save Button
                Button(action: saveSession) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Save Activity")
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [.blue, .blue.opacity(0.8)]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(14)
                    .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .padding(.top, 8)
            }
            .padding()
        }
    }

    private var accuracyColor: Color {
        switch accuracyScore {
        case 0..<40: return .red
        case 40..<70: return .orange
        case 70..<90: return .blue
        default: return .green
        }
    }

    // MARK: - Helper Methods

    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    private func startRecording() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            isRecording = true
        }

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            elapsedTime += 1
        }

        waveformTimer = Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.15)) {
                animatedWaveform = (0..<30).map { _ in Float.random(in: 0.2...1.0) }
            }
        }
    }

    private func stopRecording() {
        isRecording = false
        timer?.invalidate()
        timer = nil
        waveformTimer?.invalidate()
        waveformTimer = nil

        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            showSummary = true
        }
    }

    private func saveSession() {
        activityViewModel.saveRecordedActivity(
            title: sessionTitle,
            pieceName: pieceName,
            duration: elapsedTime,
            accuracyScore: accuracyScore
        )

        resetSession()

        withAnimation {
            selectedTab = 0
        }
    }

    private func resetSession() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            showSummary = false
            isRecording = false
        }

        elapsedTime = 0
        sessionTitle = ""
        pieceName = ""
        accuracyScore = 75
        animatedWaveform = Array(repeating: 0.3, count: 30)

        timer?.invalidate()
        timer = nil
        waveformTimer?.invalidate()
        waveformTimer = nil
    }
}

// MARK: - Previews

#Preview("Feed") {
    ContentView()
        .environmentObject(ActivityViewModel())
}

#Preview("Recorder") {
    RecorderView(selectedTab: .constant(1))
        .environmentObject(ActivityViewModel())
}
