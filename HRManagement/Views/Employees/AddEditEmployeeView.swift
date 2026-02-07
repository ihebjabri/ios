//
//  AddEditEmployeeView.swift
//  HRManagement
//
//  View for adding or editing employee information
//  Includes REST API integration for country selection
//

import SwiftUI

struct AddEditEmployeeView: View {
    @StateObject private var viewModel = EmployeeViewModel()
    @Environment(\.dismiss) private var dismiss

    // Employee data (nil for new employee)
    var employee: Employee?

    // Form fields
    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var position = ""
    @State private var department = ""
    @State private var hireDate = Date()
    @State private var selectedCountry: Country?
    @State private var countryName = "Tunisia"
    @State private var countryCode = "TN"

    // REST API State
    @State private var countries: [Country] = []
    @State private var isLoadingCountries = false
    @State private var showCountryPicker = false
    @State private var countrySearchQuery = ""

    // UI State
    @State private var showingError = false
    @State private var errorMessage = ""

    // Departments list
    private let departments = ["Engineering", "Marketing", "Sales", "HR", "Finance", "Operations", "Design", "Support"]

    var body: some View {
        Form {
            // Personal Information Section
            Section("Personal Information") {
                TextField("Full Name", text: $name)
                    .textContentType(.name)

                TextField("Email", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)

                TextField("Phone", text: $phone)
                    .textContentType(.telephoneNumber)
                    .keyboardType(.phonePad)
            }

            // Job Information Section
            Section("Job Information") {
                TextField("Position", text: $position)

                Picker("Department", selection: $department) {
                    Text("Select Department").tag("")
                    ForEach(departments, id: \.self) { dept in
                        Text(dept).tag(dept)
                    }
                }

                DatePicker(
                    "Hire Date",
                    selection: $hireDate,
                    displayedComponents: .date
                )
            }

            // Location Section (REST API Integration)
            Section {
                Button(action: {
                    showCountryPicker = true
                }) {
                    HStack {
                        Text("Country")
                            .foregroundColor(.primary)

                        Spacer()

                        if isLoadingCountries {
                            ProgressView()
                        } else if let country = selectedCountry {
                            Text("\(country.flag) \(country.name.common)")
                                .foregroundColor(.secondary)
                        } else {
                            Text("\(countryFlag) \(countryName)")
                                .foregroundColor(.secondary)
                        }

                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            } header: {
                HStack {
                    Text("Location")
                    Spacer()
                    if !countries.isEmpty {
                        Text("🌐 REST API")
                            .font(.caption2)
                            .foregroundColor(.green)
                    }
                }
            } footer: {
                Text("Employee location data fetched from REST Countries API")
                    .font(.caption2)
            }
        }
        .navigationTitle(employee == nil ? "Add Employee" : "Edit Employee")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    saveEmployee()
                }
                .fontWeight(.semibold)
                .disabled(viewModel.isLoading)
            }
        }
        .sheet(isPresented: $showCountryPicker) {
            CountryPickerView(
                countries: countries,
                selectedCountry: $selectedCountry,
                searchQuery: $countrySearchQuery
            )
        }
        .alert("Error", isPresented: $showingError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
        .task {
            await loadCountries()
        }
        .onAppear {
            loadEmployeeData()
        }
    }

    // MARK: - Computed Properties

    private var countryFlag: String {
        let base: UInt32 = 127397
        var flag = ""
        for scalar in countryCode.uppercased().unicodeScalars {
            if let scalarValue = UnicodeScalar(base + scalar.value) {
                flag.append(String(scalarValue))
            }
        }
        return flag.isEmpty ? "🌍" : flag
    }

    // MARK: - Methods

    /// Load countries from REST API
    private func loadCountries() async {
        isLoadingCountries = true
        defer { isLoadingCountries = false }

        do {
            print("🌐 Fetching countries from REST API...")
            countries = try await CountryService.shared.fetchAllCountries()
            print("✅ Loaded \(countries.count) countries from REST API")

            // Set default selected country if available
            if selectedCountry == nil, let tunisia = countries.first(where: { $0.cca2 == "TN" }) {
                selectedCountry = tunisia
                countryName = tunisia.name.common
                countryCode = tunisia.cca2
            }
        } catch {
            print("❌ Failed to load countries: \(error.localizedDescription)")
            // Use default values if API fails
            countryName = "Tunisia"
            countryCode = "TN"
        }
    }

    private func loadEmployeeData() {
        guard let employee = employee else { return }

        name = employee.name
        email = employee.email
        phone = employee.phone
        position = employee.position
        department = employee.department
        hireDate = employee.hireDate.dateValue()
        countryName = employee.country
        countryCode = employee.countryCode

        // Find matching country in loaded countries
        if let matchingCountry = countries.first(where: { $0.cca2 == employee.countryCode }) {
            selectedCountry = matchingCountry
        }
    }

    private func saveEmployee() {
        // Validate inputs
        guard !name.isEmpty else {
            showError("Please enter employee name")
            return
        }

        guard !email.isEmpty else {
            showError("Please enter email address")
            return
        }

        guard !phone.isEmpty else {
            showError("Please enter phone number")
            return
        }

        guard !position.isEmpty else {
            showError("Please enter position")
            return
        }

        guard !department.isEmpty else {
            showError("Please select a department")
            return
        }

        // Get country data from selected country or defaults
        let finalCountryName: String
        let finalCountryCode: String

        if let selected = selectedCountry {
            finalCountryName = selected.name.common
            finalCountryCode = selected.cca2
        } else {
            finalCountryName = countryName
            finalCountryCode = countryCode
        }

        // Create or update employee
        Task {
            let newEmployee = Employee(
                id: employee?.id.isEmpty == false ? UUID(uuidString: employee!.id) ?? UUID() : UUID(),
                name: name,
                email: email,
                phone: phone,
                position: position,
                department: department,
                country: finalCountryName,
                countryCode: finalCountryCode,
                hireDate: hireDate
            )

            let success: Bool
            if employee == nil {
                success = await viewModel.createEmployee(newEmployee)
            } else {
                success = await viewModel.updateEmployee(newEmployee)
            }

            if success {
                dismiss()
            } else if let error = viewModel.errorMessage {
                showError(error)
            }
        }
    }

    private func showError(_ message: String) {
        errorMessage = message
        showingError = true
    }
}

// MARK: - Country Picker View

struct CountryPickerView: View {
    let countries: [Country]
    @Binding var selectedCountry: Country?
    @Binding var searchQuery: String
    @Environment(\.dismiss) private var dismiss

    var filteredCountries: [Country] {
        if searchQuery.isEmpty {
            return countries
        }
        return countries.filter {
            $0.name.common.localizedCaseInsensitiveContains(searchQuery) ||
                $0.region.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.secondary)
                        TextField("Search countries...", text: $searchQuery)
                    }
                }
                .listRowBackground(Color(.systemGray6))

                ForEach(filteredCountries) { country in
                    Button(action: {
                        selectedCountry = country
                        dismiss()
                    }) {
                        HStack {
                            Text(country.flag)
                                .font(.title2)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(country.name.common)
                                    .font(.body)
                                    .foregroundColor(.primary)

                                Text(country.region)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            if selectedCountry?.id == country.id {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                                    .fontWeight(.semibold)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Select Country")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Preview

#Preview("Add Employee") {
    NavigationStack {
        AddEditEmployeeView()
    }
}

#Preview("Edit Employee") {
    NavigationStack {
        AddEditEmployeeView(
            employee: Employee(
                name: "John Doe",
                email: "john@example.com",
                phone: "+1234567890",
                position: "Senior Developer",
                department: "Engineering",
                country: "Tunisia",
                countryCode: "TN",
                hireDate: Date()
            )
        )
    }
}
