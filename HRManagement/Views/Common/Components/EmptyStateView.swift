//
//  EmptyStateView.swift
//  ToDoList
//
//

import SwiftUI

/// Modern empty state component with engaging visuals and clear call-to-action
/// Displays when there are no items to show, encouraging user engagement
struct EmptyStateView: View {
    // MARK: - Properties

    /// SF Symbol name for the icon
    let iconName: String

    /// Main title text
    let title: String

    /// Subtitle/description text
    let subtitle: String

    /// Optional action button configuration
    let actionButton: ActionButtonConfig?

    /// Color scheme for the empty state
    let colorScheme: ColorScheme

    // MARK: - State

    /// Animation state for the icon
    @State private var iconScale: CGFloat = 0.8
    @State private var iconOpacity: Double = 0.6

    // MARK: - Types

    /// Configuration for the action button
    struct ActionButtonConfig {
        let title: String
        let iconName: String
        let action: () -> Void
    }

    /// Available color schemes for the empty state
    enum ColorScheme {
        case primary
        case secondary
        case success
        case info

        var primaryColor: Color {
            switch self {
            case .primary:
                return AppTheme.Colors.primary
            case .secondary:
                return .gray
            case .success:
                return AppTheme.Colors.success
            case .info:
                return .blue
            }
        }

        var backgroundColor: Color {
            primaryColor.opacity(0.05)
        }
    }

    // MARK: - Initializers

    /// Initialize with all parameters
    init(
        iconName: String,
        title: String,
        subtitle: String,
        actionButton: ActionButtonConfig? = nil,
        colorScheme: ColorScheme = .primary
    ) {
        self.iconName = iconName
        self.title = title
        self.subtitle = subtitle
        self.actionButton = actionButton
        self.colorScheme = colorScheme
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: AppSpacing.xl) {
            // Icon with animated background
            ZStack {
                Circle()
                    .fill(colorScheme.backgroundColor)
                    .frame(width: 120, height: 120)
                    .overlay(
                        Circle()
                            .stroke(colorScheme.primaryColor.opacity(0.2), lineWidth: 2)
                    )

                Image(systemName: iconName)
                    .font(.system(size: 40))
                    .foregroundColor(colorScheme.primaryColor)
                    .scaleEffect(iconScale)
                    .opacity(iconOpacity)
            }

            // Text Content
            VStack(spacing: AppSpacing.md) {
                Text(title)
                    .font(AppTheme.Typography.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)

                Text(subtitle)
                    .font(AppTheme.Typography.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
            }
            .padding(.horizontal, AppSpacing.lg)

            // Optional Action Button
            if let buttonConfig = actionButton {
                Button(action: buttonConfig.action) {
                    HStack(spacing: AppSpacing.sm) {
                        Image(systemName: buttonConfig.iconName)
                            .font(AppTheme.Typography.headline)

                        Text(buttonConfig.title)
                            .font(AppTheme.Typography.headline)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, AppSpacing.xl)
                    .padding(.vertical, AppSpacing.md)
                    .background(
                        Capsule()
                            .fill(colorScheme.primaryColor)
                            .shadow(
                                color: colorScheme.primaryColor.opacity(0.3),
                                radius: 8,
                                x: 0,
                                y: 4
                            )
                    )
                }
                .buttonStyle(PlainButtonStyle())
                .scaleEffect(1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: iconScale)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(AppSpacing.xl)
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.1)) {
                iconScale = 1.0
                iconOpacity = 1.0
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title). \(subtitle)")
        .accessibilityHint(actionButton != nil ? "Double tap \(actionButton!.title)" : String())
    }
}

// MARK: - Convenience Initializers

extension EmptyStateView {
    /// Create empty state for to-do list
    static func todoList(onAddTask: @escaping () -> Void) -> EmptyStateView {
        EmptyStateView(
            iconName: "checklist",
            title: String(localized: "toDos.empty.title"),
            subtitle: String(localized: "toDos.empty.subtitle"),
            actionButton: ActionButtonConfig(
                title: String(localized: "toDos.empty.button"),
                iconName: "plus.circle.fill",
                action: onAddTask
            ),
            colorScheme: .primary
        )
    }

    /// Create empty state for search results
    static func searchResults() -> EmptyStateView {
        EmptyStateView(
            iconName: "magnifyingglass",
            title: String(localized: "search.empty.title"),
            subtitle: String(localized: "search.empty.subtitle"),
            colorScheme: .secondary
        )
    }

    /// Create empty state for calendar
    static func calendar() -> EmptyStateView {
        EmptyStateView(
            iconName: "calendar",
            title: String(localized: "calendar.empty.title"),
            subtitle: String(localized: "calendar.empty.subtitle"),
            colorScheme: .info
        )
    }
}

#Preview("To-Do List Empty") {
    EmptyStateView.todoList {
        print("Add task tapped")
    }
}

#Preview("Search Empty") {
    EmptyStateView.searchResults()
}

#Preview("Calendar Empty") {
    EmptyStateView.calendar()
}

#Preview("Custom Empty State") {
    EmptyStateView(
        iconName: "star.fill",
        title: "No Favorites Yet",
        subtitle: "Mark your most important tasks as favorites to see them here",
        actionButton: EmptyStateView.ActionButtonConfig(
            title: "Browse Tasks",
            iconName: "list.bullet",
            action: { print("Browse tapped") }
        ),
        colorScheme: .success
    )
}
