//
//  UserProfileView.swift
//  ToDoList
//
//

import SwiftUI

/// Enhanced user profile component for settings
/// Displays user information in a modern, tappable card format
struct UserProfileView: View {
    let user: User

    var body: some View {
        HStack(spacing: AppSpacing.lg) {
            // Profile Avatar
            ProfileAvatarView(user: user, size: 60)

            // User Information
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(user.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)

                Text(user.email)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(String(format: String(localized: "settings.profile.memberSince"),
                            user.createdAt.dateValue().formatted(date: .abbreviated, time: .omitted)))
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding(.vertical, AppSpacing.sm)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityLabel(String(format: String(localized: "accessibility.profile.view"), user.name))
    }
}

#Preview {
    List {
        Section {
            NavigationLink(destination: Text("Account Settings")) {
                UserProfileView(
                    user: User(
                        id: "preview",
                        name: "John Doe",
                        email: "john.doe@example.com"
                    )
                )
            }
        }
    }
    .listStyle(.insetGrouped)
}
