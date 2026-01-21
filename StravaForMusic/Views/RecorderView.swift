//
//  RecorderView.swift
//  StravaForMusic
//
//  Recording view for practice sessions with live visualizer
//

import SwiftUI

struct RecorderView: View {
    @EnvironmentObject var activityViewModel: ActivityViewModel
    @Binding var selectedTab: Int

    // Recording state
    @State private var isRecording: Bool = false
    @State private var showSummary: Bool = false
    @State private var elapsedTime: TimeInterval = 0
    @State private var timer: Timer?

    // Summary state
    @State private var sessionTitle: String = ""
    @State private var pieceName: String = ""
    @State private var accuracyScore: Double = 75

    // Animated waveform
    @State private var animatedWaveform: [Float] = Array(repeating: 0.3, count: 30)
    @State private var waveformTimer: Timer?

    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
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

            // Timer display
            timerDisplay

            // Live waveform visualizer
            liveWaveformView

            // Recording status
            recordingStatusView

            Spacer()

            // Control buttons
            controlButtons

            Spacer()
                .frame(height: 40)
        }
        .padding()
    }

    private var timerDisplay: some View {
        Text(formatTime(elapsedTime))
            .font(.system(size: 72, weight: .thin, design: .monospaced))
            .foregroundColor(.primary)
            .monospacedDigit()
    }

    private var liveWaveformView: some View {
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
    }

    private var recordingStatusView: some View {
        HStack(spacing: 8) {
            if isRecording {
                Circle()
                    .fill(Color.red)
                    .frame(width: 12, height: 12)
                    .overlay(
                        Circle()
                            .fill(Color.red.opacity(0.5))
                            .frame(width: 20, height: 20)
                            .scaleEffect(isRecording ? 1.5 : 1.0)
                            .opacity(isRecording ? 0 : 1)
                            .animation(.easeInOut(duration: 1).repeatForever(autoreverses: false), value: isRecording)
                    )

                Text("Recording")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.red)
            } else {
                Text("Ready to Practice")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.gray)
            }
        }
    }

    private var controlButtons: some View {
        HStack(spacing: 60) {
            if isRecording {
                // Stop button (when recording)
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
                .scaleEffect(isRecording ? 1.0 : 0.9)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isRecording)
            } else {
                // Start button (when idle)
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
        }
    }

    // MARK: - Summary View

    private var summaryView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Session stats card
                sessionStatsCard

                // Form fields
                formFields

                // Save button
                saveButton
            }
            .padding()
        }
    }

    private var sessionStatsCard: some View {
        VStack(spacing: 16) {
            // Time recorded
            VStack(spacing: 4) {
                Text("Session Duration")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .textCase(.uppercase)

                Text(formatTime(elapsedTime))
                    .font(.system(size: 48, weight: .bold, design: .monospaced))
                    .foregroundColor(.primary)
            }

            // Mini waveform preview
            HStack(alignment: .center, spacing: 2) {
                ForEach(0..<30, id: \.self) { index in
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
    }

    private var formFields: some View {
        VStack(spacing: 20) {
            // Title field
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

            // Piece name field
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

            // Accuracy slider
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
    }

    private var accuracyColor: Color {
        switch accuracyScore {
        case 0..<40: return .red
        case 40..<70: return .orange
        case 70..<90: return .blue
        default: return .green
        }
    }

    private var saveButton: some View {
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

        // Start elapsed time timer
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            elapsedTime += 1
        }

        // Start waveform animation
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

        // Show summary view
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            showSummary = true
        }
    }

    private func saveSession() {
        // Save to view model
        activityViewModel.saveRecordedActivity(
            title: sessionTitle,
            pieceName: pieceName,
            duration: elapsedTime,
            accuracyScore: accuracyScore
        )

        // Reset and navigate to feed
        resetSession()

        // Switch to feed tab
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

#Preview {
    RecorderView(selectedTab: .constant(1))
        .environmentObject(ActivityViewModel())
}
