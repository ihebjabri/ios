//
//  ButtonView.swift
//  ToDoList
//
//

import SwiftUI

/// Reusable button component with customizable styles and sizes
/// Supports primary, secondary, and outline styles with different size options
struct ButtonView: View {
    // MARK: - Properties

    /// Button text label
    let label: String

    /// Button color theme
    let color: Color

    /// Action to perform when button is tapped
    let onTap: () -> Void

    /// Visual style of the button
    var style: ButtonStyle = .primary

    /// Size configuration of the button
    var size: ButtonSize = .medium

    // MARK: - Style Configuration

    /// Available button visual styles
    enum ButtonStyle {
        case primary
        case secondary
        case outline
    }

    /// Available button size configurations
    enum ButtonSize {
        case small
        case medium
        case large

        /// Height for the button size
        var height: CGFloat {
            switch self {
            case .small: return 36
            case .medium: return 44
            case .large: return 52
            }
        }

        /// Font size for the button size
        var font: Font {
            switch self {
            case .small: return .callout
            case .medium: return .body
            case .large: return .title3
            }
        }
    }

    // MARK: - Body

    var body: some View {
        Button {
            withAnimation(AppAnimation.buttonTap) {
                onTap()
            }
        } label: {
            HStack(spacing: AppSpacing.sm) {
                Text(label)
                    .font(size.font)
                    .fontWeight(.medium)
                    .foregroundColor(textColor)
            }
            .frame(maxWidth: .infinity)
            .frame(height: size.height)
            .background(backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: AppSpacing.md)
                    .stroke(borderColor, lineWidth: style == .outline ? 1 : 0)
            )
            .cornerRadius(AppSpacing.md)
        }
        .buttonStyle(PlainButtonStyle())
    }

    private var backgroundColor: Color {
        switch style {
        case .primary:
            return color
        case .secondary:
            return color.opacity(0.1)
        case .outline:
            return Color.clear
        }
    }

    private var textColor: Color {
        switch style {
        case .primary:
            return .white
        case .secondary, .outline:
            return color
        }
    }

    private var borderColor: Color {
        switch style {
        case .outline:
            return color
        default:
            return Color.clear
        }
    }
}

#Preview {
    ButtonView(
        label: "Label",
        color: .blue,
        onTap: {}
    )
}
