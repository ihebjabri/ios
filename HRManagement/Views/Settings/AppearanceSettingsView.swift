//
//  AppearanceSettingsView.swift
//  ToDoList
//
//

import SwiftUI

struct AppearanceSettingsView: View {
    @AppStorage("selectedAppearance") private var selectedAppearance: String = "system"

    var body: some View {
        Form {
            Section {
                Picker(String(localized: "settings.appearance.theme.title"), selection: $selectedAppearance) {
                    Text(String(localized: "settings.appearance.theme.light")).tag("light")
                    Text(String(localized: "settings.appearance.theme.dark")).tag("dark")
                    Text(String(localized: "settings.appearance.theme.system")).tag("system")
                }
            }
        }
        .navigationTitle(String(localized: "settings.appearance.title"))
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(
            selectedAppearance == "light" ? .light :
                selectedAppearance == "dark" ? .dark : nil
        )
    }
}

#Preview {
    NavigationView {
        AppearanceSettingsView()
    }
}
