//
//  Category.swift
//  Bazaar Ghar
//
//  Created by Developer on 09/01/2024.
//

import Foundation



// MARK: - DataClass
struct Categoryresponse: Codable {
    let results: [Resultsss]?
    let page, limit, totalPages, totalResults: Int?
}

// MARK: - Result
struct Resultsss: Codable {
    let gallery: [String]?
    let type: String?
    let attributes: [String]?
    let attributeRequired: Bool?
    let name: String?
    let v: Int?
    let createdAt, updatedAt, slug: String?
    let commission: Int?
    let description: String?
    let mainImage: String?
    let lang: ResultLang?
    let subCategories: [ResultSubCategory]?
    let id: String?
    let deleted: Bool?
    let bannerImage: String?
    let products: Int?
    let categorySpecs: CategorySpecs?
    let bannerPhone: String?

    enum CodingKeys: String, CodingKey {
        case gallery, type, attributes, attributeRequired, name
        case v = "__v"
        case createdAt, updatedAt, slug, commission, description, mainImage, lang, subCategories, id, deleted, bannerImage, products, categorySpecs, bannerPhone
    }
}

// MARK: - CategorySpecs
//struct CategorySpecs: Codable {
//    let productsCount: Int?
//    let active: Bool?
//    let id: String?
//
//    enum CodingKeys: String, CodingKey {
//        case productsCount, active
//        case id = "_id"
//    }
//}


// MARK: - ResultLang
struct ResultLang: Codable {
    let ar: PurpleAr?
}

// MARK: - PurpleAr
struct PurpleAr: Codable {
    let name, description: String?
}

// MARK: - ResultSubCategory
struct ResultSubCategory: Codable {
    let gallery: [String]?
    let type: String?
    let attributes: [String]?
    let attributeRequired: Bool?
    let name: String?
    let mainCategory: String?
    let v: Int?
    let createdAt, updatedAt, slug: String?
    let lang: ResultLang?
    let subCategories: [PurpleSubCategory]?
    let id: String?
    let deleted: Bool?
    let description: String?
    let mainImage: String?
    let commission, products: Int?
    let categorySpecs: CategorySpecs?
    let bannerImage: String?

    enum CodingKeys: String, CodingKey {
        case gallery, type, attributes, attributeRequired, name, mainCategory
        case v = "__v"
        case createdAt, updatedAt, slug, lang, subCategories, id, deleted, description, mainImage, commission, products, categorySpecs, bannerImage
    }
}

// MARK: - PurpleSubCategory
struct PurpleSubCategory: Codable {
    let gallery: [String]?
    let type: String?
    let attributes: [String]?
    let attributeRequired: Bool?
    let name, mainCategory: String?
    let v: Int?
    let createdAt, updatedAt, slug: String?
    let lang: ResultLang?
    let subCategories: [FluffySubCategory]?
    let id: String?
    let deleted: Bool?
    let description: String?
    let mainImage: String?
    let commission, products: Int?
    let categorySpecs: CategorySpecs?
    let bannerImage: String?

    enum CodingKeys: String, CodingKey {
        case gallery, type, attributes, attributeRequired, name, mainCategory
        case v = "__v"
        case createdAt, updatedAt, slug, lang, subCategories, id, deleted, description, mainImage, commission, products, categorySpecs, bannerImage
    }
}

// MARK: - FluffySubCategory
struct FluffySubCategory: Codable {
    let gallery: [String]?
    let type: String?
    let attributes: [String]?
    let attributeRequired: Bool?
    let name, mainCategory: String?
    let v: Int?
    let createdAt, updatedAt, slug: String?
    let lang: PurpleLang?
    let subCategories: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case gallery, type, attributes, attributeRequired, name, mainCategory
        case v = "__v"
        case createdAt, updatedAt, slug, lang, subCategories, id
    }
}

// MARK: - PurpleLang
struct PurpleLang: Codable {
    let ar: FluffyAr?
}

