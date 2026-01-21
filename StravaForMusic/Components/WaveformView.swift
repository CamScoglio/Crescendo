//
//  WaveformView.swift
//  StravaForMusic
//
//  Reusable waveform visualization component
//

import SwiftUI

struct WaveformView: View {
    let waveformData: [Float]
    var barColor: LinearGradient = LinearGradient(
        gradient: Gradient(colors: [.orange, .orange.opacity(0.7)]),
        startPoint: .top,
        endPoint: .bottom
    )
    var barSpacing: CGFloat = 2

    var body: some View {
        GeometryReader { geometry in
            HStack(alignment: .center, spacing: barSpacing) {
                ForEach(0..<waveformData.count, id: \.self) { index in
                    Capsule()
                        .fill(barColor)
                        .frame(
                            width: barWidth(for: geometry.size.width),
                            height: barHeight(for: index, in: geometry.size.height)
                        )
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private func barWidth(for totalWidth: CGFloat) -> CGFloat {
        let totalSpacing = CGFloat(waveformData.count - 1) * barSpacing
        let availableWidth = totalWidth - totalSpacing
        return max(availableWidth / CGFloat(waveformData.count), 3)
    }

    private func barHeight(for index: Int, in totalHeight: CGFloat) -> CGFloat {
        CGFloat(waveformData[index]) * totalHeight
    }
}

#Preview {
    WaveformView(waveformData: (0..<40).map { _ in Float.random(in: 0.2...1.0) })
        .frame(height: 60)
        .padding()
}
