//
//  AddCampaign.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation
// MARK: - Welcome
struct AddCampaign: Codable {
    let data: DataClassDetail?
    let status: String?
    let statusCode: Int?
    let message: String?
}

// MARK: - DataClass
struct DataClassDetail: Codable {
    let title: String?
    let usersID: Int?
    let slug, description, type, address: String?
    let city: String?
    let country, zipcode, lat, long: String?
    let amount, startDate, lastDate: String?
    let campaignFor, image, updatedAt: String?
    let createdAt: String?
    let status:Int?
    let id: Int?

    enum CodingKeys: String, CodingKey {
        case title
        case usersID = "users_id"
        case slug, description, type, address, city, country, zipcode, lat, long, amount
        case startDate = "start_date"
        case lastDate = "last_date"
        case status
        case campaignFor = "campaign_for"
        case image
        case updatedAt = "updated_at"
        case createdAt = "created_at"
        case id
    }
}
