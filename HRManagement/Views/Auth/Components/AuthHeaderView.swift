//
//  AuthHeaderView.swift
//  ToDoList
//
//

import SwiftUI

/// Reusable header component for authentication views
/// Displays app icon, title, and subtitle with customizable branding
struct AuthHeaderView: View {
    // MARK: - Properties

    /// SF Symbol name for the icon
    let iconName: String

    /// Color for the icon and title
    let iconColor: Color

    /// Main title text
    let title: String

    /// Subtitle text
    let subtitle: String

    /// Color for the title text
    let titleColor: Color

    // MARK: - Body

    var body: some View {
        VStack(spacing: AppSpacing.xl) {
            // App Icon/Logo Area
            VStack(spacing: AppSpacing.lg) {
                // App Icon
                ZStack {
                    Circle()
                        .fill(iconColor)
                        .frame(width: 80, height: 80)
                        .shadow(color: iconColor.opacity(0.3), radius: 10, x: 0, y: 5)

                    Image(systemName: iconName)
                        .font(.system(size: 40, weight: .medium))
                        .foregroundColor(.white)
                }
                .scaleEffect(1.0)
                .animation(AppAnimation.springGentle, value: true)

                // App Title Section
                VStack(spacing: AppSpacing.sm) {
                    Text(title)
                        .font(AppTheme.Typography.display)
                        .fontWeight(.bold)
                        .foregroundColor(titleColor)
                        .accessibilityAddTraits(.isHeader)

                    Text(subtitle)
                        .font(AppTheme.Typography.title1)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
            }
        }
        .padding(.top, AppSpacing.xxxl)
        .padding(.horizontal, AppSpacing.xl)
    }
}

#Preview {
    VStack(spacing: AppSpacing.massive) {
        AuthHeaderView(
            iconName: "checkmark.circle.fill",
            iconColor: AppTheme.Colors.primary,
            title: "Sign In",
            subtitle: "Welcome back to ToDoList",
            titleColor: AppTheme.Colors.primary
        )

        AuthHeaderView(
            iconName: "person.badge.plus.fill",
            iconColor: AppTheme.Colors.success,
            title: "Create Account",
            subtitle: "Join ToDoList today",
            titleColor: AppTheme.Colors.success
        )
    }
}
