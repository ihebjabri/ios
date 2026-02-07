//
//  DashboardView.swift
//  HRManagement
//
//  Main dashboard view showing HR statistics and quick actions
//  Includes animations for enhanced user experience
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var employeeViewModel = EmployeeViewModel()
    @State private var isAnimated = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Welcome Section
                    welcomeSection
                        .opacity(isAnimated ? 1 : 0)
                        .offset(y: isAnimated ? 0 : -20)
                        .animation(.easeOut(duration: 0.6), value: isAnimated)

                    // Statistics Cards
                    statisticsSection
                        .opacity(isAnimated ? 1 : 0)
                        .offset(y: isAnimated ? 0 : 20)
                        .animation(.easeOut(duration: 0.6).delay(0.1), value: isAnimated)

                    // Department Breakdown
                    departmentSection
                        .opacity(isAnimated ? 1 : 0)
                        .offset(y: isAnimated ? 0 : 20)
                        .animation(.easeOut(duration: 0.6).delay(0.2), value: isAnimated)

                    // Quick Actions
                    quickActionsSection
                        .opacity(isAnimated ? 1 : 0)
                        .offset(y: isAnimated ? 0 : 20)
                        .animation(.easeOut(duration: 0.6).delay(0.3), value: isAnimated)
                }
                .padding()
            }
            .navigationTitle("Dashboard")
            .background(Color(.systemGroupedBackground))
            .task {
                await employeeViewModel.fetchEmployees()
                withAnimation {
                    isAnimated = true
                }
            }
        }
    }

    // MARK: - Welcome Section

    private var welcomeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Welcome Back!")
                .font(.title)
                .fontWeight(.bold)

            Text("Here's an overview of your organization")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            LinearGradient(
                colors: [Color.blue.opacity(0.6), Color.purple.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .foregroundColor(.white)
        .cornerRadius(16)
        .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
    }

    // MARK: - Statistics Section

    private var statisticsSection: some View {
        VStack(spacing: 16) {
            Text("Statistics")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 16) {
                StatCard(
                    title: "Total Employees",
                    value: "\(employeeViewModel.totalEmployees)",
                    icon: "person.3.fill",
                    color: .blue,
                    isAnimated: isAnimated
                )

                StatCard(
                    title: "Departments",
                    value: "\(employeeViewModel.departmentStats.count)",
                    icon: "building.2.fill",
                    color: .green,
                    isAnimated: isAnimated
                )
            }
        }
    }

    // MARK: - Department Section

    private var departmentSection: some View {
        VStack(spacing: 16) {
            Text("Departments")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 12) {
                ForEach(Array(employeeViewModel.departmentStats.enumerated()), id: \.element.id) { index, stat in
                    DepartmentRow(stat: stat, isAnimated: isAnimated)
                        .opacity(isAnimated ? 1 : 0)
                        .offset(x: isAnimated ? 0 : -20)
                        .animation(.easeOut(duration: 0.4).delay(Double(index) * 0.1 + 0.3), value: isAnimated)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        }
    }

    // MARK: - Quick Actions Section

    private var quickActionsSection: some View {
        VStack(spacing: 16) {
            Text("Quick Actions")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 12) {
                NavigationLink(destination: EmployeeListView()) {
                    QuickActionRow(
                        title: "View All Employees",
                        icon: "person.2.fill",
                        color: .blue,
                        isAnimated: isAnimated
                    )
                }

                NavigationLink(destination: AddEditEmployeeView()) {
                    QuickActionRow(
                        title: "Add New Employee",
                        icon: "person.badge.plus.fill",
                        color: .green,
                        isAnimated: isAnimated
                    )
                }

                QuickActionRow(
                    title: "Generate Reports",
                    icon: "chart.bar.fill",
                    color: .orange,
                    isAnimated: isAnimated
                )
            }
        }
    }
}

// MARK: - Stat Card Component

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    let isAnimated: Bool

    @State private var scale: CGFloat = 0.8

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                    .scaleEffect(scale)
                    .animation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.2), value: scale)

                Spacer()
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .opacity(isAnimated ? 1 : 0)
                    .animation(.easeIn(duration: 0.4).delay(0.3), value: isAnimated)

                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        .scaleEffect(scale)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.1)) {
                scale = 1.0
            }
        }
    }
}

// MARK: - Department Row Component

struct DepartmentRow: View {
    let stat: DepartmentStat
    let isAnimated: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(stat.name)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text("\(stat.count) employees")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(String(format: "%.0f%%", stat.percentage))
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.blue)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(8)
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Quick Action Row Component

struct QuickActionRow: View {
    let title: String
    let icon: String
    let color: Color
    let isAnimated: Bool

    @State private var isPressed = false

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(color)
                .cornerRadius(8)
                .scaleEffect(isPressed ? 0.9 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)

            Text(title)
                .font(.body)
                .foregroundColor(.primary)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
                .offset(x: isPressed ? 5 : 0)
                .animation(.easeInOut(duration: 0.2), value: isPressed)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(isPressed ? 0.1 : 0.05), radius: isPressed ? 8 : 4, x: 0, y: isPressed ? 4 : 2)
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
        .onTapGesture {
            withAnimation {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation {
                    isPressed = false
                }
            }
        }
    }
}

// MARK: - Preview

#Preview {
    DashboardView()
}
