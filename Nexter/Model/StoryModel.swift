//
//  StoryModel.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/03/23.
//

import Foundation
// MARK: - Welcome
struct Story: Codable {
    let data: [storyData]?
    let status: String?
    let statusCode: Int?
    let message: String?
}
// MARK: - Datum
struct storyData: Codable {
    let id, status: Int?
    let createdAt, message: String?
    let user: User_Data?

    enum CodingKeys: String, CodingKey {
        case id, status
        case createdAt = "created_at"
        case message, user
    }
}
// MARK: - User
struct User_Data: Codable {
    let id: Int?
    let name: String?
    let image: String?
}
