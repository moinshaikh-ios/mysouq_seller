
import Foundation

// MARK: - GoogleLoginResponse
struct loginresponse: Codable {
    let data: DataClass?
    let status: Int?
    let message: String?
}

// MARK: - DataClass
struct DataClass: Codable {
    let user: User?
    let tokens: Tokens?
}

// MARK: - Tokens
struct Tokens: Codable {
    let access, refresh: Access?
}

// MARK: - Access
struct Access: Codable {
    let token, expires: String?
}

// MARK: - User
struct User: Codable {
    let wallet: Wallet?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, fullname, email: String?
    let createdAt, updatedAt, refCode, id: String?
}

// MARK: - Wallet
struct Wallet: Codable {
    let balance: Int?
}
