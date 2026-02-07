//
//  EmployeeListView.swift
//  HRManagement
//
//  View displaying list of all employees with search and management
//  Includes smooth animations for list items
//

import SwiftUI

struct EmployeeListView: View {
    @StateObject private var viewModel = EmployeeViewModel()
    @State private var showingAddEmployee = false
    @State private var isAnimated = false

    var body: some View {
        List {
            // Search Bar
            Section {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.secondary)
                        .scaleEffect(isAnimated ? 1 : 0.5)
                        .animation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.1), value: isAnimated)

                    TextField("Search employees...", text: $viewModel.searchQuery)
                        .opacity(isAnimated ? 1 : 0)
                        .animation(.easeIn(duration: 0.3).delay(0.2), value: isAnimated)
                }
                .padding(8)
                .background(Color(.systemGray6))
                .cornerRadius(8)
            }
            .listRowBackground(Color.clear)

            // Employees List
            ForEach(Array(viewModel.filteredEmployees.enumerated()), id: \.element.id) { index, employee in
                NavigationLink(destination: AddEditEmployeeView(employee: employee)) {
                    EmployeeRow(employee: employee, isAnimated: isAnimated)
                }
                .opacity(isAnimated ? 1 : 0)
                .offset(x: isAnimated ? 0 : -30)
                .animation(.easeOut(duration: 0.4).delay(Double(index) * 0.05), value: isAnimated)
            }
            .onDelete(perform: deleteEmployees)
        }
        .navigationTitle("Employees")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showingAddEmployee = true
                } label: {
                    Image(systemName: "plus")
                        .scaleEffect(isAnimated ? 1 : 0.5)
                        .animation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.3), value: isAnimated)
                }
            }
        }
        .sheet(isPresented: $showingAddEmployee) {
            NavigationStack {
                AddEditEmployeeView()
            }
        }
        .task {
            await viewModel.fetchEmployees()
            withAnimation {
                isAnimated = true
            }
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") {
                viewModel.clearError()
            }
        } message: {
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
            }
        }
    }

    private func deleteEmployees(at offsets: IndexSet) {
        Task {
            for index in offsets {
                let employee = viewModel.filteredEmployees[index]
                _ = await viewModel.deleteEmployee(employeeID: employee.id)
            }
        }
    }
}

// MARK: - Employee Row Component

struct EmployeeRow: View {
    let employee: Employee
    let isAnimated: Bool

    @State private var isPressed = false

    var body: some View {
        HStack(spacing: 12) {
            // Avatar with animation
            Circle()
                .fill(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 50, height: 50)
                .overlay(
                    Text(employee.initials)
                        .font(.headline)
                        .foregroundColor(.white)
                        .scaleEffect(isPressed ? 0.9 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
                )
                .shadow(color: .blue.opacity(0.3), radius: isPressed ? 8 : 4, x: 0, y: isPressed ? 4 : 2)

            // Employee Info
            VStack(alignment: .leading, spacing: 4) {
                Text(employee.name)
                    .font(.headline)

                Text(employee.position)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 4) {
                    Text(employee.department)
                        .font(.caption)
                        .foregroundColor(.blue)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(4)

                    Text(employee.countryFlag)
                        .font(.caption)

                    Text(employee.country)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
                .offset(x: isPressed ? 3 : 0)
                .animation(.easeInOut(duration: 0.2), value: isPressed)
        }
        .padding(.vertical, 4)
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
    NavigationStack {
        EmployeeListView()
    }
}
