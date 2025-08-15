//
//  GetCategories.swift
//  Bazaar Ghar
//
//  Created by Umair Ali on 07/11/2024.
//

import Foundation
struct GetCategoriesDataClass: Codable {
    let results: [GetCategoriesResult]
    let page, limit, totalPages, totalResults: Int
}

// MARK: - Result
struct GetCategoriesResult: Codable {
    let gallery: [String]
    let type: String
    let attributes: [String]
    let attributeRequired: Bool
    let index: Int
    let featured: Bool
    let platform: String
    let videoCount: Int
    let aeID, location: [String]
    let name: String
    let categorySpecs: CategorySpecs
    let v: Int
    let createdAt: String
    let updatedAt: String
    let slug, tree: String
    let commission: Int
    let description: String
    let mainImage: String
    let platformSpecs: [String]
    let mainProductCount: Int?
    let bannerImage: String
    let lang: Lang
    let wideBannerImage: String
    let subCategories: [ResultSubCategory]
    let mappedWithCategory: [String]
    let id: String

    enum CodingKeys: String, CodingKey {
        case gallery, type, attributes, attributeRequired, index, featured, platform, videoCount
        case aeID = "ae_id"
        case location, name, categorySpecs
        case v = "__v"
        case createdAt, updatedAt, slug, tree, commission, description, mainImage
        case platformSpecs = "platform_specs"
        case mainProductCount, bannerImage, lang, wideBannerImage, subCategories, mappedWithCategory, id
    }
}
struct CitiesResponse: Codable {
    let cityCode, cityName: String?

    enum CodingKeys: String, CodingKey {
        case cityCode = "CITY_CODE"
        case cityName = "CITY_NAME"
    }
}
struct ProvinceDataModel: Codable {
    let countryname: String?
    let provinces: [Province]?
}

// MARK: - Province
struct Province: Codable {
    let province: String?
    let cities: [City]?
}

// MARK: - City
struct City: Codable {
    let city: String?
    let areas: [String]?
}
