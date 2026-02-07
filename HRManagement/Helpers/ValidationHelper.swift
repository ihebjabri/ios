//
//  ValidationHelper.swift
//  ToDoList
//
//  Helper class for input validation and data sanitization
//  Provides comprehensive validation utilities for user inputs
//

import Foundation

/// Helper class providing comprehensive validation utilities
/// Handles input sanitization, format validation, and data consistency checks
final class ValidationHelper {
    // MARK: - Singleton

    /// Shared instance for app-wide access
    static let shared = ValidationHelper()

    // MARK: - Initialization

    private init() {}

    // MARK: - Text Validation

    /// Validate todo title
    /// - Parameter title: Title to validate
    /// - Returns: Validation result with cleaned title or error
    func validateTodoTitle(_ title: String) -> ValidationResult<String> {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        // Check if empty
        guard !trimmedTitle.isEmpty else {
            return .failure(
                String(localized: "validation.title.empty")
            )
        }

        // Check minimum length
        guard trimmedTitle.count >= 2 else {
            return .failure(
                String(localized: "validation.title.too_short")
            )
        }

        // Check maximum length
        guard trimmedTitle.count <= 100 else {
            return .failure(
                String(localized: "validation.title.too_long")
            )
        }

        // Check for invalid characters (basic check)
        let allowedCharacterSet = CharacterSet.alphanumerics
            .union(.whitespaces)
            .union(.punctuationCharacters)
            .union(.symbols)

        guard trimmedTitle.unicodeScalars.allSatisfy({ allowedCharacterSet.contains($0) }) else {
            return .failure(
                String(localized: "validation.title.invalid_characters")
            )
        }

        return .success(trimmedTitle)
    }

    /// Validate user name
    /// - Parameter name: Name to validate
    /// - Returns: Validation result with cleaned name or error
    func validateUserName(_ name: String) -> ValidationResult<String> {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)

        // Check if empty
        guard !trimmedName.isEmpty else {
            return .failure(
                String(localized: "validation.name.empty")
            )
        }

        // Check minimum length
        guard trimmedName.count >= 2 else {
            return .failure(
                String(localized: "validation.name.too_short")
            )
        }

        // Check maximum length
        guard trimmedName.count <= 50 else {
            return .failure(
                String(localized: "validation.name.too_long")
            )
        }

        // Check for valid name characters (letters, spaces, hyphens, apostrophes)
        let nameCharacterSet = CharacterSet.letters
            .union(.whitespaces)
            .union(CharacterSet(charactersIn: "-'"))

        guard trimmedName.unicodeScalars.allSatisfy({ nameCharacterSet.contains($0) }) else {
            return .failure(
                String(localized: "validation.name.invalid_characters")
            )
        }

        return .success(trimmedName)
    }

    /// Validate email address
    /// - Parameter email: Email to validate
    /// - Returns: Validation result with cleaned email or error
    func validateEmail(_ email: String) -> ValidationResult<String> {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // Check if empty
        guard !trimmedEmail.isEmpty else {
            return .failure(
                String(localized: "validation.email.empty")
            )
        }

        // Check email format using regex
        let emailRegex = "^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES[c] %@", emailRegex)

        guard emailPredicate.evaluate(with: trimmedEmail) else {
            return .failure(
                String(localized: "validation.email.invalid_format")
            )
        }

        // Check maximum length
        guard trimmedEmail.count <= 254 else {
            return .failure(
                String(localized: "validation.email.too_long")
            )
        }

        return .success(trimmedEmail)
    }

    /// Validate password
    /// - Parameter password: Password to validate
    /// - Returns: Validation result with error if invalid
    func validatePassword(_ password: String) -> ValidationResult<String> {
        // Check if empty
        guard !password.isEmpty else {
            return .failure(
                String(localized: "validation.password.empty")
            )
        }

        // Check minimum length
        guard password.count >= 6 else {
            return .failure(
                String(localized: "validation.password.too_short")
            )
        }

        // Check maximum length
        guard password.count <= 128 else {
            return .failure(
                String(localized: "validation.password.too_long")
            )
        }

        // Check for at least one letter and one number (optional strong validation)
        let hasLetter = password.range(of: ".*[a-zA-Z]+.*", options: .regularExpression) != nil
        let hasNumber = password.range(of: ".*[0-9]+.*", options: .regularExpression) != nil

        if !hasLetter || !hasNumber {
            return .failure(
                String(localized: "validation.password.weak")
            )
        }

        return .success(password)
    }

    /// Validate password confirmation
    /// - Parameters:
    ///   - password: Original password
    ///   - confirmPassword: Password confirmation
    /// - Returns: Validation result
    func validatePasswordConfirmation(password: String, confirmPassword: String) -> ValidationResult<String> {
        guard password == confirmPassword else {
            return .failure(
                String(localized: "validation.password.mismatch")
            )
        }

        return .success(confirmPassword)
    }

    // MARK: - Date Validation

    /// Validate due date
    /// - Parameter date: Date to validate
    /// - Returns: Validation result
    func validateDueDate(_ date: Date) -> ValidationResult<Date> {
        let calendar = Calendar.current

        // Check if date is too far in the past (more than 1 year)
        let oneYearAgo = calendar.date(byAdding: .year, value: -1, to: Date()) ?? Date()
        guard date > oneYearAgo else {
            return .failure(
                String(localized: "validation.date.too_old")
            )
        }

        // Check if date is too far in the future (more than 10 years)
        let tenYearsFromNow = calendar.date(byAdding: .year, value: 10, to: Date()) ?? Date()
        guard date < tenYearsFromNow else {
            return .failure(
                String(localized: "validation.date.too_future")
            )
        }

        return .success(date)
    }

    // MARK: - Sanitization Methods

    /// Sanitize text input by removing potentially harmful content
    /// - Parameter text: Text to sanitize
    /// - Returns: Sanitized text
    func sanitizeTextInput(_ text: String) -> String {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)

        // Remove potential script tags and other HTML
        let htmlFreeText = trimmed.replacingOccurrences(
            of: "<[^>]+>",
            with: "",
            options: .regularExpression,
            range: nil
        )

        // Normalize whitespace
        let normalizedText = htmlFreeText.replacingOccurrences(
            of: "\\s+",
            with: " ",
            options: .regularExpression,
            range: nil
        )

        return normalizedText
    }

    /// Clean and normalize user input
    /// - Parameter input: Input to clean
    /// - Returns: Cleaned input
    func cleanUserInput(_ input: String) -> String {
        return sanitizeTextInput(input)
    }
}
