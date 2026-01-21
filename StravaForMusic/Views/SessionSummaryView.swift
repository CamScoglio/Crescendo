//
//  SessionSummaryView.swift
//  StravaForMusic
//
//  Post-recording summary form for saving practice sessions
//

import SwiftUI

struct SessionSummaryView: View {
    let elapsedTime: TimeInterval
    @Binding var sessionTitle: String
    @Binding var pieceName: String
    @Binding var accuracyScore: Double
    let onSave: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                sessionStatsCard
                formFields
                saveButton
            }
            .padding()
        }
    }

    // MARK: - Session Stats Card

    private var sessionStatsCard: some View {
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

            // Mini waveform preview
            WaveformView(
                waveformData: Activity.generateRandomWaveform(count: 30)
            )
            .frame(height: 50)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
        )
    }

    // MARK: - Form Fields

    private var formFields: some View {
        VStack(spacing: 20) {
            titleField
            pieceField
            accuracySlider
        }
    }

    private var titleField: some View {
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
    }

    private var pieceField: some View {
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
    }

    private var accuracySlider: some View {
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

    private var accuracyColor: Color {
        switch accuracyScore {
        case 0..<40: return .red
        case 40..<70: return .orange
        case 70..<90: return .blue
        default: return .green
        }
    }

    // MARK: - Save Button

    private var saveButton: some View {
        Button(action: onSave) {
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

    // MARK: - Helpers

    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

#Preview {
    SessionSummaryView(
        elapsedTime: 2700,
        sessionTitle: .constant(""),
        pieceName: .constant(""),
        accuracyScore: .constant(75),
        onSave: {}
    )
}
