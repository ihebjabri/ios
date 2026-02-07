//
//  HRFirebaseService.swift
//  HRManagement
//
//  Service layer for Firebase operations - HR Management
//  Abstracts Firebase implementation details from ViewModels
//

import FirebaseAuth
import FirebaseFirestore
import Foundation

/// Service class for all Firebase HR operations
/// Provides a clean abstraction layer over Firebase SDK
/// Handles authentication state, Firestore operations, and error handling
@MainActor
final class HRFirebaseService: ObservableObject {
    // MARK: - Singleton

    /// Shared instance for app-wide access
    static let shared = HRFirebaseService()

    // MARK: - Properties

    /// Firestore database reference
    private let db = Firestore.firestore()

    /// Firebase Auth reference
    private let auth = Auth.auth()

    /// Current authenticated user
    @Published var currentUser: User?

    /// Authentication state
    @Published var isAuthenticated = false

    // MARK: - Collections

    private var usersCollection: CollectionReference {
        db.collection("users")
    }

    private func employeesCollection(for userID: String) -> CollectionReference {
        usersCollection.document(userID).collection("employees")
    }

    // MARK: - Initialization

    private init() {
        setupAuthStateListener()
    }

    // MARK: - Authentication Methods

    /// Set up listener for authentication state changes
    private func setupAuthStateListener() {
        _ = auth.addStateDidChangeListener { [weak self] _, user in
            Task { @MainActor in
                self?.isAuthenticated = user != nil
                if let user = user {
                    await self?.loadCurrentUser(uid: user.uid)
                } else {
                    self?.currentUser = nil
                }
            }
        }
    }

    /// Sign in user with email and password
    /// - Parameters:
    ///   - email: User's email
    ///   - password: User's password
    /// - Throws: UserError for authentication failures
    func signIn(email: String, password: String) async throws {
        do {
            // Validate input
            try UserError.validateLoginData(email: email, password: password)

            // Attempt sign in
            let result = try await auth.signIn(withEmail: email, password: password)
            await loadCurrentUser(uid: result.user.uid)
        } catch {
            throw UserError.from(authError: error)
        }
    }

    /// Create new user account
    /// - Parameters:
    ///   - name: User's display name
    ///   - email: User's email
    ///   - password: User's password
    ///   - confirmPassword: Password confirmation
    /// - Throws: UserError for registration failures
    func createAccount(name: String, email: String, password: String, confirmPassword: String) async throws {
        do {
            // Validate input
            try UserError.validateRegistrationData(
                name: name,
                email: email,
                password: password,
                confirmPassword: confirmPassword
            )

            // Create account
            let result = try await auth.createUser(withEmail: email, password: password)

            // Create user document
            let user = User(id: result.user.uid, name: name, email: email)
            try await createUserDocument(user: user)

            await loadCurrentUser(uid: result.user.uid)
        } catch {
            if error is UserError {
                throw error
            } else {
                throw UserError.from(authError: error)
            }
        }
    }

    /// Sign out current user
    /// - Throws: UserError for sign out failures
    func signOut() throws {
        do {
            try auth.signOut()
            currentUser = nil
            isAuthenticated = false
        } catch {
            throw UserError.from(authError: error)
        }
    }

    // MARK: - User Document Methods

    /// Create user document in Firestore
    /// - Parameter user: User to create
    /// - Throws: UserError for Firestore failures
    private func createUserDocument(user: User) async throws {
        do {
            try usersCollection.document(user.id).setData(from: user)
        } catch {
            throw UserError.from(authError: error)
        }
    }

    /// Load current user data from Firestore
    /// - Parameter uid: User ID
    private func loadCurrentUser(uid: String) async {
        do {
            let document = try await usersCollection.document(uid).getDocument()

            guard document.exists else {
                if let authUser = auth.currentUser {
                    let user = User(
                        id: authUser.uid,
                        name: authUser.displayName ?? "User",
                        email: authUser.email ?? ""
                    )
                    try await createUserDocument(user: user)
                    currentUser = user
                }
                return
            }

            currentUser = try document.data(as: User.self)
        } catch {
            print("Failed to load user document: \(error.localizedDescription)")
        }
    }

    // MARK: - Employee CRUD Operations

    /// Fetch all employees for current user/organization
    /// - Returns: Array of employees
    /// - Throws: EmployeeError for fetch failures
    func fetchEmployees() async throws -> [Employee] {
        guard let userID = auth.currentUser?.uid else {
            throw EmployeeError.notFound
        }

        do {
            let querySnapshot = try await employeesCollection(for: userID)
                .order(by: "name", descending: false)
                .getDocuments()

            return querySnapshot.documents.compactMap { document in
                try? document.data(as: Employee.self)
            }
        } catch {
            throw EmployeeError.notFound
        }
    }

    /// Create new employee
    /// - Parameter employee: Employee to create
    /// - Throws: EmployeeError for creation failures
    func createEmployee(_ employee: Employee) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw EmployeeError.creationFailed
        }

        do {
            // Validate employee data
            try employee.validate()

            // Create employee document
            try await employeesCollection(for: userID).document(employee.id).setData(from: employee)
        } catch {
            if error is EmployeeError {
                throw error
            } else {
                throw EmployeeError.creationFailed
            }
        }
    }

    /// Update existing employee
    /// - Parameter employee: Employee to update
    /// - Throws: EmployeeError for update failures
    func updateEmployee(_ employee: Employee) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw EmployeeError.updateFailed
        }

        do {
            // Validate employee data
            try employee.validate()

            // Update employee document
            try await employeesCollection(for: userID).document(employee.id).setData(from: employee, merge: true)
        } catch {
            if error is EmployeeError {
                throw error
            } else {
                throw EmployeeError.updateFailed
            }
        }
    }

    /// Delete employee
    /// - Parameter employeeID: ID of employee to delete
    /// - Throws: EmployeeError for deletion failures
    func deleteEmployee(employeeID: String) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw EmployeeError.deletionFailed
        }

        do {
            try await employeesCollection(for: userID).document(employeeID).delete()
        } catch {
            throw EmployeeError.deletionFailed
        }
    }

    // MARK: - Real-time Listeners

    /// Set up real-time listener for employees
    /// - Parameter onUpdate: Callback for employee updates
    /// - Returns: Listener removal function
    func setupEmployeesListener(onUpdate: @escaping ([Employee]) -> Void) -> (() -> Void)? {
        guard let userID = auth.currentUser?.uid else {
            return nil
        }

        let listener = employeesCollection(for: userID)
            .order(by: "name", descending: false)
            .addSnapshotListener(includeMetadataChanges: false) { querySnapshot, error in
                if let error = error {
                    print("Employees listener error: \(error.localizedDescription)")
                    return
                }

                let employees = querySnapshot?.documents.compactMap { document in
                    try? document.data(as: Employee.self)
                } ?? []

                Task { @MainActor in
                    onUpdate(employees)
                }
            }

        return {
            listener.remove()
        }
    }

    // MARK: - Statistics & Analytics

    /// Get employee statistics
    /// - Returns: Dictionary with department counts and totals
    func getEmployeeStatistics() async throws -> [String: Int] {
        let employees = try await fetchEmployees()

        var stats: [String: Int] = [
            "total": employees.count
        ]

        // Count by department
        let departments = Dictionary(grouping: employees, by: { $0.department })
        for (dept, emps) in departments {
            stats[dept] = emps.count
        }

        return stats
    }
}
