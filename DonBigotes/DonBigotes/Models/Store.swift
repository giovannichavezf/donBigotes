//
//  Store.swift
//  DonBigotes
//
//  Created by Giovanni Chávez Flores on 23/01/26.
//

import Foundation

struct StoreResponse: Codable {
    let store: Store
}

struct Store: Codable {
    let name: String
    let slogan: String
    let description: String
    let logoURL: String
    let branches: [Branch]

    enum CodingKeys: String, CodingKey {
        case name, slogan, description, branches
        case logoURL = "logo_url"
    }
}

struct Branch: Codable {
    let id: Int
    let name: String
    let address: String
    let phone: String
    let openingHours: OpeningHours
    let location: Location
    let services: [String]

    enum CodingKeys: String, CodingKey {
        case id, name, address, phone, location, services
        case openingHours = "opening_hours"
    }
}

struct OpeningHours: Codable {
    let weekdays: DayHours
    let saturday: DayHours?
    let sunday: DayHours?
}

struct DayHours: Codable {
    let open: String
    let close: String
}

struct Location: Codable {
    let latitude: Double
    let longitude: Double
}


