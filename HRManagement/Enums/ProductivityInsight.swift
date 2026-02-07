//
//  ProductivityInsight.swift
//  ToDoList
//
//

import Foundation

/// Specific productivity insights and recommendations
enum ProductivityInsight {
    case excellentProgress
    case lowCompletion
    case hasOverdue(count: Int)
    case todayFocus(count: Int)
    case highWorkload
    case allCaughtUp

    /// Localized insight message
    var message: String {
        switch self {
        case .excellentProgress:
            return String(localized: "insight.excellent_progress")
        case .lowCompletion:
            return String(localized: "insight.low_completion")
        case let .hasOverdue(count):
            return String(localized: "insight.has_overdue \(count)")
        case let .todayFocus(count):
            return String(localized: "insight.today_focus \(count)")
        case .highWorkload:
            return String(localized: "insight.high_workload")
        case .allCaughtUp:
            return String(localized: "insight.all_caught_up")
        }
    }

    /// Icon for the insight
    var icon: String {
        switch self {
        case .excellentProgress:
            return "checkmark.circle.fill"
        case .lowCompletion:
            return "info.circle"
        case .hasOverdue:
            return "exclamationmark.triangle.fill"
        case .todayFocus:
            return "clock.fill"
        case .highWorkload:
            return "list.bullet"
        case .allCaughtUp:
            return "party.popper.fill"
        }
    }
}
