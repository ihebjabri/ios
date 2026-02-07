//
//  Date+Formatting.swift
//  ToDoList
//
//

import Foundation

extension Date {
    /// Check if date is overdue
    var isOverdue: Bool {
        return self < Date()
    }

    /// Check if date is due today
    var isDueToday: Bool {
        return Calendar.current.isDate(self, inSameDayAs: Date())
    }

    /// Check if date is due tomorrow
    var isDueTomorrow: Bool {
        return Calendar.current.isDateInTomorrow(self)
    }

    /// Get formatted due date string
    var formattedDueDate: String {
        return DateFormatterHelper.shared.formatDueDate(self)
    }

    /// Get formatted list display string
    var formattedForList: String {
        return DateFormatterHelper.shared.formatForList(self)
    }

    /// Get relative time string
    var relativeTime: String {
        return DateFormatterHelper.shared.formatRelative(self)
    }
}
