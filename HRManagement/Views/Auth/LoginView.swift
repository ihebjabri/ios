//
//  LoginView.swift
//  ToDoList
//
//

import SwiftUI

/// User authentication view for email/password login
/// Provides form validation, loading states, and navigation to registration
struct LoginView: View {
    // MARK: - Properties

    /// ViewModel managing authentication state and operations
    @StateObject private var viewModel: AuthViewModel = .init()

    /// Navigation state for register view
    @State private var showRegisterView = false

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient
                AuthBackgroundGradient(primaryColor: AppTheme.Colors.primary)

                ScrollView {
                    VStack(spacing: AppSpacing.massive) {
                        // Modern Header Section
                        AuthHeaderView(
                            iconName: "checkmark.circle.fill",
                            iconColor: AppTheme.Colors.primary,
                            title: String(localized: "login.header.title"),
                            subtitle: String(localized: "login.header.subtitle"),
                            titleColor: AppTheme.Colors.primary
                        )

                        // Welcome Section
                        WelcomeSectionView(
                            title: String(localized: "login.welcome.title"),
                            subtitle: String(localized: "login.welcome.subtitle")
                        )

                        // Login Form Section
                        VStack(spacing: AppSpacing.xxl) {
                            // Input Fields Container
                            VStack(spacing: AppSpacing.lg) {
                                // Email Field
                                AuthFormField(
                                    label: String(localized: "login.form.email.label"),
                                    placeholder: String(localized: "login.form.emailAddress.placeHolder"),
                                    text: $viewModel.email,
                                    keyboardType: .emailAddress,
                                    textContentType: .emailAddress,
                                    accessibilityLabel: String(localized: "accessibility.textfield.email")
                                )

                                // Password Field
                                AuthFormField(
                                    label: String(localized: "login.form.password.label"),
                                    placeholder: String(localized: "login.form.password.placeHolder"),
                                    text: $viewModel.password,
                                    isSecure: true,
                                    textContentType: .password,
                                    accessibilityLabel: String(localized: "accessibility.textfield.password"),
                                    onSubmit: performLogin
                                )
                            }
                            .padding(.horizontal, AppSpacing.xl)

                            // Login Button Section
                            VStack(spacing: AppSpacing.xl) {
                                AuthPrimaryButton(
                                    title: String(localized: "login.form.button.label"),
                                    iconName: "arrow.right.circle.fill",
                                    backgroundColor: AppTheme.Colors.primary,
                                    isLoading: viewModel.isLoading,
                                    isDisabled: isFormInvalid,
                                    accessibilityLabel: String(localized: "accessibility.button.login"),
                                    action: performLogin
                                )

                                // Sign Up Section
                                AuthSecondaryButton(
                                    message: String(localized: "login.createAccount.message"),
                                    buttonText: String(localized: "login.createAccount.label"),
                                    accentColor: AppTheme.Colors.primary,
                                    accessibilityLabel: String(localized: "accessibility.button.register")
                                ) {
                                    showRegisterView = true
                                }
                            }
                        }

                        // Bottom Spacer
                        Spacer(minLength: AppSpacing.xxl)
                    }
                    .padding(.bottom, AppSpacing.xl)
                }
                .navigationBarHidden(true)
                .navigationDestination(isPresented: $showRegisterView) {
                    RegisterView()
                }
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
                message: String(localized: "login.loading.message")
            )
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }

    // MARK: - Computed Properties

    /// Check if the form has invalid or empty fields
    private var isFormInvalid: Bool {
        viewModel.email.isEmpty || viewModel.password.isEmpty
    }

    // MARK: - Methods

    /// Performs user login
    private func performLogin() {
        viewModel.login { success in
            if !success {
                viewModel.showAlert = true
            }
        }
    }
}

#Preview {
    LoginView()
}
