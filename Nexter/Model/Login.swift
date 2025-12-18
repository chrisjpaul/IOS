//
//  Login.swift
//  Nexter
//
//  Created by Shailendra Yadav on 11/02/23.
//

import Foundation

// MARK: - Login
struct Login: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClass?
}

// MARK: - DataClass
struct DataClass: Codable {
    let token: String?
    let user: User?
    let isBlocked: Bool?

    enum CodingKeys: String, CodingKey {
        case token, user
        case isBlocked = "is_blocked"
    }
}

// MARK: - User
struct User: Codable {
    let id: Int?
    let name, firstName, lastName, email: String?
    let emailVerifiedAt, socialID, socialType, image: String?
    let age: String?
    let totalFollow, totalFollowing, totalLike, totalPost: String?
    let stripeID: String?
    let status: Int?
    let createdAt, updatedAt, deviceToken: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case firstName = "first_name"
        case lastName = "last_name"
        case email
        case emailVerifiedAt = "email_verified_at"
        case socialID = "social_id"
        case socialType = "social_type"
        case image, age
        case totalFollow = "total_follow"
        case totalFollowing = "total_following"
        case totalLike = "total_like"
        case totalPost = "total_post"
        case stripeID = "stripe_id"
        case status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deviceToken = "device_token"
    }
}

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

struct Forgot: Codable {
    let message: String?
    let success: Bool?
    let statusCode:Int?
    let code, email: String?
    let addresslist: Addresslist?
    let status:Int?

}
// MARK: - Addresslist
struct Addresslist: Codable {
    let id, userid, zone, street: String?
    let building, floor, flat, type: String?
    let mobile, landline, instructions, latitude: String?
    let longitude, createdAt, updateAt: String?

    enum CodingKeys: String, CodingKey {
        case id, userid, zone, street, building, floor, flat, type, mobile, landline, instructions, latitude, longitude
        case createdAt = "created_at"
        case updateAt = "update_at"
    }
}


