//
//  ActivityCardView.swift
//  StravaForMusic
//
//  Card component displaying a single activity in the feed
//

import SwiftUI

struct ActivityCardView: View {
    let activity: Activity
    @State private var isLiked: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            headerSection
            bodySection
            waveformSection
            statsSection
            footerSection
        }
        .padding()
        .background(Color(.systemBackground))
    }

    // MARK: - Header Section

    private var headerSection: some View {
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
    }

    // MARK: - Body Section

    private var bodySection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(activity.title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.primary)

            Text(activity.pieceName)
                .font(.system(size: 14))
                .foregroundColor(.gray)
        }
    }

    // MARK: - Waveform Section

    private var waveformSection: some View {
        WaveformView(waveformData: activity.waveformData)
            .frame(height: 60)
            .padding(.vertical, 4)
    }

    // MARK: - Stats Section

    private var statsSection: some View {
        HStack(spacing: 0) {
            StatItemView(
                icon: "clock",
                label: "Time",
                value: activity.formattedDuration
            )

            Spacer()

            StatItemView(
                icon: "target",
                label: "Accuracy",
                value: activity.formattedAccuracy
            )

            Spacer()
        }
        .padding(.vertical, 8)
    }

    // MARK: - Footer Section

    private var footerSection: some View {
        HStack(spacing: 24) {
            likeButton
            commentButton
            Spacer()
            shareButton
        }
    }

    private var likeButton: some View {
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
    }

    private var commentButton: some View {
        Button(action: {}) {
            HStack(spacing: 6) {
                Image(systemName: "bubble.right")
                    .foregroundColor(.gray)
                Text("\(activity.comments)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
        }
    }

    private var shareButton: some View {
        Button(action: {}) {
            Image(systemName: "square.and.arrow.up")
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    ActivityCardView(activity: Activity(
        userName: "Sarah Chen",
        timestamp: Date().addingTimeInterval(-3600),
        title: "Morning Violin Practice",
        pieceName: "Bach Partita No. 2 in D minor",
        duration: 2700,
        accuracyScore: 0.92,
        likes: 24,
        comments: 5
    ))
}
