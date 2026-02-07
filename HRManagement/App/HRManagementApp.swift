//
//  HRManagementApp.swift
//  HRManagement
//
//  Main entry point for HR Management iOS application
//

import FirebaseCore
import FirebaseFirestore
import SwiftUI

@main
struct HRManagementApp: App {
    init() {
        FirebaseApp.configure()

        // Configure Firestore for better real-time performance
        let settings = FirestoreSettings()
        settings.cacheSettings = PersistentCacheSettings(sizeBytes: NSNumber(value: FirestoreCacheSizeUnlimited))
        Firestore.firestore().settings = settings
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
