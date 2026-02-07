//
//  AuthButtons.swift
//  ToDoList
//
//

import SwiftUI

// MARK: - Primary Action Button

/// Primary action button component for authentication views
/// Features gradient background, loading state, and customizable styling
struct AuthPrimaryButton: View {
    // MARK: - Properties

    /// Button title text
    let title: String

    /// SF Symbol name for the icon
    let iconName: String

    /// Background color for the gradient
    let backgroundColor: Color

    /// Whether the button is in loading state
    let isLoading: Bool

    /// Whether the button is disabled
    let isDisabled: Bool

    /// Action to perform when tapped
    let action: () -> Void

    /// Accessibility label for the button
    let accessibilityLabel: String?

    // MARK: - Initializer

    init(
        title: String,
        iconName: String,
        backgroundColor: Color,
        isLoading: Bool = false,
        isDisabled: Bool = false,
        accessibilityLabel: String? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.iconName = iconName
        self.backgroundColor = backgroundColor
        self.isLoading = isLoading
        self.isDisabled = isDisabled
        self.accessibilityLabel = accessibilityLabel
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppSpacing.sm) {
                Text(title)
                    .font(AppTheme.Typography.headline)
                    .fontWeight(.semibold)

                if !isLoading {
                    Image(systemName: iconName)
                        .font(AppTheme.Typography.title3)
                }
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        backgroundColor,
                        backgroundColor.opacity(0.8),
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(AppSpacing.cornerRadiusMedium)
            .shadow(color: backgroundColor.opacity(0.3), radius: 8, x: 0, y: 4)
        }
        .disabled(isDisabled || isLoading)
        .opacity(isDisabled ? 0.6 : 1.0)
        .scaleEffect(isDisabled ? 0.98 : 1.0)
        .animation(AppAnimation.springGentle, value: isDisabled)
        .padding(.horizontal, AppSpacing.xl)
        .accessibilityLabel(accessibilityLabel ?? title)
    }
}

// MARK: - Secondary Link Button

/// Secondary button component for navigation between authentication views
/// Features bordered styling and customizable colors
struct AuthSecondaryButton: View {
    // MARK: - Properties

    /// Message text displayed above the button
    let message: String

    /// Button text
    let buttonText: String

    /// Accent color for the button and border
    let accentColor: Color

    /// Action to perform when tapped
    let action: () -> Void

    /// Accessibility label for the button
    let accessibilityLabel: String?

    // MARK: - Initializer

    init(
        message: String,
        buttonText: String,
        accentColor: Color,
        accessibilityLabel: String? = nil,
        action: @escaping () -> Void
    ) {
        self.message = message
        self.buttonText = buttonText
        self.accentColor = accentColor
        self.accessibilityLabel = accessibilityLabel
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: AppSpacing.md) {
            Text(message)
                .font(AppTheme.Typography.subheadline)
                .foregroundColor(.secondary)

            Button(action: action) {
                Text(buttonText)
                    .font(AppTheme.Typography.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(accentColor)
                    .padding(.vertical, AppSpacing.md)
                    .padding(.horizontal, AppSpacing.xl)
                    .background(
                        RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall)
                            .stroke(accentColor.opacity(0.3), lineWidth: 1)
                            .background(
                                RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall)
                                    .fill(accentColor.opacity(0.05))
                            )
                    )
            }
            .accessibilityLabel(accessibilityLabel ?? buttonText)
        }
        .padding(.horizontal, AppSpacing.xl)
    }
}

// MARK: - Welcome Section

/// Welcome section component for authentication views
/// Displays welcome title and subtitle text
struct WelcomeSectionView: View {
    // MARK: - Properties

    /// Welcome title text
    let title: String

    /// Welcome subtitle text
    let subtitle: String

    // MARK: - Body

    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            Text(title)
                .font(AppTheme.Typography.title1)
                .fontWeight(.semibold)
                .foregroundColor(.primary)

            Text(subtitle)
                .font(AppTheme.Typography.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .padding(.horizontal, AppSpacing.xl)
    }
}

// MARK: - Previews

#Preview("Primary Button") {
    VStack(spacing: AppSpacing.lg) {
        AuthPrimaryButton(
            title: "Sign In",
            iconName: "arrow.right.circle.fill",
            backgroundColor: AppTheme.Colors.primary,
            isLoading: false,
            isDisabled: false
        ) {
            print("Sign In tapped")
        }

        AuthPrimaryButton(
            title: "Create Account",
            iconName: "person.badge.plus.fill",
            backgroundColor: AppTheme.Colors.success,
            isLoading: true,
            isDisabled: false
        ) {
            print("Register tapped")
        }
    }
    .padding()
}

#Preview("Secondary Button") {
    VStack(spacing: AppSpacing.lg) {
        AuthSecondaryButton(
            message: "Don't have an account?",
            buttonText: "Create Account",
            accentColor: AppTheme.Colors.primary
        ) {
            print("Create Account tapped")
        }

        AuthSecondaryButton(
            message: "Already have an account?",
            buttonText: "Sign In",
            accentColor: AppTheme.Colors.success
        ) {
            print("Sign In tapped")
        }
    }
    .padding()
}

#Preview("Welcome Section") {
    VStack(spacing: AppSpacing.lg) {
        WelcomeSectionView(
            title: "Welcome Back",
            subtitle: "Sign in to access your tasks"
        )

        WelcomeSectionView(
            title: "Join ToDoList",
            subtitle: "Create an account to get started"
        )
    }
    .padding()
}
