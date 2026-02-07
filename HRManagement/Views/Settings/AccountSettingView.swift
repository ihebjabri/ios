//
//  AccountSettingView.swift
//  ToDoList
//
//

import SwiftUI

struct AccountSettingView: View {
    @ObservedObject var viewModel: SettingsViewModel
    @State private var showingSignOutConfirmation = false

    var body: some View {
        ZStack {
            Form {
                if let user = viewModel.user {
                    Section {
                        HStack {
                            Spacer()
                            ProfileAvatarView(user: user, size: 100)
                            Spacer()
                        }

                        HStack {
                            Text(String(localized: "settings.account.name.label"))
                            Spacer()
                            Text(user.name)
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            Text(String(localized: "settings.account.emailAddress.label"))
                            Spacer()
                            Text(user.email)
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            Text(String(localized: "settings.account.memberSince.label"))
                            Spacer()
                            Text(user.createdAt.dateValue().formatted(date: .abbreviated, time: .shortened))
                                .foregroundColor(.secondary)
                        }
                    }

                    Section {
                        Button(action: {
                            showingSignOutConfirmation = true
                        }) {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .foregroundColor(.red)

                                Text(String(localized: "settings.signOut.title"))
                                    .foregroundColor(.red)
                                    .fontWeight(.medium)

                                Spacer()
                            }
                        }
                        .disabled(viewModel.isLoading)
                    }
                }
            }

            LoadingView(
                isPresented: viewModel.isLoading,
                message: "settings.account.loading.message"
            )
        }
        .navigationTitle(String(localized: "settings.account.title"))
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(
            String(localized: "settings.signOut.confirmation.title"),
            isPresented: $showingSignOutConfirmation,
            titleVisibility: .visible
        ) {
            Button(String(localized: "settings.signOut.confirmation.signOut"), role: .destructive) {
                viewModel.logOut { success in
                    if !success {
                        viewModel.showAlert = true
                    }
                }
            }

            Button(String(localized: "settings.signOut.confirmation.cancel"), role: .cancel) {}
        } message: {
            Text(String(localized: "settings.signOut.confirmation.message"))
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
    NavigationView {
        AccountSettingView(viewModel: SettingsViewModel())
    }
}
