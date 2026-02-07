//
//  View+Theme.swift
//  ToDoList
//
//

import SwiftUI

extension View {
    /// Apply theme typography
    func themeTypography(_ typography: Font) -> some View {
        font(typography)
    }

    /// Apply todo color based on due date
    func todoColor(dueDate: Date?, isCompleted: Bool = false) -> some View {
        let color = todoColor(for: dueDate, isCompleted: isCompleted)
        return foregroundColor(color)
    }

    /// Get todo color based on due date and completion status
    private func todoColor(for dueDate: Date?, isCompleted: Bool) -> Color {
        if isCompleted {
            return AppTheme.Colors.todoCompleted
        }

        guard let dueDate = dueDate else {
            return AppTheme.Colors.todoDefault
        }

        let calendar = Calendar.current
        let now = Date()

        if dueDate < now {
            return AppTheme.Colors.todoOverdue
        } else if calendar.isDateInToday(dueDate) {
            return AppTheme.Colors.todoDueToday
        } else if let daysDifference = calendar.dateComponents([.day], from: now, to: dueDate).day,
                  daysDifference <= 3
        {
            return AppTheme.Colors.todoDueSoon
        } else {
            return AppTheme.Colors.todoDefault
        }
    }

    /// Apply priority color
    func priorityColor(_ priority: TaskPriority) -> some View {
        let color = priorityColor(for: priority)
        return foregroundColor(color)
    }

    /// Get priority color
    private func priorityColor(for priority: TaskPriority) -> Color {
        switch priority {
        case .high:
            return AppTheme.Colors.priorityHigh
        case .medium:
            return AppTheme.Colors.priorityMedium
        case .low:
            return AppTheme.Colors.priorityLow
        }
    }
}
