//
//  AuthFormField.swift
//  ToDoList
//
//

import SwiftUI

/// Reusable form field component for authentication views
/// Provides consistent styling and behavior for text input fields
struct AuthFormField: View {
    // MARK: - Properties

    /// Label text displayed above the field
    let label: String

    /// Placeholder text for the input field
    let placeholder: String

    /// Binding to the text value
    @Binding var text: String

    /// Whether this is a secure text field (password)
    let isSecure: Bool

    /// Keyboard type for the input
    let keyboardType: UIKeyboardType

    /// Text content type for autofill
    let textContentType: UITextContentType?

    /// Action to perform when user submits
    let onSubmit: (() -> Void)?

    /// Accessibility label for the field
    let accessibilityLabel: String?

    // MARK: - Initializers

    /// Initialize a regular text field
    init(
        label: String,
        placeholder: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType = .default,
        textContentType: UITextContentType? = nil,
        accessibilityLabel: String? = nil,
        onSubmit: (() -> Void)? = nil
    ) {
        self.label = label
        self.placeholder = placeholder
        _text = text
        isSecure = false
        self.keyboardType = keyboardType
        self.textContentType = textContentType
        self.accessibilityLabel = accessibilityLabel
        self.onSubmit = onSubmit
    }

    /// Initialize a secure text field (password)
    init(
        label: String,
        placeholder: String,
        text: Binding<String>,
        isSecure: Bool,
        textContentType: UITextContentType? = nil,
        accessibilityLabel: String? = nil,
        onSubmit: (() -> Void)? = nil
    ) {
        self.label = label
        self.placeholder = placeholder
        _text = text
        self.isSecure = isSecure
        keyboardType = .default
        self.textContentType = textContentType
        self.accessibilityLabel = accessibilityLabel
        self.onSubmit = onSubmit
    }

    // MARK: - Body

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text(label)
                .font(AppTheme.Typography.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.primary)

            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                        .textContentType(textContentType ?? .password)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                        .textContentType(textContentType)
                        .autocapitalization(keyboardType == .emailAddress ? .none : .sentences)
                }
            }
            .textFieldStyle(AuthTextFieldStyle())
            .autocorrectionDisabled(true)
            .onSubmit {
                onSubmit?()
            }
            .accessibilityLabel(accessibilityLabel ?? label)
        }
    }
}

// MARK: - Custom Text Field Style

/// Modern text field style for authentication forms
struct AuthTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(.horizontal, AppSpacing.md)
            .padding(.vertical, AppSpacing.lg)
            .background(
                RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusMedium)
                    .fill(Color.secondary.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusMedium)
                            .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
                    )
            )
            .font(AppTheme.Typography.body)
    }
}

#Preview {
    VStack(spacing: AppSpacing.lg) {
        AuthFormField(
            label: "Email",
            placeholder: "Enter your email",
            text: .constant(""),
            keyboardType: .emailAddress,
            textContentType: .emailAddress,
            accessibilityLabel: String(localized: "accessibility.textfield.email")
        )

        AuthFormField(
            label: "Password",
            placeholder: "Enter your password",
            text: .constant(""),
            isSecure: true,
            textContentType: .password,
            accessibilityLabel: String(localized: "accessibility.textfield.password")
        )

        AuthFormField(
            label: "Full Name",
            placeholder: "Enter your full name",
            text: .constant(""),
            textContentType: .name,
            accessibilityLabel: String(localized: "accessibility.textfield.name")
        )
    }
    .padding()
}
