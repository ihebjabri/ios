//
//  SettingsViewModel.swift
//  ToDoList
//
//

import FirebaseAuth
import FirebaseFirestore
import Foundation

/// ViewModel managing user settings and account operations
/// Handles user profile data, logout functionality, and settings-related state
class SettingsViewModel: ObservableObject {
    // MARK: - Published Properties

    /// Current user profile data
    @Published var user: User?

    /// Loading state indicator for UI feedback
    @Published var isLoading: Bool = false

    /// Error message to display to user
    @Published var errorMessage: String?

    /// Controls the visibility of error alerts
    @Published var showAlert: Bool = false

    // MARK: - Private Properties

    /// Firestore database instance
    private var db: Firestore!

    /// Current authenticated user ID
    private var userId: String?

    // MARK: - Initialization

    /// Initializes the ViewModel with Firestore database and current user
    init() {
        db = Firestore.firestore()
        userId = Auth.auth().currentUser?.uid
    }

    // MARK: - User Management

    /// Fetches current user profile data from Firestore
    /// - Parameter completion: Callback with success/failure result
    func getUser(completion: @escaping (Bool) -> Void) {
        isLoading = true

        guard let userId = userId else {
            isLoading = false
            completion(false)
            return
        }

        db.collection("users").document(userId).getDocument { [weak self] snapshot, error in
            if let error = error {
                self?.errorMessage = String(
                    format: String(localized: "settings.getUser.failed"),
                    error.localizedDescription
                )
                self?.isLoading = false
                completion(false)
                return
            }

            guard let data = snapshot?.data() else {
                self?.isLoading = false
                completion(false)
                return
            }

            DispatchQueue.main.async {
                self?.user = User(
                    id: data["id"] as? String ?? "no-id",
                    name: data["name"] as? String ?? "no-name",
                    email: data["email"] as? String ?? "no-email",
                    createdAt: data["createdAt"] as? Timestamp ?? Timestamp(date: Date()),
                    updatedAt: data["updatedAt"] as? Timestamp ?? Timestamp(date: Date())
                )
                // Ensure minimum loading time for skeleton visibility
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    self?.isLoading = false
                    completion(true)
                }
            }
        }
    }

    /// Signs out the current user and clears cached data
    /// - Parameter completion: Callback with success/failure result
    func logOut(completion: @escaping (Bool) -> Void) {
        isLoading = true

        do {
            try Auth.auth().signOut()
            isLoading = false
            completion(true)
            return
        } catch {
            errorMessage = String(
                format: String(localized: "settings.account.logOut.failed"),
                error.localizedDescription
            )
            isLoading = false
            completion(false)
            return
        }
    }
}
