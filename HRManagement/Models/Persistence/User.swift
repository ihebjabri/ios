//
//  User.swift
//  ToDoList
//
//  User profile model for Firebase persistence
//  Represents authenticated user data including profile information and timestamps
//

import FirebaseFirestore
import Foundation

/// User profile model for Firebase Firestore persistence
/// Represents an authenticated user with profile information and account metadata
/// Conforms to Codable for Firebase serialization and Identifiable for SwiftUI integration
struct User: Identifiable, Codable {
    // MARK: - Properties

    /// Unique identifier matching Firebase Auth user ID
    /// Used to link user document with authentication and todo ownership
    var id: String

    /// User's display name for personalization
    /// Should be validated to ensure appropriate content and length
    var name: String

    /// User's email address from authentication
    /// Used for account identification and contact purposes
    var email: String

    /// Firebase timestamp indicating when the user account was created
    /// Used for account analytics and audit trail
    var createdAt: Timestamp

    /// Firebase timestamp indicating when the user profile was last updated
    /// Automatically updated when profile information changes
    var updatedAt: Timestamp

    // MARK: - Initialization

    /// Initialize a new user profile with the specified information
    /// - Parameters:
    ///   - id: Firebase Auth user ID
    ///   - name: User's display name
    ///   - email: User's email address
    ///   - createdAt: Account creation timestamp (defaults to current time)
    ///   - updatedAt: Last update timestamp (defaults to current time)
    init(id: String, name: String, email: String, createdAt: Timestamp? = nil, updatedAt: Timestamp? = nil) {
        self.id = id
        self.name = name
        self.email = email
        self.createdAt = createdAt ?? Timestamp(date: Date())
        self.updatedAt = updatedAt ?? Timestamp(date: Date())
    }
}

// MARK: - Profile Management

extension User {
    /// Update the user's profile information
    /// - Parameters:
    ///   - name: New display name
    ///   - email: New email address (if changed)
    /// - Returns: Updated user instance with current timestamp
    /// - Note: This creates a new instance; update Firebase document separately
    func updatedProfile(name: String? = nil, email: String? = nil) -> User {
        return User(
            id: id,
            name: name ?? self.name,
            email: email ?? self.email,
            createdAt: createdAt,
            updatedAt: Timestamp(date: Date())
        )
    }

    /// Get the user's initials for avatar display
    /// - Returns: First letters of name components (max 2 characters)
    var initials: String {
        let nameComponents = name.split(separator: " ")
        let initials = nameComponents.prefix(2).compactMap { $0.first }.map { String($0) }
        return initials.joined().uppercased()
    }

    /// Get a formatted display name with proper capitalization
    /// - Returns: Properly formatted name for UI display
    var formattedName: String {
        return name.capitalized
    }

    /// Check if the user profile was recently created (within last 24 hours)
    /// - Returns: True if created within the last day
    var isNewUser: Bool {
        let dayAgo = Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date()
        return createdAt.dateValue() > dayAgo
    }
}

// MARK: - Validation

extension User {
    /// Validate user profile data before creation or update
    /// - Throws: UserError if validation fails
    /// - Note: Use this method before saving to Firebase to ensure data integrity
    func validate() throws {
        // Validate name
        let nameValidation = ValidationHelper.shared.validateUserName(name)
        guard nameValidation.isValid else {
            throw UserError.invalidName
        }

        // Validate email
        let emailValidation = ValidationHelper.shared.validateEmail(email)
        guard emailValidation.isValid else {
            throw UserError.invalidEmail
        }
    }
}
