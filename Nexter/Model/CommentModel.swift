// MARK: - Welcome
struct Comment: Codable {
    let data: [postCommentData]?
    let status: String?
    let statusCode: Int?
    let message: String?
}

// MARK: - Datum
struct postCommentData: Codable {
    let id: Int?
    let postID, userID: String?
    let commentable_id: String?
    let name, comment: String?
    let reportUserID: JSONNull?
    let status: Int?
    let createdAt, updatedAt: String?
    let reportcount: JSONNull?
    var replies: [postCommentData]?
    let isliked: Bool?
    let userimage,date, username: String?
    

    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case userID = "user_id"
        case commentable_id
        case name, comment
        case reportUserID = "report_user_id"
        case status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case reportcount, replies,date, isliked, userimage, username
    }
}
struct repliesData: Codable {
    let id: Int?
    let postID, userID, name: String?
    let commentable_id:String?
    let comment: String
    let reportUserID: JSONNull?
    let status: Int?
    let createdAt, updatedAt: String?
    let reportcount: JSONNull?
    let replies: [repliesObj]?
    let isliked: Bool?
    let userimage,date, username: String?

    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case userID = "user_id"
        case commentable_id
        case name, comment
        case reportUserID = "report_user_id"
        case status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case reportcount, replies,date, isliked, userimage, username
    }
}

struct repliesObj: Codable {
    let id: Int?
    let postID, userID, name: String?
    let comment: String
    let commentable_id:String?
    let reportUserID: JSONNull?
    let status: Int?
    let createdAt, updatedAt: String?
    let reportcount: JSONNull?
    let replies: [repliesData]?
    let isliked: Bool?
    let userimage, username: String?

    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case userID = "user_id"
        case commentable_id
        case name, comment
        case reportUserID = "report_user_id"
        case status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case reportcount, replies, isliked, userimage, username
    }
}
