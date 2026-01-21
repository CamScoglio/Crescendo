//
//  FeedView.swift
//  StravaForMusic
//
//  The main activity feed showing practice sessions
//

import SwiftUI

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
            // Header: Avatar, Name, Time
            headerSection

            // Body: Title and Piece Name
            bodySection

            // Waveform Visualizer
            WaveformView(waveformData: activity.waveformData)
                .frame(height: 60)
                .padding(.vertical, 4)

            // Stats Grid
            statsSection

            // Footer: Like and Comment buttons
            footerSection
        }
        .padding()
        .background(Color(.systemBackground))
    }

    // MARK: - Header Section
    private var headerSection: some View {
        HStack(spacing: 12) {
            // Avatar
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

            // More options button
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

    // MARK: - Stats Section
    private var statsSection: some View {
        HStack(spacing: 0) {
            // Time stat
            StatItemView(
                icon: "clock",
                label: "Time",
                value: activity.formattedDuration
            )

            Spacer()

            // Accuracy stat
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
            // Like button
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

            // Comment button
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

            // Share button
            Button(action: {}) {
                Image(systemName: "square.and.arrow.up")
                    .foregroundColor(.gray)
            }
        }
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

#Preview {
    FeedView()
        .environmentObject(ActivityViewModel())
}
