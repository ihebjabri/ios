//
//  DateFormatterHelper.swift
//  ToDoList
//
//  Helper class for consistent date formatting throughout the app
//  Provides localized, reusable date formatters
//

import Foundation

/// Helper class providing consistent date formatting throughout the app
/// All formatters are properly configured for localization and user preferences
final class DateFormatterHelper {
    // MARK: - Singleton

    /// Shared instance for app-wide access
    static let shared = DateFormatterHelper()

    // MARK: - Formatters

    /// Short date format (e.g., "12/25/23", "25/12/23")
    lazy var shortDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        formatter.locale = Locale.current
        return formatter
    }()

    /// Medium date format (e.g., "Dec 25, 2023", "25 Dic 2023")
    lazy var mediumDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.locale = Locale.current
        return formatter
    }()

    /// Long date format (e.g., "December 25, 2023", "25 de diciembre de 2023")
    lazy var longDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        formatter.locale = Locale.current
        return formatter
    }()

    /// Short time format (e.g., "3:30 PM", "15:30")
    lazy var shortTime: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        formatter.locale = Locale.current
        return formatter
    }()

    /// Date and short time format (e.g., "12/25/23, 3:30 PM")
    lazy var dateAndTime: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        formatter.locale = Locale.current
        return formatter
    }()

    /// Relative date formatter (e.g., "Today", "Tomorrow", "Yesterday")
    lazy var relative: RelativeDateTimeFormatter = {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.dateTimeStyle = .named
        formatter.locale = Locale.current
        return formatter
    }()

    /// Due date formatter with smart relative formatting
    lazy var dueDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale.current
        return formatter
    }()

    /// Month and day only (e.g., "Dec 25", "25 Dic")
    lazy var monthDay: DateFormatter = {
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("MMM d")
        formatter.locale = Locale.current
        return formatter
    }()

    /// Weekday format (e.g., "Monday", "Lunes")
    lazy var weekday: DateFormatter = {
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("EEEE")
        formatter.locale = Locale.current
        return formatter
    }()

    /// Short weekday format (e.g., "Mon", "Lun")
    lazy var shortWeekday: DateFormatter = {
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("E")
        formatter.locale = Locale.current
        return formatter
    }()

    // MARK: - Initialization

    private init() {}

    // MARK: - Smart Formatting Methods

    /// Format due date with intelligent relative/absolute formatting
    /// - Parameter date: Date to format
    /// - Returns: Formatted string with appropriate detail level
    func formatDueDate(_ date: Date) -> String {
        let calendar = Calendar.current
        let now = Date()

        // Handle past dates (overdue)
        if date < now {
            if calendar.isDate(date, inSameDayAs: now) {
                return String(localized: "date.due_today")
            } else if calendar.isDateInYesterday(date) {
                return String(localized: "date.overdue_yesterday")
            } else {
                let daysDifference = calendar.dateComponents([.day], from: date, to: now).day ?? 0
                if daysDifference <= 7 {
                    return String(localized: "date.overdue_days \(daysDifference)")
                } else {
                    return String(localized: "date.overdue_date \(shortDate.string(from: date))")
                }
            }
        }

        // Handle future dates
        if calendar.isDate(date, inSameDayAs: now) {
            return String(localized: "date.today_at_time \(shortTime.string(from: date))")
        } else if calendar.isDateInTomorrow(date) {
            return String(localized: "date.tomorrow_at_time \(shortTime.string(from: date))")
        } else {
            let daysDifference = calendar.dateComponents([.day], from: now, to: date).day ?? 0
            if daysDifference <= 7 {
                return String(
                    localized: "date.weekday_at_time \(weekday.string(from: date)) \(shortTime.string(from: date))"
                )
            } else {
                return dateAndTime.string(from: date)
            }
        }
    }

    /// Format date for todo list display
    /// - Parameter date: Date to format
    /// - Returns: Compact formatted string suitable for list views
    func formatForList(_ date: Date) -> String {
        let calendar = Calendar.current
        let now = Date()

        if calendar.isDate(date, inSameDayAs: now) {
            return String(localized: "date.today")
        } else if calendar.isDateInTomorrow(date) {
            return String(localized: "date.tomorrow")
        } else if calendar.isDateInYesterday(date) {
            return String(localized: "date.yesterday")
        } else {
            let daysDifference = abs(calendar.dateComponents([.day], from: now, to: date).day ?? 0)
            if daysDifference <= 7 {
                return shortWeekday.string(from: date)
            } else {
                return monthDay.string(from: date)
            }
        }
    }

    /// Format relative time (e.g., "2 hours ago", "in 3 days")
    /// - Parameter date: Date to format
    /// - Returns: Relative time string
    func formatRelative(_ date: Date) -> String {
        return relative.localizedString(for: date, relativeTo: Date())
    }

    /// Format time remaining until due date
    /// - Parameter date: Due date
    /// - Returns: Time remaining string
    func formatTimeRemaining(until date: Date) -> String {
        let now = Date()
        let calendar = Calendar.current

        if date < now {
            // Overdue
            let components = calendar.dateComponents([.day, .hour, .minute], from: date, to: now)
            if let days = components.day, days > 0 {
                return String(localized: "date.overdue_by_days \(days)")
            } else if let hours = components.hour, hours > 0 {
                return String(localized: "date.overdue_by_hours \(hours)")
            } else {
                return String(localized: "date.overdue_now")
            }
        } else {
            // Future date
            let components = calendar.dateComponents([.day, .hour, .minute], from: now, to: date)
            if let days = components.day, days > 0 {
                return String(localized: "date.due_in_days \(days)")
            } else if let hours = components.hour, hours > 0 {
                return String(localized: "date.due_in_hours \(hours)")
            } else {
                return String(localized: "date.due_soon")
            }
        }
    }
}
