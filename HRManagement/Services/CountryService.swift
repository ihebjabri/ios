//
//  CountryService.swift
//  HRManagement
//
//  Service for fetching country data from REST Countries API
//  API Documentation: https://restcountries.com
//

import Foundation

/// Service for interacting with REST Countries API
/// This is the REST API integration required for the project
public class CountryService {
    // MARK: - Singleton

    public static let shared = CountryService()

    // MARK: - Properties

    private let baseURL = "https://restcountries.com/v3.1"
    private let session: URLSession

    /// Cache for countries to reduce API calls
    private var cachedCountries: [Country]?
    private var lastFetchDate: Date?
    private let cacheExpirationInterval: TimeInterval = 86400 // 24 hours

    // MARK: - Initialization

    private init() {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 60
        self.session = URLSession(configuration: configuration)
    }

    // MARK: - Public Methods

    /// Fetch all countries from REST API
    /// - Returns: Array of Country objects
    /// - Throws: CountryServiceError
    public func fetchAllCountries() async throws -> [Country] {
        // Return cached data if still valid
        if let cached = cachedCountries,
           let lastFetch = lastFetchDate,
           Date().timeIntervalSince(lastFetch) < cacheExpirationInterval
        {
            print("✅ Returning cached countries (\(cached.count) countries)")
            return cached
        }

        // Construct URL
        guard let url = URL(string: "\(baseURL)/all") else {
            throw CountryServiceError.invalidURL
        }

        print("🌐 Fetching countries from REST API: \(url.absoluteString)")

        do {
            // Make API request
            let (data, response) = try await session.data(from: url)

            // Validate response
            guard let httpResponse = response as? HTTPURLResponse else {
                throw CountryServiceError.invalidResponse
            }

            guard (200 ... 299).contains(httpResponse.statusCode) else {
                throw CountryServiceError.httpError(statusCode: httpResponse.statusCode)
            }

            // Decode JSON
            let decoder = JSONDecoder()
            let countries = try decoder.decode([Country].self, from: data)

            // Sort by name
            let sortedCountries = countries.sorted { $0.name.common < $1.name.common }

            // Cache the results
            self.cachedCountries = sortedCountries
            self.lastFetchDate = Date()

            print("✅ Successfully fetched \(sortedCountries.count) countries from REST API")

            return sortedCountries

        } catch let error as DecodingError {
            print("❌ JSON Decoding Error: \(error)")
            throw CountryServiceError.decodingError(error)
        } catch {
            print("❌ Network Error: \(error.localizedDescription)")
            throw CountryServiceError.networkError(error)
        }
    }

    /// Fetch countries by region
    /// - Parameter region: The region to filter by
    /// - Returns: Array of Country objects in that region
    public func fetchCountries(byRegion region: CountryRegion) async throws -> [Country] {
        if region == .all {
            return try await fetchAllCountries()
        }

        let allCountries = try await fetchAllCountries()
        return allCountries.filter { $0.region.lowercased() == region.rawValue.lowercased() }
    }

    /// Search countries by name
    /// - Parameter query: Search query
    /// - Returns: Filtered array of countries
    public func searchCountries(query: String) async throws -> [Country] {
        let allCountries = try await fetchAllCountries()

        guard !query.isEmpty else {
            return allCountries
        }

        return allCountries.filter {
            $0.name.common.lowercased().contains(query.lowercased()) ||
                $0.name.official.lowercased().contains(query.lowercased())
        }
    }

    /// Clear cached data
    public func clearCache() {
        cachedCountries = nil
        lastFetchDate = nil
        print("🗑️ Country cache cleared")
    }
}

// MARK: - Error Handling

/// Errors that can occur when fetching country data
public enum CountryServiceError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case networkError(Error)
    case decodingError(Error)

    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL"
        case .invalidResponse:
            return "Invalid response from server"
        case let .httpError(statusCode):
            return "HTTP Error: \(statusCode)"
        case let .networkError(error):
            return "Network error: \(error.localizedDescription)"
        case let .decodingError(error):
            return "Failed to decode response: \(error.localizedDescription)"
        }
    }
}
