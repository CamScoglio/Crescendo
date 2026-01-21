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
    @State private var isRecording = false
    @State private var showSummary = false
    @State private var elapsedTime: TimeInterval = 0
    @State private var timer: Timer?

    // Summary form state
    @State private var sessionTitle = ""
    @State private var pieceName = ""
    @State private var accuracyScore: Double = 75

    // Animated waveform
    @State private var animatedWaveform: [Float] = Array(repeating: 0.3, count: 30)
    @State private var waveformTimer: Timer?

    var body: some View {
        NavigationView {
            ZStack {
                backgroundGradient

                if showSummary {
                    SessionSummaryView(
                        elapsedTime: elapsedTime,
                        sessionTitle: $sessionTitle,
                        pieceName: $pieceName,
                        accuracyScore: $accuracyScore,
                        onSave: saveSession
                    )
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))
                } else {
                    recordingContent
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

    // MARK: - Background

    private var backgroundGradient: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(.systemBackground),
                Color(.systemGray6)
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }

    // MARK: - Recording Content

    private var recordingContent: some View {
        VStack(spacing: 40) {
            Spacer()
            timerDisplay
            liveWaveform
            recordingStatus
            Spacer()
            RecordButton(isRecording: isRecording) {
                isRecording ? stopRecording() : startRecording()
            }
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

    private var liveWaveform: some View {
        LiveWaveformView(isActive: isRecording, waveformData: $animatedWaveform)
            .padding(.horizontal)
    }

    private var recordingStatus: some View {
        HStack(spacing: 8) {
            if isRecording {
                RecordingIndicator()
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

    // MARK: - Recording Controls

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
        invalidateTimers()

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

        invalidateTimers()
    }

    private func invalidateTimers() {
        timer?.invalidate()
        timer = nil
        waveformTimer?.invalidate()
        waveformTimer = nil
    }

    // MARK: - Helpers

    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - Recording Indicator

struct RecordingIndicator: View {
    @State private var isAnimating = false

    var body: some View {
        Circle()
            .fill(Color.red)
            .frame(width: 12, height: 12)
            .overlay(
                Circle()
                    .stroke(Color.red.opacity(0.5), lineWidth: 2)
                    .scaleEffect(isAnimating ? 2.0 : 1.0)
                    .opacity(isAnimating ? 0 : 1)
            )
            .onAppear {
                withAnimation(.easeOut(duration: 1.0).repeatForever(autoreverses: false)) {
                    isAnimating = true
                }
            }
    }
}

#Preview {
    RecorderView(selectedTab: .constant(1))
        .environmentObject(ActivityViewModel())
}
