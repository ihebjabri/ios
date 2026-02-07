//
//  RegisterView.swift
//  ToDoList
//
//

import SwiftUI

/// User registration view for creating new accounts
/// Provides form validation, loading states, and modern UI design consistent with LoginView
struct RegisterView: View {
    // MARK: - Properties

    /// ViewModel managing authentication state and operations
    @StateObject private var viewModel: AuthViewModel = .init()

    /// Environment variable for dismissing the view
    @Environment(\.dismiss) private var dismiss

    // MARK: - Body

    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                AuthBackgroundGradient(primaryColor: AppTheme.Colors.success)

                ScrollView {
                    VStack(spacing: AppSpacing.massive) {
                        // Modern Header Section
                        AuthHeaderView(
                            iconName: "person.badge.plus.fill",
                            iconColor: AppTheme.Colors.success,
                            title: String(localized: "register.header.title"),
                            subtitle: String(localized: "register.header.subtitle"),
                            titleColor: AppTheme.Colors.success
                        )

                        // Welcome Section
                        WelcomeSectionView(
                            title: String(localized: "register.welcome.title"),
                            subtitle: String(localized: "register.welcome.subtitle")
                        )

                        // Registration Form Section
                        VStack(spacing: AppSpacing.xxl) {
                            // Input Fields Container
                            VStack(spacing: AppSpacing.lg) {
                                // Full Name Field
                                AuthFormField(
                                    label: String(localized: "register.form.fullName.label"),
                                    placeholder: String(localized: "register.form.fullName"),
                                    text: $viewModel.name,
                                    textContentType: .name
                                )

                                // Email Field
                                AuthFormField(
                                    label: String(localized: "register.form.email.label"),
                                    placeholder: String(localized: "register.form.emailAddress"),
                                    text: $viewModel.email,
                                    keyboardType: .emailAddress,
                                    textContentType: .emailAddress
                                )

                                // Password Field
                                AuthFormField(
                                    label: String(localized: "register.form.password.label"),
                                    placeholder: String(localized: "register.form.password"),
                                    text: $viewModel.password,
                                    isSecure: true,
                                    textContentType: .newPassword,
                                    onSubmit: performRegistration
                                )
                            }
                            .padding(.horizontal, AppSpacing.xl)

                            // Register Button Section
                            VStack(spacing: AppSpacing.xl) {
                                AuthPrimaryButton(
                                    title: String(localized: "register.button.label"),
                                    iconName: "person.badge.plus.fill",
                                    backgroundColor: AppTheme.Colors.success,
                                    isLoading: viewModel.isLoading,
                                    isDisabled: isFormInvalid,
                                    action: performRegistration
                                )

                                // Login Link Section
                                AuthSecondaryButton(
                                    message: String(localized: "register.existingAccount.message"),
                                    buttonText: String(localized: "register.existingAccount.label"),
                                    accentColor: AppTheme.Colors.success,
                                    action: { dismiss() }
                                )
                            }
                        }

                        // Bottom Spacer
                        Spacer(minLength: AppSpacing.xxl)
                    }
                    .padding(.bottom, AppSpacing.xl)
                }
                .navigationBarHidden(true)
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(
                    title: Text(String(localized: "shared.alert.error.title")),
                    message: Text(viewModel.errorMessage ?? String(localized: "shared.alert.error.message")),
                    dismissButton: .default(Text(String(localized: "shared.alert.error.dismiss")))
                )
            }

            LoadingView(
                isPresented: viewModel.isLoading,
                message: String(localized: "register.loading.message")
            )
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }

    // MARK: - Computed Properties

    /// Check if the form has invalid or empty fields
    private var isFormInvalid: Bool {
        viewModel.name.isEmpty || viewModel.email.isEmpty || viewModel.password.isEmpty
    }

    // MARK: - Methods

    /// Performs user registration
    private func performRegistration() {
        viewModel.register { success in
            if !success {
                viewModel.showAlert = true
            }
        }
    }
}

#Preview {
    RegisterView()
}
