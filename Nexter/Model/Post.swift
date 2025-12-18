//
//  Post.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation
//// MARK: - Welcome
//struct PostModel: Codable {
//    let success: Bool?
//    let blogs: [Blog]?
//    let meta: Meta?
//    let data: Blog?
//
//}
//
//// MARK: - Blog
//struct Blog: Codable {
//    let id: Int?
//    let uid, title, slug, image: String?
//    let type, description: String?
//    let status: Int?
//    let createdAt, updatedAt: String?
//
//    enum CodingKeys: String, CodingKey {
//        case id, uid, title, slug, image, type, description, status
//        case createdAt = "created_at"
//        case updatedAt = "updated_at"
//    }
//}
//
////// MARK: - Meta
////struct Meta: Codable {
////    let total, currentPage, perPage: Int?
////}
//
//struct StoryModel: Codable {
//    let data: JSONNull?
//    let status: String?
//    let statusCode: Int?
//    let message: String?
//}

// MARK: - Welcome
struct Post: Codable {
    let data: [PostData]?
    let status: String?
    let statusCode: Int?
    let message: String?
    let meta: Meta?

}

// MARK: - Datum
struct PostData: Codable {
    let postLike: Bool?
    let id: Int?
    let title, description, totalLike, totalComment: String?
    let totalShare: String?
    let postImages: [PostImage]?
    let user: String?

    enum CodingKeys: String, CodingKey {
        case postLike = "post_like"
        case id, title, description
        case totalLike = "total_like"
        case totalComment = "total_comment"
        case totalShare = "total_share"
        case postImages = "post_images"
        case user
    }
}

// MARK: - PostImage
struct PostImage: Codable {
    let id: Int?
    let uid, postID, itemName, postImageExtension: String?
    let type: String?
    let status: Int?
    let createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, uid
        case postID = "post_id"
        case itemName = "item_name"
        case postImageExtension = "extension"
        case type, status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
