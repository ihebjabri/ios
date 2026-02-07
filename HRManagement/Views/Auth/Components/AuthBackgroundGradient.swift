//
//  AuthBackgroundGradient.swift
//  ToDoList
//
//

import SwiftUI

/// Background gradient component for authentication views
/// Provides consistent gradient styling with customizable colors that ignores top safe area
struct AuthBackgroundGradient: View {
    // MARK: - Properties

    /// Primary color for the gradient
    let primaryColor: Color

    // MARK: - Body

    var body: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                primaryColor.opacity(0.4),
                primaryColor.opacity(0.2),
                primaryColor.opacity(0.1),
                Color.clear,
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea(.all, edges: .top)
    }
}

// MARK: - Previews

#Preview("Login Background") {
    ZStack {
        AuthBackgroundGradient(primaryColor: AppTheme.Colors.primary)

        VStack(spacing: 20) {
            Text("Sign In")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Strong gradient from top to clear bottom")
                .font(.body)
                .foregroundColor(.secondary)

            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .frame(height: 60)
                .overlay(
                    Text("Login Form Field")
                        .foregroundColor(.primary)
                )
        }
        .padding()
    }
}

#Preview("Register Background") {
    ZStack {
        AuthBackgroundGradient(primaryColor: AppTheme.Colors.success)

        VStack(spacing: 20) {
            Text("Create Account")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Strong gradient from top to clear bottom")
                .font(.body)
                .foregroundColor(.secondary)

            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .frame(height: 60)
                .overlay(
                    Text("Register Form Field")
                        .foregroundColor(.primary)
                )
        }
        .padding()
    }
}
