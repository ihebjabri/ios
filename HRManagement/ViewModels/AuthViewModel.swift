//
//  AuthViewModel.swift
//  ToDoList
//
//

import Foundation

/// ViewModel responsible for user authentication operations
/// Handles login, registration, and user session management using FirebaseService
@MainActor
class AuthViewModel: ObservableObject {
    // MARK: - Published Properties

    /// User's display name for registration
    @Published var name = ""

    /// User's email address for authentication
    @Published var email = ""

    /// User's password for authentication
    @Published var password = ""

    /// Loading state indicator for UI feedback
    @Published var isLoading: Bool = false

    /// Error message to display to user
    @Published var errorMessage: String?

    /// Controls the visibility of error alerts
    @Published var showAlert: Bool = false

    // MARK: - Private Properties

    /// Firebase service instance
    private let firebaseService = FirebaseService.shared

    // MARK: - Initialization

    /// Initializes the ViewModel with FirebaseService
    init() {}

    // MARK: - Authentication Methods

    /// Authenticates user with email and password
    /// - Parameter completion: Callback with success/failure result
    func login(completion: @escaping (Bool) -> Void) {
        isLoading = true
        errorMessage = nil

        Task {
            do {
                try await firebaseService.signIn(email: email, password: password)
                isLoading = false
                completion(true)
            } catch let error as UserError {
                errorMessage = error.localizedDescription
                isLoading = false
                showAlert = true
                completion(false)
            } catch {
                errorMessage = String(localized: "login.error.invalidCredentials")
                isLoading = false
                showAlert = true
                completion(false)
            }
        }
    }

    /// Registers a new user with email, password, and display name
    /// - Parameter completion: Callback with success/failure result
    func register(completion: @escaping (Bool) -> Void) {
        isLoading = true
        errorMessage = nil

        Task {
            do {
                try await firebaseService.createAccount(
                    name: name,
                    email: email,
                    password: password,
                    confirmPassword: password // Since UI doesn't have confirm password field
                )
                isLoading = false
                completion(true)
            } catch let error as UserError {
                errorMessage = error.localizedDescription
                isLoading = false
                showAlert = true
                completion(false)
            } catch {
                errorMessage = String(
                    format: String(localized: "register.error.cannotCreate"),
                    error.localizedDescription
                )
                isLoading = false
                showAlert = true
                completion(false)
            }
        }
    }

    // MARK: - Additional Methods

    /// Sign out current user
    /// - Parameter completion: Callback with success/failure result
    func signOut(completion: @escaping (Bool) -> Void) {
        do {
            try firebaseService.signOut()
            completion(true)
        } catch {
            errorMessage = error.localizedDescription
            showAlert = true
            completion(false)
        }
    }

    /// Reset form fields
    func resetForm() {
        name = ""
        email = ""
        password = ""
        errorMessage = nil
        showAlert = false
    }
}
