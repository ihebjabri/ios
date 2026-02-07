//
//  Date+Validation.swift
//  ToDoList
//
//

import Foundation

extension Date {
    /// Validate as due date
    var validatedDueDate: ValidationResult<Date> {
        return ValidationHelper.shared.validateDueDate(self)
    }
}
