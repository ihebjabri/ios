//
//  Country.swift
//  HRManagement
//
//  Model representing country data from REST Countries API
//  API: https://restcountries.com/v3.1/all
//

import Foundation

/// Country model for REST API integration
/// Fetched from REST Countries API (https://restcountries.com)
public struct Country: Codable, Identifiable, Hashable {
    public let id = UUID()
    public let name: CountryName
    public let cca2: String // Two-letter country code
    public let cca3: String // Three-letter country code
    public let region: String
    public let subregion: String?
    public let population: Int?
    public let flag: String // Emoji flag
    public let flags: Flags?

    enum CodingKeys: String, CodingKey {
        case name, cca2, cca3, region, subregion, population, flag, flags
    }

    /// Display name for the country
    public var displayName: String {
        name.common
    }

    /// Full display with flag emoji
    public var displayNameWithFlag: String {
        "\(flag) \(name.common)"
    }

    /// Display name with region
    public var displayNameWithRegion: String {
        "\(name.common) (\(region))"
    }
}

/// Country name structure from API
public struct CountryName: Codable, Hashable {
    public let common: String
    public let official: String
}

/// Country flags structure from API
public struct Flags: Codable, Hashable {
    public let png: String?
    public let svg: String?
}

/// Region enum for filtering countries
public enum CountryRegion: String, CaseIterable, Identifiable {
    case all = "All"
    case africa = "Africa"
    case americas = "Americas"
    case asia = "Asia"
    case europe = "Europe"
    case oceania = "Oceania"

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .all: return "All Regions"
        case .africa: return "🌍 Africa"
        case .americas: return "🌎 Americas"
        case .asia: return "🌏 Asia"
        case .europe: return "🇪🇺 Europe"
        case .oceania: return "🌊 Oceania"
        }
    }
}

/// Sample country data for previews and testing
extension Country {
    public static let sample = Country(
        name: CountryName(common: "Tunisia", official: "Republic of Tunisia"),
        cca2: "TN",
        cca3: "TUN",
        region: "Africa",
        subregion: "Northern Africa",
        population: 11818619,
        flag: "🇹🇳",
        flags: Flags(png: "https://flagcdn.com/w320/tn.png", svg: "https://flagcdn.com/tn.svg")
    )

    public static let samples = [
        Country(
            name: CountryName(common: "Tunisia", official: "Republic of Tunisia"),
            cca2: "TN",
            cca3: "TUN",
            region: "Africa",
            subregion: "Northern Africa",
            population: 11818619,
            flag: "🇹🇳",
            flags: nil
        ),
        Country(
            name: CountryName(common: "France", official: "French Republic"),
            cca2: "FR",
            cca3: "FRA",
            region: "Europe",
            subregion: "Western Europe",
            population: 67391582,
            flag: "🇫🇷",
            flags: nil
        ),
        Country(
            name: CountryName(common: "United States", official: "United States of America"),
            cca2: "US",
            cca3: "USA",
            region: "Americas",
            subregion: "North America",
            population: 329484123,
            flag: "🇺🇸",
            flags: nil
        )
    ]
}
