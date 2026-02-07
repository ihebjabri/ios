//
//  UserError.swift
//  ToDoList
//
//  Error types for user authentication and account operations
//  Provides comprehensive error handling for Firebase Auth operations
//

import Foundation

/// Comprehensive error types for user authentication operations
enum UserError: LocalizedError, Equatable {
    // MARK: - Authentication Errors

    /// Invalid email format
    case invalidEmail

    /// Weak password
    case weakPassword

    /// Passwords don't match
    case passwordMismatch

    /// User not found
    case userNotFound

    /// Wrong password
    case wrongPassword

    /// Email already in use
    case emailAlreadyInUse

    /// Account disabled
    case accountDisabled

    /// Too many failed attempts
    case tooManyAttempts

    // MARK: - Registration Errors

    /// Invalid name format
    case invalidName

    /// Registration failed
    case registrationFailed(String)

    // MARK: - General Errors

    /// Network error
    case networkError

    /// Unknown error
    case unknown(String)

    // MARK: - LocalizedError Conformance

    var errorDescription: String? {
        switch self {
        case .invalidEmail:
            return String(localized: "user_error.invalid_email")
        case .weakPassword:
            return String(localized: "user_error.weak_password")
        case .passwordMismatch:
            return String(localized: "user_error.password_mismatch")
        case .userNotFound:
            return String(localized: "user_error.user_not_found")
        case .wrongPassword:
            return String(localized: "user_error.wrong_password")
        case .emailAlreadyInUse:
            return String(localized: "user_error.email_already_in_use")
        case .accountDisabled:
            return String(localized: "user_error.account_disabled")
        case .tooManyAttempts:
            return String(localized: "user_error.too_many_attempts")
        case .invalidName:
            return String(localized: "user_error.invalid_name")
        case let .registrationFailed(message):
            return String(localized: "user_error.registration_failed \(message)")
        case .networkError:
            return String(localized: "user_error.network")
        case let .unknown(message):
            return String(localized: "user_error.unknown \(message)")
        }
    }

    var failureReason: String? {
        switch self {
        case .weakPassword:
            return String(localized: "user_error.weak_password.reason")
        case .emailAlreadyInUse:
            return String(localized: "user_error.email_already_in_use.reason")
        case .networkError:
            return String(localized: "user_error.network.reason")
        default:
            return nil
        }
    }

    var recoverySuggestion: String? {
        switch self {
        case .invalidEmail:
            return String(localized: "user_error.invalid_email.recovery")
        case .weakPassword:
            return String(localized: "user_error.weak_password.recovery")
        case .passwordMismatch:
            return String(localized: "user_error.password_mismatch.recovery")
        case .userNotFound:
            return String(localized: "user_error.user_not_found.recovery")
        case .wrongPassword:
            return String(localized: "user_error.wrong_password.recovery")
        case .emailAlreadyInUse:
            return String(localized: "user_error.email_already_in_use.recovery")
        case .tooManyAttempts:
            return String(localized: "user_error.too_many_attempts.recovery")
        case .networkError:
            return String(localized: "user_error.network.recovery")
        default:
            return String(localized: "user_error.general.recovery")
        }
    }
}

// MARK: - Error Factory

extension UserError {
    /// Create error from Firebase Auth error
    /// - Parameter error: Firebase Auth error
    /// - Returns: Appropriate UserError
    static func from(authError error: Error) -> UserError {
        let errorCode = (error as NSError).code

        switch errorCode {
        case 17007: // Email already in use
            return .emailAlreadyInUse
        case 17008: // Invalid email
            return .invalidEmail
        case 17009: // Wrong password
            return .wrongPassword
        case 17011: // User not found
            return .userNotFound
        case 17026: // Weak password
            return .weakPassword
        case 17005: // Account disabled
            return .accountDisabled
        case 17010: // Too many requests
            return .tooManyAttempts
        case 17020: // Network error
            return .networkError
        default:
            return .unknown(error.localizedDescription)
        }
    }

    /// Validate user registration data
    /// - Parameters:
    ///   - name: User's name
    ///   - email: User's email
    ///   - password: User's password
    ///   - confirmPassword: Password confirmation
    /// - Throws: Validation error if data is invalid
    static func validateRegistrationData(
        name: String,
        email: String,
        password: String,
        confirmPassword: String
    ) throws {
        // Validate name
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw UserError.invalidName
        }

        // Validate email format
        let emailRegex = "^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES[c] %@", emailRegex)
        guard emailPredicate.evaluate(with: email) else {
            throw UserError.invalidEmail
        }

        // Validate password strength
        guard password.count >= 6 else {
            throw UserError.weakPassword
        }

        // Validate password match
        guard password == confirmPassword else {
            throw UserError.passwordMismatch
        }
    }

    /// Validate login data
    /// - Parameters:
    ///   - email: User's email
    ///   - password: User's password
    /// - Throws: Validation error if data is invalid
    static func validateLoginData(email: String, password: String) throws {
        // Validate email format
        let emailRegex = "^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES[c] %@", emailRegex)
        guard emailPredicate.evaluate(with: email) else {
            throw UserError.invalidEmail
        }

        // Validate password is not empty
        guard !password.isEmpty else {
            throw UserError.weakPassword
        }
    }
}
