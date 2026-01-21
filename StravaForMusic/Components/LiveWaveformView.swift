//
//  LiveWaveformView.swift
//  StravaForMusic
//
//  Animated waveform visualization for recording mode
//

import SwiftUI

struct LiveWaveformView: View {
    let isActive: Bool
    @Binding var waveformData: [Float]

    private let barCount = 30
    private let barSpacing: CGFloat = 3
    private let barWidth: CGFloat = 8

    var body: some View {
        HStack(alignment: .center, spacing: barSpacing) {
            ForEach(0..<waveformData.count, id: \.self) { index in
                Capsule()
                    .fill(barGradient)
                    .frame(width: barWidth, height: barHeight(for: index))
                    .animation(.easeInOut(duration: 0.15), value: waveformData[index])
            }
        }
        .frame(height: 100)
    }

    private var barGradient: LinearGradient {
        if isActive {
            return LinearGradient(
                gradient: Gradient(colors: [.blue, .purple]),
                startPoint: .bottom,
                endPoint: .top
            )
        } else {
            return LinearGradient(
                gradient: Gradient(colors: [.gray.opacity(0.3), .gray.opacity(0.5)]),
                startPoint: .bottom,
                endPoint: .top
            )
        }
    }

    private func barHeight(for index: Int) -> CGFloat {
        CGFloat(waveformData[index]) * 100
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var waveform: [Float] = (0..<30).map { _ in Float.random(in: 0.2...1.0) }

        var body: some View {
            VStack(spacing: 40) {
                LiveWaveformView(isActive: true, waveformData: $waveform)
                LiveWaveformView(isActive: false, waveformData: $waveform)
            }
            .padding()
        }
    }

    return PreviewWrapper()
}
