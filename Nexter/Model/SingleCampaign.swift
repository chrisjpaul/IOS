//
//  SingleCampaign.swift
//  Nexter
//
//  Created by Shailendra Yadav on 02/04/23.
//

import Foundation

// MARK: - Welcome
struct SingleCampaign: Codable {
    let data: SignleDataClass?
    let status: String?
    let statusCode: Int?
    let message: String?
}

// MARK: - DataClass
struct SignleDataClass: Codable {
    let id: Int?
    let title, usersID, slug, description: String?
    let type: String?
    let address, city, country, zipcode: String?
    let lat, long: Int?
    let amount, startDate, lastDate, status: String
    let campaignFor: String?
    let receivedTotal: Int?
    let receivedPercentage: Float?
    let image: String?
    let user: User?

    enum CodingKeys: String, CodingKey {
        case id, title
        case usersID = "users_id"
        case slug, description, type, address, city, country, zipcode, lat, long, amount
        case startDate = "start_date"
        case lastDate = "last_date"
        case status
        case campaignFor = "campaign_for"
        case receivedTotal = "received_total"
        case receivedPercentage = "received_percentage"
        case image, user
    }
}
//
//// MARK: - User
//struct User: Codable {
//    let id: Int?
//    let name, firstName, lastName, email: String?
//    let emailVerifiedAt, socialID, socialType: String?
//    let image: String?
//    let age: String?
//    let totalFollow, totalFollowing, totalLike, totalPost: String?
//    let stripeID: String?
//    let status: Int?
//    let createdAt, updatedAt, deviceToken: String?
//
//    enum CodingKeys: String, CodingKey {
//        case id, name
//        case firstName = "first_name"
//        case lastName = "last_name"
//        case email
//        case emailVerifiedAt = "email_verified_at"
//        case socialID = "social_id"
//        case socialType = "social_type"
//        case image, age
//        case totalFollow = "total_follow"
//        case totalFollowing = "total_following"
//        case totalLike = "total_like"
//        case totalPost = "total_post"
//        case stripeID = "stripe_id"
//        case status
//        case createdAt = "created_at"
//        case updatedAt = "updated_at"
//        case deviceToken = "device_token"
//    }
//}
//
//// MARK: - Encode/decode helpers
//
//class JSONNull: Codable, Hashable {
//
//    public static func == (lhs: JSONNull, rhs: JSONNull) -> Bool {
//        return true
//    }
//
//    public var hashValue: Int {
//        return 0
//    }
//
//    public init() {}
//
//    public required init(from decoder: Decoder) throws {
//        let container = try decoder.singleValueContainer()
//        if !container.decodeNil() {
//            throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
//        }
//    }
//
//    public func encode(to encoder: Encoder) throws {
//        var container = encoder.singleValueContainer()
//        try container.encodeNil()
//    }
//}
