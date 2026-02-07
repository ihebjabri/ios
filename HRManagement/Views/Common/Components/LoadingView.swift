//
//  LoadingView.swift
//  ToDoList
//
//

import SwiftUI

/// Modern loading overlay component with smooth animations and consistent design
/// Provides visual feedback during async operations with customizable messaging
struct LoadingView: View {
    // MARK: - Properties

    /// Whether the loading view should be presented
    let isPresented: Bool

    /// Optional message to display below the loading indicator
    let message: String?

    // MARK: - State

    /// Rotation angle for custom loading animation
    @State private var rotationAngle: Double = 0

    /// Scale animation for the container
    @State private var scale: CGFloat = 0.8

    /// Opacity animation for smooth appearance
    @State private var opacity: Double = 0

    // MARK: - Body

    var body: some View {
        if isPresented {
            ZStack {
                // Modern backdrop with blur effect
                Color.black
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        // Prevent interaction with background
                    }

                // Main loading container
                VStack(spacing: AppSpacing.lg) {
                    // Custom loading indicator
                    ZStack {
                        // Outer ring
                        Circle()
                            .stroke(AppTheme.Colors.primary.opacity(0.2), lineWidth: 3)
                            .frame(width: 50, height: 50)

                        // Spinning progress ring
                        Circle()
                            .trim(from: 0, to: 0.75)
                            .stroke(
                                LinearGradient(
                                    colors: [
                                        AppTheme.Colors.primary,
                                        AppTheme.Colors.primary.opacity(0.6),
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                ),
                                style: StrokeStyle(lineWidth: 3, lineCap: .round)
                            )
                            .frame(width: 50, height: 50)
                            .rotationEffect(.degrees(rotationAngle))
                            .animation(
                                Animation.linear(duration: 1.0).repeatForever(autoreverses: false),
                                value: rotationAngle
                            )
                    }

                    // Loading message
                    if let message = message {
                        Text(message)
                            .font(AppTheme.Typography.body)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                    }
                }
                .padding(AppSpacing.xl)
                .background(
                    RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge)
                        .fill(.ultraThinMaterial)
                        .shadow(
                            color: AppTheme.Colors.primary.opacity(0.1),
                            radius: 20,
                            x: 0,
                            y: 10
                        )
                )
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    withAnimation(AppAnimation.springBouncy) {
                        scale = 1.0
                        opacity = 1.0
                    }

                    withAnimation(.linear(duration: 1.0).repeatForever(autoreverses: false)) {
                        rotationAngle = 360
                    }
                }
                .onDisappear {
                    withAnimation(AppAnimation.springGentle) {
                        scale = 0.8
                        opacity = 0
                    }
                }
                .accessibilityElement(children: .combine)
                .accessibilityLabel(String(localized: "accessibility.loading.view"))
                .accessibilityValue(message ?? "")
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .transition(.asymmetric(
                insertion: .opacity.combined(with: .scale(scale: 0.8)),
                removal: .opacity.combined(with: .scale(scale: 0.8))
            ))
        }
    }
}

// MARK: - Previews

#Preview("Authentication Loading") {
    ZStack {
        Color.blue.opacity(0.1)
            .ignoresSafeArea()

        VStack {
            Text("Sign In Form")
                .font(AppTheme.Typography.title1)
                .padding()

            Text("Email and password fields would be here")
                .foregroundColor(.secondary)
        }

        LoadingView(
            isPresented: true,
            message: "Signing you in..."
        )
    }
}

#Preview("Success Loading") {
    ZStack {
        Color.green.opacity(0.1)
            .ignoresSafeArea()

        LoadingView(
            isPresented: true,
            message: "Creating your account"
        )
    }
}

#Preview("Simple Loading") {
    ZStack {
        LinearGradient(
            colors: [.purple.opacity(0.1), .blue.opacity(0.1)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()

        LoadingView(
            isPresented: true,
            message: nil
        )
    }
}

#Preview("Not Loading") {
    ZStack {
        Color.gray.opacity(0.1)
            .ignoresSafeArea()

        Text("Normal app content")
            .font(AppTheme.Typography.title2)

        LoadingView(
            isPresented: false,
            message: "This won't show"
        )
    }
}
