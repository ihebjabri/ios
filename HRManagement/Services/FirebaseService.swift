//
//  FirebaseService.swift
//  ToDoList
//
//  Service layer for Firebase operations
//  Abstracts Firebase implementation details from ViewModels
//

import FirebaseAuth
import FirebaseFirestore
import Foundation

/// Service class for all Firebase operations
/// Provides a clean abstraction layer over Firebase SDK
/// Handles authentication state, Firestore operations, and error handling
@MainActor
final class FirebaseService: ObservableObject {
    // MARK: - Singleton

    /// Shared instance for app-wide access
    static let shared = FirebaseService()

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

    private func todosCollection(for userID: String) -> CollectionReference {
        usersCollection.document(userID).collection("todos")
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
    /// - Throws: ToDoError for Firestore failures
    private func createUserDocument(user: User) async throws {
        do {
            try usersCollection.document(user.id).setData(from: user)
        } catch {
            throw ToDoError.from(firebaseError: error)
        }
    }

    /// Load current user data from Firestore
    /// - Parameter uid: User ID
    private func loadCurrentUser(uid: String) async {
        do {
            let document = try await usersCollection.document(uid).getDocument()

            // Check if user document exists
            guard document.exists else {
                print("User document does not exist for UID: \(uid)")
                // Don't sign out immediately - user might exist in Auth but not Firestore
                // Instead, try to create the user document
                if let authUser = auth.currentUser {
                    let user = User(
                        id: authUser.uid,
                        name: authUser.displayName ?? "User",
                        email: authUser.email ?? ""
                    )
                    try await createUserDocument(user: user)
                    currentUser = user
                    print("Created missing user document for: \(authUser.email ?? "unknown")")
                }
                return
            }

            // Try to decode user data
            do {
                currentUser = try document.data(as: User.self)
                print("Successfully loaded user: \(currentUser?.email ?? "unknown")")
            } catch {
                print("Failed to decode user data: \(error.localizedDescription)")
                // Don't sign out for decode errors - might be temporary
            }
        } catch {
            print("Failed to load user document: \(error.localizedDescription)")
            // Don't sign out for network errors - might be temporary
        }
    }

    // MARK: - Todo CRUD Operations

    /// Fetch all todos for current user
    /// - Returns: Array of todos
    /// - Throws: ToDoError for fetch failures
    func fetchTodos() async throws -> [ToDo] {
        guard let userID = auth.currentUser?.uid else {
            throw ToDoError.authenticationRequired
        }

        do {
            let querySnapshot = try await todosCollection(for: userID)
                .order(by: "dueDate", descending: false)
                .getDocuments()

            return querySnapshot.documents.compactMap { document in
                try? document.data(as: ToDo.self)
            }
        } catch {
            throw ToDoError.from(firebaseError: error)
        }
    }

    /// Create new todo
    /// - Parameter todo: Todo to create
    /// - Throws: ToDoError for creation failures
    func createTodo(_ todo: ToDo) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw ToDoError.authenticationRequired
        }

        do {
            // Validate todo data
            try ToDoError.validateTodoData(title: todo.title, dueDate: todo.dueDate.dateValue())

            // Create todo document
            try await todosCollection(for: userID).document(todo.id).setData(from: todo)
        } catch {
            if error is ToDoError {
                throw error
            } else {
                throw ToDoError.from(firebaseError: error)
            }
        }
    }

    /// Update existing todo
    /// - Parameter todo: Todo to update
    /// - Throws: ToDoError for update failures
    func updateTodo(_ todo: ToDo) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw ToDoError.authenticationRequired
        }

        do {
            // Validate todo data
            try ToDoError.validateTodoData(title: todo.title, dueDate: todo.dueDate.dateValue())

            // Update todo document
            try await todosCollection(for: userID).document(todo.id).setData(from: todo, merge: true)
        } catch {
            if error is ToDoError {
                throw error
            } else {
                throw ToDoError.from(firebaseError: error)
            }
        }
    }

    /// Delete todo
    /// - Parameter todoID: ID of todo to delete
    /// - Throws: ToDoError for deletion failures
    func deleteTodo(todoID: String) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw ToDoError.authenticationRequired
        }

        do {
            try await todosCollection(for: userID).document(todoID).delete()
        } catch {
            throw ToDoError.from(firebaseError: error)
        }
    }

    /// Toggle todo completion status
    /// - Parameters:
    ///   - todoID: ID of todo to toggle
    ///   - isCompleted: New completion status
    /// - Throws: ToDoError for update failures
    func toggleTodoCompletion(todoID: String, isCompleted: Bool) async throws {
        guard let userID = auth.currentUser?.uid else {
            throw ToDoError.authenticationRequired
        }

        do {
            try await todosCollection(for: userID).document(todoID).updateData([
                "isCompleted": isCompleted,
            ])
        } catch {
            throw ToDoError.from(firebaseError: error)
        }
    }

    // MARK: - Real-time Listeners

    /// Set up real-time listener for todos
    /// - Parameter onUpdate: Callback for todo updates
    /// - Returns: Listener removal function
    func setupTodosListener(onUpdate: @escaping ([ToDo]) -> Void) -> (() -> Void)? {
        guard let userID = auth.currentUser?.uid else {
            return nil
        }
        let listener = todosCollection(for: userID)
            .order(by: "dueDate", descending: false)
            .addSnapshotListener(includeMetadataChanges: false) { querySnapshot, error in
                if let error = error {
                    print("Todos listener error: \(error.localizedDescription)")
                    return
                }

                let todos = querySnapshot?.documents.compactMap { document in
                    try? document.data(as: ToDo.self)
                } ?? []

                Task { @MainActor in
                    onUpdate(todos)
                }
            }

        return {
            listener.remove()
        }
    }
}

// MARK: - ToDo Extension for Firebase

extension ToDo {
    /// Initialize ToDo with user ID for Firebase
    /// - Parameters:
    ///   - title: Todo title
    ///   - dueDate: Due date
    ///   - userID: Owner user ID
    init(title: String, dueDate: Date, userID _: String) {
        self.init(title: title, dueDate: dueDate)
        // Note: In a real implementation, we'd add userID field to the model
        // For now, we'll handle this in the service layer
    }
}
