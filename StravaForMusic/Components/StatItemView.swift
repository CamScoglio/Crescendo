//
//  StatItemView.swift
//  StravaForMusic
//
//  Reusable stat display component for activity metrics
//

import SwiftUI

struct StatItemView: View {
    let icon: String
    let label: String
    let value: String
    var iconColor: Color = .blue

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(iconColor)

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

#Preview {
    HStack(spacing: 40) {
        StatItemView(icon: "clock", label: "Time", value: "45:00")
        StatItemView(icon: "target", label: "Accuracy", value: "92%")
    }
    .padding()
}
