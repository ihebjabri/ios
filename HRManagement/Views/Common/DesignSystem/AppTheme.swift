//
//  AppTheme.swift
//  ToDoList
//
//  Comprehensive design system for typography, colors, and component styles
//  Ensures consistent visual identity throughout the application
//

import SwiftUI

/// Comprehensive theme system providing consistent typography, colors, and visual styling
/// Follows iOS Human Interface Guidelines for optimal user experience
enum AppTheme {
    // MARK: - Typography System

    /// Typography hierarchy following iOS guidelines with semantic naming
    enum Typography {
        /// Display text (32pt, bold) - Hero sections and major headlines
        static let display: Font = .system(size: 32, weight: .bold, design: .default)

        /// Title 1 (28pt, bold) - Main page titles
        static let title1: Font = .system(size: 28, weight: .bold, design: .default)

        /// Title 2 (22pt, bold) - Section titles
        static let title2: Font = .system(size: 22, weight: .bold, design: .default)

        /// Title 3 (20pt, semibold) - Subsection headers
        static let title3: Font = .system(size: 20, weight: .semibold, design: .default)

        /// Headline (17pt, semibold) - Important content emphasis
        static let headline: Font = .system(size: 17, weight: .semibold, design: .default)

        /// Body (17pt, regular) - Main content text
        static let body: Font = .system(size: 17, weight: .regular, design: .default)

        /// Body emphasized (17pt, medium) - Emphasized body text
        static let bodyEmphasized: Font = .system(size: 17, weight: .medium, design: .default)

        /// Callout (16pt, regular) - Secondary content
        static let callout: Font = .system(size: 16, weight: .regular, design: .default)

        /// Subheadline (15pt, regular) - Supporting text
        static let subheadline: Font = .system(size: 15, weight: .regular, design: .default)

        /// Footnote (13pt, regular) - Fine print and metadata
        static let footnote: Font = .system(size: 13, weight: .regular, design: .default)

        /// Caption 1 (12pt, regular) - Image captions and labels
        static let caption1: Font = .system(size: 12, weight: .regular, design: .default)

        /// Caption 2 (11pt, regular) - Small captions and annotations
        static let caption2: Font = .system(size: 11, weight: .regular, design: .default)
    }

    // MARK: - Color System

    /// Comprehensive color system with semantic naming and dynamic color support
    enum Colors {
        // MARK: Primary Colors

        /// Primary accent color - Main brand color
        static let primary: Color = .blue

        /// Primary text color - Main content text
        static let primaryText: Color = .init(.label)

        /// Secondary text color - Supporting text and metadata
        static let secondaryText: Color = .init(.secondaryLabel)

        /// Tertiary text color - Placeholder and disabled text
        static let tertiaryText: Color = .init(.tertiaryLabel)

        // MARK: Background Hierarchy

        /// Primary background - Main content areas
        static let backgroundPrimary: Color = .init(.systemBackground)

        /// Secondary background - Grouped content and cards
        static let backgroundSecondary: Color = .init(.secondarySystemBackground)

        /// Tertiary background - Subtle contrasts and overlays
        static let backgroundTertiary: Color = .init(.tertiarySystemBackground)

        /// Grouped background - List and grouped views
        static let backgroundGrouped: Color = .init(.systemGroupedBackground)

        /// Card background - Card components and elevated content
        static let cardBackground: Color = .init(.secondarySystemGroupedBackground)

        // MARK: Semantic Colors

        /// Success color for positive actions and states
        static let success: Color = .green

        /// Warning color for cautionary states
        static let warning: Color = .orange

        /// Error color for destructive actions and error states
        static let error: Color = .red

        /// Info color for informational content
        static let info: Color = .blue

        /// Favorite color for favorited items
        static let favorite: Color = .red

        // MARK: ToDo-Specific Colors

        /// Overdue tasks - High priority attention
        static let todoOverdue: Color = .red

        /// Due today - Immediate attention
        static let todoDueToday: Color = .orange

        /// Due soon - Near-term attention
        static let todoDueSoon: Color = primary

        /// Completed tasks - Success state
        static let todoCompleted: Color = success

        /// Default task state
        static let todoDefault: Color = .init(.label)

        // MARK: Priority Colors

        /// High priority tasks
        static let priorityHigh: Color = .red

        /// Medium priority tasks
        static let priorityMedium: Color = .orange

        /// Low priority tasks
        static let priorityLow: Color = .blue

        // MARK: Utility Colors

        /// Generate random color for variety
        static var random: Color {
            let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .pink, .indigo]
            return colors.randomElement() ?? .blue
        }

        /// Separator lines and borders
        static let separator: Color = .init(.separator)

        /// Link color for interactive text
        static let link: Color = .init(.systemBlue)
    }

    // MARK: - Component Styles

    /// Pre-configured button styles
    enum ButtonStyles {
        /// Primary action button style
        static let primary = PrimaryButtonStyle()

        /// Secondary action button style
        static let secondary = SecondaryButtonStyle()

        /// Destructive action button style
        static let destructive = DestructiveButtonStyle()
    }
}
