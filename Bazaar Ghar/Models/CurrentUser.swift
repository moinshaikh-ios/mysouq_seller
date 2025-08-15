//
//  CurrentUser.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 07/09/2023.
//

import Foundation

//MARK: - DataClass
struct UserData: Codable {
   let user: CurrentUser?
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
struct CurrentUser: Codable {
    let wallet: Wallet?
        let isEmailVarified, isPhoneVarified: Bool?
        let userType, role,status, email, fullname: String?
        let phone, createdAt, updatedAt: String?
        let v: Int?
        var sellerDetail: SellerDetail?
        let refCode: String?
        let defaultAddress: DefaultAddress?
        let id: String?
        let agreement:Bool?

    public static var shared: CurrentUser!
}

//struct CurrentUser: Codable {
//    let wallet: Wallet?
//    let isEmailVarified, isPhoneVarified: Bool?
//    let userType, role, email, fullname: String?
//    let phone, createdAt, updatedAt: String?
//    let v: Int?
//    let sellerDetail: SellerDetail?
//    let refCode, id: String?
//    public static var shared: CurrentUser!
//
    enum CodingKeys: String, CodingKey {
        case wallet, isEmailVarified, isPhoneVarified, userType, role, email, fullname, phone, createdAt, updatedAt
        case v = "__v"
        case sellerDetail, refCode, id ,agreement
    }



// MARK: - Wallet
struct Wallet: Codable {
   let balance: Double?
}



















































// MARK: - addproduct
struct AddProduct: Codable {
    let featured, onSale: Bool?
    let selectedAttributes: [SelectedAttribute]?
    let isVariable: Bool?
    let productType: String?
    let gallery: [String]?
    let variantGroupBuy: Bool?
    let categoryTree: [String]?
    let onDeal, relief: Bool?
    let videoType, productName, sku, slug: String?
    let user: User?
    let sellerDetail, createdAt, updatedAt: String?
    let v: Int?
    let variants, groupBuy, reviews: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case featured, onSale, selectedAttributes, isVariable, productType, gallery, variantGroupBuy, categoryTree, onDeal, relief, videoType, productName, sku, slug, user, sellerDetail, createdAt, updatedAt
        case v = "__v"
        case variants, groupBuy, reviews, id
    }
}



// MARK: - bankDetails

struct BankDetailsResponse: Codable {
    let cnicImages: [String]?
    let cnicNo, bankName, bankAccountTitle, bankAccountNumber: String?
    let seller, createdAt, updatedAt: String?
    let v: Int?
    let apiKey, secretKey: String?
    let cnicFront, cnicBack: String?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case cnicImages
        case cnicNo = "cnic_no"
        case bankName, bankAccountTitle, bankAccountNumber, seller, createdAt, updatedAt
        case v = "__v"
        case apiKey, secretKey, cnicFront, cnicBack, id
    }
}







// parameterModel update product model
struct UpdateDataModel: Codable {
    let attributes: [Attribute]?
    let category, description: String?
    let active, onSale, isVariable: Bool?
    let productName: String?
    let quantity: Int?
    let regularPrice: Double?
    let salePrice: Double?
    let sku: String?
    let weight: Int?
}





// signature token response


// MARK: - DataClass
struct SignatureTokenResponse: Codable {
    let result: String?
    let user: SignatureUser?

    enum CodingKeys: String, CodingKey {
        case result
        case user = "_user"
    }
}

// MARK: - User
struct SignatureUser: Codable {
    let id: String?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, email, fullname: String?
    let phone, createdAt, updatedAt: String?
    let v: Int?
    let sellerDetail: SignatureSellerDetail?
    let wallet: SignatureWallet?
    let refCode: String?
    let defaultAddress: SignatureDefaultAddress?
    let userID: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case isEmailVarified, isPhoneVarified, userType, role, email, fullname, phone, createdAt, updatedAt
        case v = "__v"
        case sellerDetail, wallet, refCode, defaultAddress
        case userID = "id"
    }
}

// MARK: - DefaultAddress
struct SignatureDefaultAddress: Codable {
    let id, addressType, localType, address: String?
    let city, cityCode, fullname, phone: String?
    let province, user, createdAt, updatedAt: String?
    let v: Int?
    let country, state: String?
    let lang: SignatureDefaultAddressLang?
    let defaultAddressID: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case addressType, localType, address, city
        case cityCode = "city_code"
        case fullname, phone, province, user, createdAt, updatedAt
        case v = "__v"
        case country, state, lang
        case defaultAddressID = "id"
    }
}

// MARK: - DefaultAddressLang
struct SignatureDefaultAddressLang: Codable {
    let ar: SignaturePurpleAr?
}

// MARK: - PurpleAr
struct SignaturePurpleAr: Codable {
    let name: String?
}

// MARK: - SellerDetail
struct SignatureSellerDetail: Codable {
    let id: String?
    let images: [String]?
    let country: String?
    let costCode, approved: Bool?
    let brandName, description, market, address: String?
    let cityCode, city, seller, createdAt: String?
    let updatedAt, rrp, slug, costCenterCode: String?
    let alias: String?
    let v: Int?
    let lang: SignatureSellerDetailLang?
    let sellerDetailID: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case images, country, costCode, approved, brandName, description, market, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias
        case v = "__v"
        case lang
        case sellerDetailID = "id"
    }
}

// MARK: - SellerDetailLang
struct SignatureSellerDetailLang: Codable {
    let ar: SignatureFluffyAr?
}

// MARK: - FluffyAr
struct SignatureFluffyAr: Codable {
    let brandName, description: String?
}

// MARK: - Wallet
struct SignatureWallet: Codable {
    let balance: Double?
}
