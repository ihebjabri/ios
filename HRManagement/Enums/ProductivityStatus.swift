//
//  ProductivityStatus.swift
//  ToDoList
//
//

import SwiftUI

/// Overall productivity status assessment
enum ProductivityStatus: String, CaseIterable {
    case excellent = "Excellent"
    case good = "Good"
    case average = "Average"
    case needsImprovement = "Needs Improvement"

    /// Color associated with the productivity status
    var color: Color {
        switch self {
        case .excellent:
            return AppTheme.Colors.success
        case .good:
            return AppTheme.Colors.info
        case .average:
            return AppTheme.Colors.warning
        case .needsImprovement:
            return AppTheme.Colors.error
        }
    }

    /// Localized display text
    var localizedTitle: String {
        switch self {
        case .excellent:
            return String(localized: "productivity.excellent")
        case .good:
            return String(localized: "productivity.good")
        case .average:
            return String(localized: "productivity.average")
        case .needsImprovement:
            return String(localized: "productivity.needs_improvement")
        }
    }
}
