//
//  ValidationResult.swift
//  ToDoList
//
//

import Foundation

/// Generic validation result type
enum ValidationResult<T> {
    case success(T)
    case failure(String)

    /// Get the value if successful, nil otherwise
    var value: T? {
        switch self {
        case let .success(value):
            return value
        case .failure:
            return nil
        }
    }

    /// Get the error message if failed, nil otherwise
    var errorMessage: String? {
        switch self {
        case .success:
            return nil
        case let .failure(message):
            return message
        }
    }

    /// Check if validation was successful
    var isValid: Bool {
        switch self {
        case .success:
            return true
        case .failure:
            return false
        }
    }
}
