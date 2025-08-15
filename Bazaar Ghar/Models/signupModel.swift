//
//  signupModel.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 07/09/2023.
//

import Foundation
struct RGData: Codable {
    let user: RGUser
    let tokens: RGTokens
}

// MARK: - Tokens
struct RGTokens: Codable {
    let RGaccess, refresh: Access
}

// MARK: - Access
struct RGAccess: Codable {
    let token, expires: String
}

// MARK: - User
struct RGUser: Codable {
    let wallet: RGWallet
    let isEmailVarified, isPhoneVarified: Bool
    let userType, role, email, fullname: String
    let phone, createdAt, updatedAt, refCode: String
    let v: Int
    let id: String

    enum CodingKeys: String, CodingKey {
        case wallet, isEmailVarified, isPhoneVarified, userType, role, email, fullname, phone, createdAt, updatedAt, refCode
        case v = "__v"
        case id
    }
}

// MARK: - Wallet
struct RGWallet: Codable {
    let balance: Int
}
