//
//  EmployeeViewModel.swift
//  HRManagement
//
//  ViewModel for employee management operations
//  Handles employee CRUD operations and business logic
//

import Foundation
import FirebaseFirestore

/// ViewModel for employee management
/// Manages employee data, operations, and UI state
@MainActor
final class EmployeeViewModel: ObservableObject {
    // MARK: - Published Properties

    /// All employees in the system
    @Published var employees: [Employee] = []

    /// Loading state for operations
    @Published var isLoading = false

    /// Error message for display
    @Published var errorMessage: String?

    /// Show error alert
    @Published var showError = false

    /// Search query for filtering employees
    @Published var searchQuery = ""

    // MARK: - Private Properties

    /// Firebase service instance
    private let firebaseService = HRFirebaseService.shared

    /// Listener removal closure
    private var employeesListener: (() -> Void)?

    // MARK: - Computed Properties

    /// Filtered employees based on search query
    var filteredEmployees: [Employee] {
        guard !searchQuery.isEmpty else { return employees }

        return employees.filter { employee in
            employee.name.localizedCaseInsensitiveContains(searchQuery) ||
                employee.email.localizedCaseInsensitiveContains(searchQuery) ||
                employee.department.localizedCaseInsensitiveContains(searchQuery) ||
                employee.position.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    /// Employees grouped by department
    var employeesByDepartment: [String: [Employee]] {
        Dictionary(grouping: filteredEmployees, by: { $0.department })
    }

    /// Total employee count
    var totalEmployees: Int {
        employees.count
    }

    /// Department statistics
    var departmentStats: [DepartmentStat] {
        let grouped = Dictionary(grouping: employees, by: { $0.department })
        return grouped.map { dept, emps in
            DepartmentStat(
                name: dept,
                count: emps.count,
                percentage: Double(emps.count) / Double(totalEmployees) * 100
            )
        }.sorted { $0.count > $1.count }
    }

    // MARK: - Initialization

    init() {
        setupEmployeesListener()
    }

    deinit {
        employeesListener?()
    }

    // MARK: - Setup Methods

    /// Set up real-time listener for employees
    private func setupEmployeesListener() {
        employeesListener = firebaseService.setupEmployeesListener { [weak self] employees in
            self?.employees = employees
        }
    }

    // MARK: - Data Operations

    /// Fetch all employees
    func fetchEmployees() async {
        isLoading = true
        errorMessage = nil

        do {
            employees = try await firebaseService.fetchEmployees()
        } catch {
            handleError(error)
        }

        isLoading = false
    }

    /// Create new employee
    /// - Parameter employee: Employee to create
    func createEmployee(_ employee: Employee) async -> Bool {
        isLoading = true
        errorMessage = nil

        do {
            try await firebaseService.createEmployee(employee)
            isLoading = false
            return true
        } catch {
            handleError(error)
            isLoading = false
            return false
        }
    }

    /// Update existing employee
    /// - Parameter employee: Employee to update
    func updateEmployee(_ employee: Employee) async -> Bool {
        isLoading = true
        errorMessage = nil

        do {
            try await firebaseService.updateEmployee(employee)
            isLoading = false
            return true
        } catch {
            handleError(error)
            isLoading = false
            return false
        }
    }

    /// Delete employee
    /// - Parameter employeeID: ID of employee to delete
    func deleteEmployee(employeeID: String) async -> Bool {
        isLoading = true
        errorMessage = nil

        do {
            try await firebaseService.deleteEmployee(employeeID: employeeID)
            isLoading = false
            return true
        } catch {
            handleError(error)
            isLoading = false
            return false
        }
    }

    // MARK: - Helper Methods

    /// Handle errors and set error message
    /// - Parameter error: Error to handle
    private func handleError(_ error: Error) {
        if let employeeError = error as? EmployeeError {
            errorMessage = employeeError.localizedDescription
        } else {
            errorMessage = error.localizedDescription
        }
        showError = true
    }

    /// Clear error state
    func clearError() {
        errorMessage = nil
        showError = false
    }
}

// MARK: - Supporting Models

/// Department statistics model
struct DepartmentStat: Identifiable {
    let id = UUID()
    let name: String
    let count: Int
    let percentage: Double
}
