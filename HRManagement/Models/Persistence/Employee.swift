//
//  Employee.swift
//  HRManagement
//
//  Core employee model for Firebase persistence
//  Represents employee data with department, position, and contact information
//

import FirebaseFirestore
import Foundation

/// Core employee model for Firebase Firestore persistence
/// Represents an employee with basic information, department, and position
/// Conforms to Codable for Firebase serialization and Identifiable for SwiftUI list rendering
public struct Employee: Codable, Identifiable {
    // MARK: - Properties

    /// Unique identifier for the employee
    /// Generated as UUID string for Firebase document ID compatibility
    public var id: String

    /// Employee's full name
    /// Should be validated before assignment to ensure non-empty content
    public var name: String

    /// Employee's email address
    /// Used for communication and authentication
    public var email: String

    /// Employee's phone number
    /// Optional contact information
    public var phone: String

    /// Employee's position/job title
    /// Defines the role within the organization
    public var position: String

    /// Department where the employee works
    /// Used for organizational structure and statistics
    public var department: String

    /// Country where the employee is located
    /// Fetched from REST Countries API (https://restcountries.com)
    public var country: String

    /// Two-letter country code (ISO 3166-1 alpha-2)
    /// Used for API integration and flag display
    public var countryCode: String

    /// Firebase timestamp indicating when the employee was hired
    /// Used for analytics and sorting purposes
    public var hireDate: Timestamp

    /// Firebase timestamp indicating when the employee record was created
    /// Used for audit trail purposes
    public var createdAt: Timestamp

    /// Profile photo URL (optional)
    /// Can be used to store Firebase Storage URL for employee photo
    public var photoURL: String?

    // MARK: - Initialization

    /// Initialize a new employee with the specified parameters
    /// - Parameters:
    ///   - id: Unique identifier (generates new UUID if not provided)
    ///   - name: Employee's full name
    ///   - email: Employee's email address
    ///   - phone: Employee's phone number
    ///   - position: Job title/position
    ///   - department: Department name
    ///   - country: Country where employee is located
    ///   - countryCode: Two-letter country code (ISO 3166-1 alpha-2)
    ///   - hireDate: Date when employee was hired
    ///   - photoURL: Optional profile photo URL
    public init(
        id: UUID = .init(),
        name: String,
        email: String,
        phone: String,
        position: String,
        department: String,
        country: String = "Tunisia",
        countryCode: String = "TN",
        hireDate: Date,
        photoURL: String? = nil
    ) {
        self.id = id.uuidString
        self.name = name
        self.email = email
        self.phone = phone
        self.position = position
        self.department = department
        self.country = country
        self.countryCode = countryCode
        self.hireDate = Timestamp(date: hireDate)
        self.createdAt = Timestamp(date: Date())
        self.photoURL = photoURL
    }
}

// MARK: - Computed Properties

extension Employee {
    /// Get employee initials for avatar display
    /// - Returns: First letters of first and last name
    var initials: String {
        let components = name.split(separator: " ")
        if components.count >= 2 {
            return String(components[0].prefix(1) + components[1].prefix(1)).uppercased()
        } else if let first = components.first {
            return String(first.prefix(2)).uppercased()
        }
        return "??"
    }

    /// Get formatted hire date string
    /// - Returns: Localized, user-friendly hire date representation
    var formattedHireDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: hireDate.dateValue())
    }

    /// Calculate years of service
    /// - Returns: Number of years since hire date
    var yearsOfService: Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year], from: hireDate.dateValue(), to: Date())
        return components.year ?? 0
    }

    /// Get tenure description
    /// - Returns: Human-readable description of employment duration
    var tenureDescription: String {
        let years = yearsOfService
        if years == 0 {
            return String(localized: "employee.tenure.new")
        } else if years == 1 {
            return String(localized: "employee.tenure.oneYear")
        } else {
            return String(localized: "employee.tenure.years", defaultValue: "\(years) years")
        }
    }

    /// Get country flag emoji from country code
    /// - Returns: Flag emoji for the country
    var countryFlag: String {
        let base: UInt32 = 127397
        var flag = ""
        for scalar in countryCode.uppercased().unicodeScalars {
            if let scalarValue = UnicodeScalar(base + scalar.value) {
                flag.append(String(scalarValue))
            }
        }
        return flag.isEmpty ? "🌍" : flag
    }

    /// Get country display with flag
    /// - Returns: Country name with flag emoji
    var countryWithFlag: String {
        "\(countryFlag) \(country)"
    }
}

// MARK: - Validation

extension Employee {
    /// Validate employee data before creation or update
    /// - Throws: EmployeeError if validation fails
    func validate() throws {
        // Validate name
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw EmployeeError.invalidName
        }

        // Validate email format
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        guard emailPredicate.evaluate(with: email) else {
            throw EmployeeError.invalidEmail
        }

        // Validate phone
        guard !phone.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw EmployeeError.invalidPhone
        }

        // Validate position
        guard !position.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw EmployeeError.invalidPosition
        }

        // Validate department
        guard !department.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw EmployeeError.invalidDepartment
        }

        // Validate country
        guard !country.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw EmployeeError.invalidCountry
        }

        // Validate country code
        guard !countryCode.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw EmployeeError.invalidCountry
        }
    }
}

// MARK: - Employee Error

/// Errors that can occur during employee operations
enum EmployeeError: LocalizedError {
    case invalidName
    case invalidEmail
    case invalidPhone
    case invalidPosition
    case invalidDepartment
    case invalidCountry
    case notFound
    case creationFailed
    case updateFailed
    case deletionFailed

    var errorDescription: String? {
        switch self {
        case .invalidName:
            return String(localized: "error.employee.invalidName", defaultValue: "Employee name cannot be empty")
        case .invalidEmail:
            return String(localized: "error.employee.invalidEmail", defaultValue: "Invalid email format")
        case .invalidPhone:
            return String(localized: "error.employee.invalidPhone", defaultValue: "Phone number cannot be empty")
        case .invalidPosition:
            return String(localized: "error.employee.invalidPosition", defaultValue: "Position cannot be empty")
        case .invalidDepartment:
            return String(localized: "error.employee.invalidDepartment", defaultValue: "Department cannot be empty")
        case .invalidCountry:
            return String(localized: "error.employee.invalidCountry", defaultValue: "Country cannot be empty")
        case .notFound:
            return String(localized: "error.employee.notFound", defaultValue: "Employee not found")
        case .creationFailed:
            return String(localized: "error.employee.creationFailed", defaultValue: "Failed to create employee")
        case .updateFailed:
            return String(localized: "error.employee.updateFailed", defaultValue: "Failed to update employee")
        case .deletionFailed:
            return String(localized: "error.employee.deletionFailed", defaultValue: "Failed to delete employee")
        }
    }
}
