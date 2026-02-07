//
//  String+Validation.swift
//  ToDoList
//
//

import Foundation

extension String {
    /// Validate and clean todo title
    var validatedTodoTitle: ValidationResult<String> {
        return ValidationHelper.shared.validateTodoTitle(self)
    }

    /// Validate and clean user name
    var validatedUserName: ValidationResult<String> {
        return ValidationHelper.shared.validateUserName(self)
    }

    /// Validate email format
    var validatedEmail: ValidationResult<String> {
        return ValidationHelper.shared.validateEmail(self)
    }

    /// Validate password strength
    var validatedPassword: ValidationResult<String> {
        return ValidationHelper.shared.validatePassword(self)
    }

    /// Get sanitized version of string
    var sanitized: String {
        return ValidationHelper.shared.sanitizeTextInput(self)
    }
}
