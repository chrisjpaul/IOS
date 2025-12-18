//
//  Community.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation
// MARK: - Welcome
struct communityModel: Codable {
    let success: Bool?
    let communities: [Community]?
    let meta: Meta?

    enum CodingKeys: String, CodingKey {
        case success
        case communities = "Communities"
        case meta
    }
}

// MARK: - Community
struct Community: Codable {
    let id: Int?
    let title, slug, image, type: String?
    let description, address, city, country: String?
    let zipcode, lat, long: String?
    let status: Int?
    let createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, title, slug, image, type, description, address, city, country, zipcode, lat, long, status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

// MARK: - Meta
struct Meta: Codable {
    let total, currentPage, perPage: Int?
}


struct communityDetail: Codable {
    let data: Data_Class?
    let status: String?
    let statusCode: Int?
    let message: String?
}

// MARK: - DataClass
struct Data_Class: Codable {
    
    let id: Int?
    let title, slug, image, type: String?
    let description, address, city, country: String?
    let zipcode, lat, long: String?
    let status: Int?
    let createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, title, slug, image, type, description, address, city, country, zipcode, lat, long, status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

