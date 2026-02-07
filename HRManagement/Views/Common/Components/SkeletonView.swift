//
//  SkeletonView.swift
//  ToDoList
//
//

import SwiftUI

/// Skeleton loading view that provides animated placeholders during data loading
struct SkeletonView: View {
    let height: CGFloat
    let width: CGFloat?
    let cornerRadius: CGFloat

    @State private var isAnimating = false

    init(height: CGFloat, width: CGFloat? = nil, cornerRadius: CGFloat = AppSpacing.sm) {
        self.height = height
        self.width = width
        self.cornerRadius = cornerRadius
    }

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(Color.gray.opacity(isAnimating ? 0.1 : 0.3))
            .frame(width: width, height: height)
            .onAppear {
                withAnimation(
                    Animation.easeInOut(duration: 1.0)
                        .repeatForever(autoreverses: true)
                ) {
                    isAnimating = true
                }
            }
    }
}

/// Todo item skeleton for list loading states
struct ToDoItemSkeleton: View {
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Checkbox skeleton
            SkeletonView(height: 20, width: 20, cornerRadius: 4)

            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                // Title skeleton
                SkeletonView(height: 16, width: 180)

                // Due date skeleton
                SkeletonView(height: 12, width: 120)
            }

            Spacer()
        }
        .padding(AppSpacing.listItemPadding)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(AppSpacing.md)
    }
}

/// Settings item skeleton for settings loading
struct SettingsItemSkeleton: View {
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Icon skeleton
            SkeletonView(height: 24, width: 24, cornerRadius: 4)

            // Text skeleton
            SkeletonView(height: 16, width: 140)

            Spacer()

            // Chevron skeleton
            SkeletonView(height: 12, width: 8, cornerRadius: 2)
        }
        .padding(AppSpacing.listItemPadding)
    }
}

/// User profile skeleton for settings header
struct UserProfileSkeleton: View {
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Profile image skeleton
            SkeletonView(height: 60, width: 60, cornerRadius: 30)

            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                // Name skeleton
                SkeletonView(height: 18, width: 120)

                // Email skeleton
                SkeletonView(height: 14, width: 160)
            }

            Spacer()
        }
        .padding(AppSpacing.listItemPadding)
    }
}

/// Calendar day skeleton for calendar loading
struct CalendarDaySkeleton: View {
    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            // Date skeleton
            SkeletonView(height: 14, width: 20)

            // Day skeleton
            SkeletonView(height: 12, width: 24)
        }
        .frame(width: 40, height: 60)
    }
}

/// Section header skeleton
struct SectionHeaderSkeleton: View {
    var body: some View {
        HStack {
            SkeletonView(height: 20, width: 100)
            Spacer()
            SkeletonView(height: 16, width: 60)
        }
        .padding(.horizontal, AppSpacing.md)
        .padding(.vertical, AppSpacing.sm)
    }
}

#Preview("Skeleton Components") {
    VStack(spacing: AppSpacing.lg) {
        Group {
            Text("Todo Item Skeleton")
                .font(.headline)
            ToDoItemSkeleton()

            Text("Settings Item Skeleton")
                .font(.headline)
            SettingsItemSkeleton()

            Text("User Profile Skeleton")
                .font(.headline)
            UserProfileSkeleton()

            Text("Calendar Day Skeleton")
                .font(.headline)
            CalendarDaySkeleton()
        }
    }
    .padding()
}
