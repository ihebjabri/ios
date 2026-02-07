//
//  AppSpacing.swift
//  ToDoList
//
//  Standardized spacing system for consistent layout and visual hierarchy
//  Based on 8pt grid system for optimal design consistency
//

import SwiftUI

/// Standardized spacing system providing consistent layout and visual hierarchy throughout the app
/// Uses an 8pt grid system for optimal design consistency and accessibility
enum AppSpacing {
    // MARK: - Core Spacing Values (8pt Grid System)

    /// Extra small spacing (2pt) - For tight elements and minimal separation
    static let xs: CGFloat = 2

    /// Small spacing (4pt) - For closely related elements
    static let sm: CGFloat = 4

    /// Medium spacing (8pt) - Default spacing, base grid unit
    static let md: CGFloat = 8

    /// Large spacing (12pt) - For section separation
    static let lg: CGFloat = 12

    /// Extra large spacing (16pt) - For major sections
    static let xl: CGFloat = 16

    /// Double extra large spacing (20pt) - Screen-level separation
    static let xxl: CGFloat = 20

    /// Triple extra large spacing (24pt) - Major layout sections
    static let xxxl: CGFloat = 24

    /// Massive spacing (32pt) - Maximum separation for distinct sections
    static let massive: CGFloat = 32

    // MARK: - Semantic Spacing

    /// Standard padding for internal card content
    static let cardPadding = EdgeInsets(top: lg, leading: xl, bottom: lg, trailing: xl)

    /// Screen edge margins for main content areas
    static let screenPadding = EdgeInsets(top: xxl, leading: xl, bottom: xxl, trailing: xl)

    /// Spacing between major sections
    static let sectionPadding: CGFloat = xxl

    /// Standard padding for list items and rows
    static let listItemPadding = EdgeInsets(top: md, leading: xl, bottom: md, trailing: xl)

    // MARK: - Corner Radius System

    /// Small corner radius for subtle rounding
    static let cornerRadiusSmall: CGFloat = 8

    /// Medium corner radius for standard elements
    static let cornerRadiusMedium: CGFloat = 12

    /// Large corner radius for prominent elements
    static let cornerRadiusLarge: CGFloat = 16

    /// Extra large corner radius for hero elements
    static let cornerRadiusExtraLarge: CGFloat = 20

    // MARK: - Shadow System

    /// Light shadow for subtle elevation
    static let shadowLight: Shadow = .init(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)

    /// Medium shadow for standard cards
    static let shadowMedium: Shadow = .init(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)

    /// Heavy shadow for prominent elements
    static let shadowHeavy: Shadow = .init(color: .black.opacity(0.15), radius: 8, x: 0, y: 4)

    /// Standard card shadow
    static let shadowCard: Shadow = .init(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
}

// MARK: - Shadow Helper

/// Shadow configuration for consistent elevation effects
struct Shadow {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}
