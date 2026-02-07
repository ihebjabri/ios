//
//  SettingsView.swift
//  ToDoList
//
//

import Firebase
import SwiftUI

struct SettingsView: View {
    @StateObject var viewModel: SettingsViewModel = .init()
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            List {
                // User Profile Section - Show skeleton only for user profile
                Section {
                    if viewModel.isLoading {
                        UserProfileSkeleton()
                    } else if let user = viewModel.user {
                        // Profile info (tappable to account settings)
                        NavigationLink(destination: AccountSettingView(viewModel: viewModel)) {
                            UserProfileView(user: user)
                        }
                    }
                }

                // Appearance Section - Always visible, no loading needed
                Section(String(localized: "settings.appearance.section.title")) {
                    NavigationLink(destination: AppearanceSettingsView()) {
                        Label(String(localized: "settings.appearance.title"), systemImage: "paintbrush.fill")
                    }
                }

                // About Section - App info
                Section(String(localized: "settings.about.section.title")) {
                    AboutAppView()
                }
            }
            .listStyle(.insetGrouped)
            .searchable(text: $searchText)
            .navigationTitle(String(localized: "settings.title"))
            .onAppear {
                viewModel.getUser { success in
                    if !success {
                        viewModel.showAlert = true
                    }
                }
            }
        }
        .alert(isPresented: $viewModel.showAlert) {
            Alert(
                title: Text(String(localized: "shared.alert.error.title")),
                message: Text(viewModel.errorMessage ?? String(localized: "shared.alert.error.message")),
                dismissButton: .default(Text(String(localized: "shared.alert.error.dismiss")))
            )
        }
    }
}

#Preview {
    SettingsView(viewModel: {
        let viewModel = SettingsViewModel()
        viewModel.user = User(
            id: "abcdf1234",
            name: "John Doe",
            email: "john@doe.com",
            createdAt: Timestamp(date: Date()),
            updatedAt: Timestamp(date: Date())
        )
        return viewModel
    }())
}
