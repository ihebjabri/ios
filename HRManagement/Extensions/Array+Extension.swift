//
//  Array+Extension.swift
//  ToDoList
//
//

import Foundation
import SwiftUI

extension Array where Element == ToDo {
    /// Automatically categorize todos into sections based on due dates and completion status
    /// - Returns: Array of organized todo sections ready for display
    func organizedIntoSections() -> [ToDoSection] {
        let now = Date()
        let calendar = Calendar.current

        var sections: [ToDoSection] = []

        // Completed todos section
        let completedTodos = filter { $0.isCompleted }
        if !completedTodos.isEmpty {
            sections.append(ToDoSection(
                title: String(localized: "todo.section.completed"),
                todos: completedTodos.sorted { $0.createdAt.dateValue() > $1.createdAt.dateValue() },
                subtitle: completedTasksSubtitle(count: completedTodos.count),
                headerColor: .completed
            ))
        }

        // Active todos (not completed)
        let activeTodos = filter { !$0.isCompleted }

        // Overdue todos
        let overdueTodos = activeTodos.filter { $0.dueDate.dateValue() < now }
        if !overdueTodos.isEmpty {
            sections.append(ToDoSection(
                title: String(localized: "todo.section.overdue"),
                todos: overdueTodos.sorted { $0.dueDate.dateValue() < $1.dueDate.dateValue() },
                subtitle: overdueTasksSubtitle(count: overdueTodos.count),
                headerColor: .overdue
            ))
        }

        // Due today
        let todayTodos = activeTodos.filter { calendar.isDate($0.dueDate.dateValue(), inSameDayAs: now) }
        if !todayTodos.isEmpty {
            sections.append(ToDoSection(
                title: String(localized: "todo.section.today"),
                todos: todayTodos.sorted { $0.dueDate.dateValue() < $1.dueDate.dateValue() },
                subtitle: dueTodaySubtitle(count: todayTodos.count),
                headerColor: .dueToday
            ))
        }

        // Upcoming todos (future dates)
        let upcomingTodos = activeTodos.filter {
            let dueDate = $0.dueDate.dateValue()
            return dueDate > now && !calendar.isDate(dueDate, inSameDayAs: now)
        }
        if !upcomingTodos.isEmpty {
            sections.append(ToDoSection(
                title: String(localized: "todo.section.upcoming"),
                todos: upcomingTodos.sorted { $0.dueDate.dateValue() < $1.dueDate.dateValue() },
                subtitle: upcomingTasksSubtitle(count: upcomingTodos.count),
                headerColor: .upcoming
            ))
        }

        return sections
    }

    // MARK: - Private Helper Methods

    private func completedTasksSubtitle(count: Int) -> String {
        return String(localized: "todo.section.completed.subtitle \(count)")
    }

    private func overdueTasksSubtitle(count: Int) -> String {
        return String(localized: "todo.section.overdue.subtitle \(count)")
    }

    private func dueTodaySubtitle(count: Int) -> String {
        return String(localized: "todo.section.today.subtitle \(count)")
    }

    private func upcomingTasksSubtitle(count: Int) -> String {
        return String(localized: "todo.section.upcoming.subtitle \(count)")
    }
}
