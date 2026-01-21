//
//  RecordButton.swift
//  StravaForMusic
//
//  Circular record/stop button for recording sessions
//

import SwiftUI

struct RecordButton: View {
    let isRecording: Bool
    let action: () -> Void

    private let buttonSize: CGFloat = 80
    private let innerSize: CGFloat = 28

    var body: some View {
        Button(action: action) {
            ZStack {
                // Outer circle with gradient
                Circle()
                    .fill(buttonGradient)
                    .frame(width: buttonSize, height: buttonSize)
                    .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5)

                // Inner shape - circle when idle, square when recording
                if isRecording {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.white)
                        .frame(width: innerSize, height: innerSize)
                } else {
                    Circle()
                        .fill(Color.white)
                        .frame(width: innerSize, height: innerSize)
                }
            }
        }
        .scaleEffect(isRecording ? 1.0 : 0.95)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isRecording)
    }

    private var buttonGradient: LinearGradient {
        LinearGradient(
            gradient: Gradient(colors: [.blue, .purple]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

#Preview {
    VStack(spacing: 40) {
        RecordButton(isRecording: false, action: {})
        RecordButton(isRecording: true, action: {})
    }
}
