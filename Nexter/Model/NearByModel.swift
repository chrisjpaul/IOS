//
//  NearByModel.swift
//  Nexter
//
//  Created by Shailendra Yadav on 17/02/23.
//

import Foundation
// MARK: - Welcome
struct NearBy: Codable {
    let success: Bool?
    let userCompaigns: [UserCompaignDetail]?
    let meta: Meta?
}
// MARK: - UserCompaign
struct UserCompaignDetail: Codable {
    let id, status: Int?
    let title, image, description, address: String?
    let city, country, zipcode, lat: String?
    let long: String?
    let distance: Double?
}
