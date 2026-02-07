//
//  ProfileAvatarView.swift
//  ToDoList
//
//

import SwiftUI

/// Reusable profile avatar component showing user initials
/// Used consistently across Settings and Account views
struct ProfileAvatarView: View {
    let user: User
    let size: CGFloat

    init(user: User, size: CGFloat = 60) {
        self.user = user
        self.size = size
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(AppTheme.Colors.primary.opacity(0.1))
                .frame(width: size, height: size)

            Text(user.initials)
                .font(fontForSize)
                .fontWeight(.semibold)
                .foregroundColor(AppTheme.Colors.primary)
        }
        .overlay(
            Circle()
                .stroke(AppTheme.Colors.primary.opacity(0.2), lineWidth: 2)
        )
        .accessibilityLabel(String(format: String(localized: "accessibility.profile.avatar"), user.name))
    }

    private var fontForSize: Font {
        switch size {
        case 0 ..< 40:
            return .caption
        case 40 ..< 60:
            return .title3
        case 60 ..< 80:
            return .title2
        default:
            return .title
        }
    }
}

#Preview {
    VStack(spacing: AppSpacing.lg) {
        ProfileAvatarView(
            user: User(
                id: "preview",
                name: "John Doe",
                email: "john.doe@example.com"
            ),
            size: 40
        )

        ProfileAvatarView(
            user: User(
                id: "preview",
                name: "Jane Smith",
                email: "jane.smith@example.com"
            ),
            size: 60
        )

        ProfileAvatarView(
            user: User(
                id: "preview",
                name: "Bob Wilson",
                email: "bob.wilson@example.com"
            ),
            size: 80
        )
    }
    .padding()
}
