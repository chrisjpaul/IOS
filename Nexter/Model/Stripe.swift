//
//  StripeModel.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import Foundation

struct StripeModel: Codable {
    let message, exception, file: String?
    let line: Int?
    let trace: [TraceDetail]?
    let status:String?
    let user_id:Int?
    let txt_id:Int?
    let campaign_id:Int?
    let amount:Int?

}

struct TraceDetail: Codable {
    let file: String?
    let line: Int?
    let function, traceClass: String?
    let type: TypeEnumDetail?

    enum CodingKeys: String, CodingKey {
        case file, line, function
        case traceClass = "class"
        case type
    }
}

enum TypeEnumDetail: String, Codable {
    case empty = "::"
    case type = "->"
}
