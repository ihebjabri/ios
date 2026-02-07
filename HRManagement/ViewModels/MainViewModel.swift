//
//  MainViewModel.swift
//  ToDoList
//
//

import FirebaseAuth
import Foundation

class MainViewModel: ObservableObject {
    @Published var currentUserId: String?
    @Published var isCheckingAuth: Bool = true
    private var hanlder: AuthStateDidChangeListenerHandle?

    init() {
        // Check current auth state immediately
        if let currentUser = Auth.auth().currentUser {
            currentUserId = currentUser.uid
        }

        // Set up listener for auth state changes
        hanlder = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.currentUserId = user?.uid
                self?.isCheckingAuth = false
            }
        }

        // Complete initial auth check after a brief moment to handle edge cases
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if self.isCheckingAuth {
                self.isCheckingAuth = false
            }
        }
    }

    var isLoggedIn: Bool {
        return Auth.auth().currentUser != nil
    }
}
