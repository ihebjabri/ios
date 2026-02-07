//
//  HelpSettingsView.swift
//  ToDoList
//
//

import SwiftUI

struct HelpSettingsView: View {
    var body: some View {
        Form {
            Section {
                HStack {
                    Spacer()
                    VStack {
                        Image("AppIconHelp")
                            .resizable()
                            .frame(width: 72, height: 72)
                            .cornerRadius(AppSpacing.cornerRadiusLarge)
                            .padding(.bottom, AppSpacing.sm)

                        if let appName = Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String ??
                            Bundle.main.infoDictionary?["CFBundleName"] as? String
                        {
                            Text(appName)
                                .font(AppTheme.Typography.headline)
                        }

                        if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String,
                           let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String
                        {
                            Text(String(format: String(localized: "settings.help.appVersionFormat"), version, build))
                                .font(AppTheme.Typography.footnote)
                                .foregroundColor(AppTheme.Colors.secondaryText)
                        }
                    }
                    Spacer()
                }
            }
        }
        .navigationTitle(String(localized: "settings.help.title"))
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationView {
        HelpSettingsView()
    }
}
