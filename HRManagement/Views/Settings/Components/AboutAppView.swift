//
//  AboutAppView.swift
//  ToDoList
//
//

import SwiftUI

/// About app component showing app information
/// Displays app icon, name, version, and build number
struct AboutAppView: View {
    var body: some View {
        HStack(spacing: AppSpacing.lg) {
            // App Icon
            if let appIcon = Bundle.main.appIcon {
                Image(uiImage: appIcon)
                    .resizable()
                    .frame(width: 50, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } else {
                RoundedRectangle(cornerRadius: 10)
                    .fill(AppTheme.Colors.primary.opacity(0.1))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Image(systemName: "app.fill")
                            .font(.title2)
                            .foregroundColor(AppTheme.Colors.primary)
                    )
            }

            // App Information
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                if let appName = Bundle.main.displayName {
                    Text(appName)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }

                if let version = Bundle.main.appVersion {
                    Text(String(format: String(localized: "settings.about.version"), version))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                if let build = Bundle.main.buildNumber {
                    Text(String(format: String(localized: "settings.about.build"), build))
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }

            Spacer()
        }
        .padding(.vertical, AppSpacing.sm)
    }
}

// MARK: - Bundle Extensions

extension Bundle {
    var displayName: String? {
        infoDictionary?["CFBundleDisplayName"] as? String ??
            infoDictionary?["CFBundleName"] as? String
    }

    var appVersion: String? {
        infoDictionary?["CFBundleShortVersionString"] as? String
    }

    var buildNumber: String? {
        infoDictionary?["CFBundleVersion"] as? String
    }

    var appIcon: UIImage? {
        if let iconsDictionary = infoDictionary?["CFBundleIcons"] as? [String: Any],
           let primaryIconsDictionary = iconsDictionary["CFBundlePrimaryIcon"] as? [String: Any],
           let iconFiles = primaryIconsDictionary["CFBundleIconFiles"] as? [String],
           let lastIcon = iconFiles.last
        {
            return UIImage(named: lastIcon)
        }
        return nil
    }
}

#Preview {
    List {
        Section(String(localized: "settings.about.section.title")) {
            AboutAppView()
        }
    }
    .listStyle(.insetGrouped)
}
