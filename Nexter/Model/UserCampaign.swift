//
//  UserCampaign.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation
// MARK: - Welcome
struct userCampaign: Codable {
    let success: Bool?
    let userCompaigns: [UserCompaign]?
    let meta: Meta?
}
//// MARK: - Meta
//struct Meta: Codable {
//    let total, currentPage, perPage: Int
//}

// MARK: - UserCompaign
struct UserCompaign: Codable {
    let id: Int?
    let status, usersID, title, slug: String?
    let image, type, description, address: String?
    let city: String?
    let country, zipcode, lat, long: String?
    let amount, startDate, lastDate: String?
    let campaignFor, createdAt, updatedAt: String?
    let received_percentage:Int?
    let received_total:Int?
    let user: UserData?

    enum CodingKeys: String, CodingKey {
        case id, status
        case usersID = "users_id"
        case title, slug, image, type, description, address, city, country, zipcode, lat, long, amount
        case startDate = "start_date"
        case lastDate = "last_date"
        case campaignFor = "campaign_for"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case user
        case received_total
        case received_percentage
    }
}

// MARK: - User
struct UserData: Codable {
    let id: Int?
    let name, firstName, lastName, email: String?
    let emailVerifiedAt, socialID, socialType, image: String?
    let age: JSONNull?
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
