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
                    notificationButton
                }
            }
        }
    }

    private var notificationButton: some View {
        Button(action: {}) {
            Image(systemName: "bell")
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    FeedView()
        .environmentObject(ActivityViewModel())
}
