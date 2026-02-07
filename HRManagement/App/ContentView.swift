//
//  ContentView.swift
//  ToDoList
//
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel: MainViewModel = .init()
    @StateObject private var sharedToDoViewModel = ToDoViewModel()

    var body: some View {
        if viewModel.isCheckingAuth {
            // Show loading view while checking authentication
            LoadingView(
                isPresented: true,
                message: "shared.loading.authenticating"
            )
        } else if viewModel.isLoggedIn, let userId = viewModel.currentUserId, !userId.isEmpty {
            accountView(userId: userId)
        } else {
            LoginView()
        }
    }

    @ViewBuilder
    fileprivate func accountView(userId _: String) -> some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "chart.bar.fill")
                }
                .tag(0)
                .accessibilityLabel("Dashboard Tab")

            EmployeeListView()
                .tabItem {
                    Label("Employees", systemImage: "person.2.fill")
                }
                .tag(1)
                .accessibilityLabel("Employees Tab")

            SettingsView()
                .tabItem {
                    Label(String(localized: "settings.title"), systemImage: "gearshape")
                }
                .tag(2)
                .accessibilityLabel(String(localized: "accessibility.tab.settings"))
        }
        .environmentObject(sharedToDoViewModel)
        .accentColor(.blue)
        .onAppear {
            // Configure tab bar appearance
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor.systemBackground
            appearance.shadowColor = UIColor.separator

            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

#Preview {
    ContentView()
}
