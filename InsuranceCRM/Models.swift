import Foundation

struct Customer: Identifiable, Codable {
    let id: UUID
    var name: String
    var phone: String
    var age: Int?
    var gender: String
    var birthday: Date?
    var address: String
    var idCard: String
    var tags: [String]
    var level: String
    var status: String
    var hasYiLianBao: Bool
    var remark: String
    var createTime: Date
}

struct FollowUp: Identifiable, Codable {
    let id: UUID
    var customerID: UUID
    var content: String
    var remindDate: Date?
    var createTime: Date
}

struct ProductRecord: Identifiable, Codable {
    let id: UUID
    var customerID: UUID
    var productName: String
    var premium: String
    var effectDate: Date?
    var remark: String
}
