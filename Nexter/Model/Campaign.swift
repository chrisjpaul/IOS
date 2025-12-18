//
//  Campaign.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation

struct compaignModel: Codable {
    let success: Bool?
    let communities: [CommunityDetail]?
    let meta: Meta?
    let data:CommunityDetail?

    enum CodingKeys: String, CodingKey {
        case success
        case communities = "Communities"
        case meta
        case data

    }
}
struct searchcompaignModel: Codable {
    let success: Bool?
    let communities: [CommunityDetail]?
    let meta: Meta?
    let data:CommunityDetail?

    enum CodingKeys: String, CodingKey {
        case success
        case communities = "searchCampaign"
        case meta
        case data

    }
}
// MARK: - Community
struct CommunityDetail: Codable {
    let id: Int?
    let status:String?
    let usersID, title, slug: String?
    let image: String?
    let type: String?
    let description: String?
    let address, city, country, zipcode: String?
    let lat, long: String?
    let amount, startDate, lastDate: String?
    let campaignFor: String?
    let createdAt, updatedAt: String?
    let received_percentage:Int?
    let received_total:Int?
    let user: UserDetail?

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
        case received_percentage
        case received_total
    }
}

// MARK: - User
struct UserDetail: Codable {
    let id: Int?
    let name, firstName: String?
    let lastName: String?
    let email: String?
    let emailVerifiedAt, socialID, socialType: String?
    let image: String?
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
