//
//  Profile.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation
// MARK: - Welcome
struct Profile: Codable {
    let status: Bool?
    let message: String?
    let data: DataProfile?
}

struct DeleteAccount: Codable {
    let status: Bool?
    let message: String?
}

// MARK: - DataClass
struct DataProfile: Codable {
    let id: Int?
    let name, firstName, lastName, email: String?
    let emailVerifiedAt, socialID, socialType, image: String?
    let age: JSONNull?
    let totalFollow, totalFollowing, totalLike, totalPost: String?
    let stripeID: String?
    let status: Int?
    let createdAt, updatedAt, deviceToken: String?
    let isBlocked: Bool?
    let postData: [JSONAny]?
    let isFollower, isFollowing: Bool?
    let followers, following: [JSONAny]?
    let story:getStory?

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
        case isBlocked = "is_blocked"
        case postData = "post_data"
        case isFollower, isFollowing, followers, following,story
    }
}

// MARK: - Welcome
struct EditProfile: Codable {
    let status: String?
    let message: String?
    let statusCode:Int?
    let data: DataProfile?
}

// MARK: - Welcome
struct getStory: Codable {
    let created_at: String?
    let message: String?
}
