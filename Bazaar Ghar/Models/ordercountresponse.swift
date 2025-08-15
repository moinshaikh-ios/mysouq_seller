//
//  ordercountresponse.swift
//  Bazaar Ghar
//
//  Created by Developer on 12/09/2023.
//
import Foundation

// MARK: - OrderCountResponse


// MARK: - DataClass
struct OrderCountResponse: Codable {
    let pending, shipped, new, completed: Int
    let confirmed, ready, cancel, delivered: Int
    let total, followers: Int
}






// MARK: - Order Response Model
struct MyOrderResponse: Codable {
    let results: [MyOrderResult]?
    let totalResults, page, limit, totalPages: Int?
}
struct MyOrderResult: Codable {
    let id, paymentMethod: String?
    let wallet: Bool?
    let paymentMethodTotal: Double?
    let groupBuy: Bool?
    let groupBuyQuantity: Int?
    let customer: MyOrderCustomer?
    let seller: Seller?
    let orderDetail: String?
    let shippmentCharges: Double?
    let orderNote: String?
    let subTotal, retailTotal, discount: Double?
    let  subWeight: Double?
    let orderID, statusUpdatedAt: String?
    let adminDiscount: Double?
    let vendor: Vendor?
    let store: Store?
    let payableShippment, payable: Double?
    let createdAt, updatedAt: String?
    let orderStatus: OrderStatus?
    let orderItems: [NewOrderItem]?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case paymentMethod, wallet, paymentMethodTotal, groupBuy, groupBuyQuantity, customer, seller, orderDetail, shippmentCharges, orderNote, subTotal, retailTotal, discount, subWeight
        case orderID = "orderId"
        case statusUpdatedAt, adminDiscount, vendor, store, payableShippment, payable
        case createdAt, updatedAt, orderStatus, orderItems
    }
}

// MARK: - Customer
struct MyOrderCustomer: Codable {
    let id: String?
    let wallet: MyOrderWallet?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, googleID, fullname, email: String?
    let createdAt, updatedAt, refCode: String?
    let v: Int?
    let defaultAddress : DefaultAddress?
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case wallet, isEmailVarified, isPhoneVarified, userType, role,email
        case googleID = "googleId"
        case fullname, createdAt, updatedAt, refCode
        case v = "__v"
        case defaultAddress
    }
}

// MARK: - Wallet
struct MyOrderWallet: Codable {
    let balance: Double?
}

// MARK: - OrderItem
struct NewOrderItem: Codable {
    let id: String?
    let adminDiscount: AdminDiscount?
    let discount, adminTotalDiscount: Double?
    let product: Product?
    let quantity: Int?
    let createdAt, updatedAt: String?
    let total, retailTotal: Double?
    let weight: Double?
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case adminDiscount, discount, adminTotalDiscount, product, quantity, createdAt, updatedAt, total, weight, retailTotal
    }
}

struct Product: Codable{
    let featured, onSale, isVariable: Bool?
    let productName, slug: String?
    let mainImage: String?
    let   regularPrice: Double?
    let quantity: Int?
    let price: Double?
    let id: String?
    let salePrice: Double?
    let variants: [Variants]?
   

}

struct Variants: Codable {
    let id: String?
    let featured, onSale: Bool?
    let productName: String?
    let regularPrice, salePrice: Double?
    let  quantity: Int?

    let mainImage: String?
    let slug: String?
    let price: Double?


}

// MARK: - AdminDiscount
struct AdminDiscount: Codable {
    let discountType: String?
    let amount: Double?
}

// MARK: - Product
struct MyOrderProduct: Codable {
    let featured, onSale: Bool?
    let attributes, selectedAttributes: [String]?
    let isVariable: Bool?
    let productType: String?
    let gallery: String?
    let variantGroupBuy: Bool?
    let categoryTree: [String]?
    let onDeal, relief: Bool?
    let videoType, id, productName, slug: String?
    let mainImage: String?
    let active: Bool?
    let description: String?
    let price,  regularPrice, salePrice: Double?
    let quantity: Int?
    let weight: Double?
    let user, createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case featured, onSale, attributes, selectedAttributes, isVariable, productType, gallery, variantGroupBuy, categoryTree, onDeal, relief, videoType
        case id = "_id"
        case productName, slug, mainImage, active, description, price, quantity, regularPrice, salePrice, weight, user, createdAt, updatedAt
    }
}

// MARK: - OrderStatus
struct OrderStatus: Codable {
    let id, name: String?
    let current: Bool?
    let order, createdAt, seller: String?
    let v: Int?
    let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, current, order, createdAt, seller
        case v = "__v"
        case updatedAt
    }
}

// MARK: - Seller
struct Seller: Codable {
    let id: String?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, email, password: String?
    let fullname, phone, createdAt, updatedAt: String?
    let sellerDetail: MyOrderSellerDetail?
    let wallet: Wallet?
    let refCode: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case isEmailVarified, isPhoneVarified, userType, role, email, password, fullname, phone, createdAt, updatedAt, sellerDetail, wallet, refCode
    }
}

// MARK: - SellerDetail
struct MyOrderSellerDetail: Codable {
    let id: String?
    let images: [String]?
    let brandName, description, market, seller: String?
    let createdAt, updatedAt: String?
    let v: Int?
    let address, city, cityCode, country: String?
    let approved: Bool?
    let rrp, alias, costCenterCode: String?
    let costCode: Bool?
    let slug: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case images, brandName, description, market, seller, createdAt, updatedAt
        case v = "__v"
        case address, city, cityCode, country, approved, rrp, alias, costCenterCode, costCode, slug
    }
}

// MARK: - Store
struct Store: Codable {
    let id, brandName, slug: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case brandName, slug
    }
}

// MARK: - Vendor
struct Vendor: Codable {
    let id, email, fullname: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case email, fullname
    }
}




// MARK: - ProductResponse
struct ProductResponse: Codable {
    let results: [ProductResult]?
    let page, limit, totalPages, totalResults: Int?
}

// MARK: - Result
struct ProductResult: Codable {
    let featured, onSale: Bool?
    let attributes: [Attribute]?
    let selectedAttributes: [SelectedAttribute]?
    let isVariable: Bool?
    let productType: String?
    var gallery: [String]?
    let variantGroupBuy: Bool?
    let categoryTree: [String]?
    let onDeal, relief: Bool?
    let videoType, productName, sku, slug: String?
    let user: User?
    let createdAt, updatedAt: String?
//    let sellerDetail: String?
    let v: Int?
    let videoURL: String?
    let active: Bool?
    let categories: Categories?
    var category: Category?
    let description: String?
    let price, quantity, regularPrice, salePrice: Double?
    let weight: Double?
    let mainImage: String?
    let packageInfo: PackageInfo?
    let warranty: Warranty?
    var variants: [Variant]?
    let origin: String?
    var region: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case featured, onSale, attributes, selectedAttributes, isVariable, productType, gallery, variantGroupBuy, categoryTree, onDeal, relief, videoType, productName, sku, slug, user, createdAt, updatedAt
        case v = "__v"
        case videoURL = "videoUrl"
        case active, categories, category, description, price, quantity, regularPrice, salePrice, weight, mainImage, packageInfo, warranty, variants, id, origin, region
    }

    // Custom decoding to handle the `category` and `variants` fields dynamically
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // Decode other fields normally
        featured = try container.decodeIfPresent(Bool.self, forKey: .featured)
        onSale = try container.decodeIfPresent(Bool.self, forKey: .onSale)
        attributes = try container.decodeIfPresent([Attribute].self, forKey: .attributes)
        selectedAttributes = try container.decodeIfPresent([SelectedAttribute].self, forKey: .selectedAttributes)
        isVariable = try container.decodeIfPresent(Bool.self, forKey: .isVariable)
        productType = try container.decodeIfPresent(String.self, forKey: .productType)
        gallery = try container.decodeIfPresent([String].self, forKey: .gallery)
        variantGroupBuy = try container.decodeIfPresent(Bool.self, forKey: .variantGroupBuy)
        categoryTree = try container.decodeIfPresent([String].self, forKey: .categoryTree)
        onDeal = try container.decodeIfPresent(Bool.self, forKey: .onDeal)
        relief = try container.decodeIfPresent(Bool.self, forKey: .relief)
        videoType = try container.decodeIfPresent(String.self, forKey: .videoType)
        productName = try container.decodeIfPresent(String.self, forKey: .productName)
        sku = try container.decodeIfPresent(String.self, forKey: .sku)
        slug = try container.decodeIfPresent(String.self, forKey: .slug)
        user = try container.decodeIfPresent(User.self, forKey: .user)
//        sellerDetail = try container.decodeIfPresent(String.self, forKey: .sellerDetail)
        createdAt = try container.decodeIfPresent(String.self, forKey: .createdAt)
        updatedAt = try container.decodeIfPresent(String.self, forKey: .updatedAt)
        v = try container.decodeIfPresent(Int.self, forKey: .v)
        videoURL = try container.decodeIfPresent(String.self, forKey: .videoURL)
        active = try container.decodeIfPresent(Bool.self, forKey: .active)
        categories = try container.decodeIfPresent(Categories.self, forKey: .categories)
        description = try container.decodeIfPresent(String.self, forKey: .description)
        price = try container.decodeIfPresent(Double.self, forKey: .price)
        quantity = try container.decodeIfPresent(Double.self, forKey: .quantity)
        regularPrice = try container.decodeIfPresent(Double.self, forKey: .regularPrice)
        salePrice = try container.decodeIfPresent(Double.self, forKey: .salePrice)
        weight = try container.decodeIfPresent(Double.self, forKey: .weight)
        mainImage = try container.decodeIfPresent(String.self, forKey: .mainImage)
        packageInfo = try container.decodeIfPresent(PackageInfo.self, forKey: .packageInfo)
        warranty = try container.decodeIfPresent(Warranty.self, forKey: .warranty)
        origin = try container.decodeIfPresent(String.self, forKey: .origin)
        region = try container.decodeIfPresent([String].self, forKey: .region)
        id = try container.decodeIfPresent(String.self, forKey: .id)

        // Custom decode for `variants`
        if let variantsArray = try? container.decode([Variant].self, forKey: .variants) {
            variants = variantsArray
        } else if let _ = try? container.decode(Int.self, forKey: .variants) {
            variants = nil
        } else {
            variants = nil
        }

        // Custom decode for `category`
        if let categoryObject = try? container.decode(Category.self, forKey: .category) {
            category = categoryObject
        } else if let _ = try? container.decode(String.self, forKey: .category) {
            category = nil // Handle cases where category is a string
        } else {
            category = nil
        }
    }
}


// MARK: - Attribute
struct Attribute: Codable {
    var name: String?
    var values: [String]?
}

// MARK: - Categories
struct Categories: Codable {
    let lvl0, lvl1, lvl2: String?
}

// MARK: - Category
struct Category: Codable {
    let gallery: [String]?
    let type: String?
    let attributes: [String]?
    let attributeRequired: Bool?
    let name: String?
    let commission: Int?
    let mainCategory: String?
    let createdAt, updatedAt: String?
    let v: Int?
    let description: String?
    let mainImage: String?
    let slug: String?
    let products: Int?
    let categorySpecs: CategorySpecs?
    let subCategories: [Category]?
    let id: String?
    let deleted: Bool?
    let bannerImage,tree: String?

    enum CodingKeys: String, CodingKey {
        case gallery, type, attributes, attributeRequired, name, commission, mainCategory, createdAt, updatedAt
        case v = "__v"
        case description, mainImage, slug, products, categorySpecs, subCategories, id, deleted, bannerImage,tree
    }
}

// MARK: - CategorySpecs
struct CategorySpecs: Codable {
    let productsCount: Int?
    let active: Bool?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case productsCount, active
        case id = "_id"
    }
}

// MARK: - PackageInfo
struct PackageInfo: Codable {
    let volume: Volume?
    let id: String?
    let weight: Double?

    enum CodingKeys: String, CodingKey {
        case volume
        case id = "_id"
        case weight
    }
}

// MARK: - Volume
struct Volume: Codable {
    let unit: String?
    let length, width, height: Int?
}

// MARK: - User
struct User: Codable {
    let wallet: Wallet?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, email, fullname: String?
    let phone, createdAt, updatedAt: String?
    let v: Int?
    let sellerDetail: SellerDetail?
    let refCode: String?
    let defaultAddress: DefaultAddress?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case wallet, isEmailVarified, isPhoneVarified, userType, role, email, fullname, phone, createdAt, updatedAt
        case v = "__v"
        case sellerDetail, refCode, defaultAddress, id
    }
}

// MARK: - DefaultAddress
struct DefaultAddress: Codable {
    let addressType, localType, address, city: String?
    let cityCode, fullname, phone, province: String?
    let user, createdAt, updatedAt: String?
    let v: Int?
    let country, state, id: String?

    enum CodingKeys: String, CodingKey {
        case addressType, localType, address, city
        case cityCode = "city_code"
        case fullname, phone, province, user, createdAt, updatedAt
        case v = "__v"
        case country, state, id
    }
}

// MARK: - SellerDetail
//struct SellerDetail: Codable {
//    let images: [String]?
//    let country: String?
//    let costCode, approved: Bool?
//    let brandName, description: String?
//    let market: Market?
//    let address, cityCode, city, seller: String?
//    let createdAt, updatedAt, rrp, slug: String?
//    let costCenterCode, alias: String?
//    let v: Int?
//    let lang: Lang?
//    let id: String?
//
//    enum CodingKeys: String, CodingKey {
//        case images, country, costCode, approved, brandName, description, market, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias
//        case v = "__v"
//        case lang, id
//    }
//}

struct SellerDetail: Codable {
    let images: [String]?
    let country: String?
    let costCode, approved: Bool?
    let brandName, description: String?
    let market: Market?
    let address, cityCode, city, seller: String?
    let createdAt, updatedAt, rrp, slug: String?
    let costCenterCode, alias: String?
    let v: Int?
    let lang: Lang?
    var id: String?

    enum CodingKeys: String, CodingKey {
        case images, country, costCode, approved, brandName, description, market, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias
        case v = "__v"
        case lang, id
    }
}

// MARK: - Lang
struct Lang: Codable {
    let ar: Ar?
}

// MARK: - Ar
struct Ar: Codable {
    let brandName, description: String?
}

// MARK: - Market
//struct Market: Codable {
//    let type: ProductTypeEnum?
//    let name, description, createdAt, updatedAt: String?
//    let v: Int?
//    let subMarkets: [String]?
//    let id: String?
//
//    enum CodingKeys: String, CodingKey {
//        case type, name, description, createdAt, updatedAt
//        case v = "__v"
//        case subMarkets, id
//    }
//}
struct Market: Codable {
    let type, name, description, createdAt: String?
    let updatedAt, slug: String?
    let subMarkets: [SubMarket]?
    let id: String?
}
struct SubMarket: Codable {
    let type: String?
    let name, description: String?
    let mainMarket: String?
    let createdAt, updatedAt: String?
    let image: String?
    let subMarkets: [SubMarket]?
    let id: String?
    let v: Int?
    let slug: String?

    enum CodingKeys: String, CodingKey {
        case type, name, description, mainMarket, createdAt, updatedAt, image, subMarkets, id
        case v = "__v"
        case slug
    }
}


// MARK: - Variant
struct Variant: Codable {
    let featured, onSale: Bool?
    let attributes: [Attribute]?
    let selectedAttributes: [SelectedAttribute]?
    let isVariable: Bool?
    let productType: String?
    var gallery: [String]?
    let variantGroupBuy: Bool?
    let categoryTree: [String]?
    let onDeal, relief: Bool?
    let videoType, productName, sku: String?
    let regularPrice, quantity, weight: Double?
    let mainProduct, description, videoURL: String?

    let slug: String?
//    let category: String?
    let categories: Categories?
    let price: Double?
    let salePrice: Double?
    let createdAt, updatedAt: String?
    let mainImage: String?
    let variants: [Variants]?
    let groupBuy, reviews: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case featured, description, onSale,videoURL, salePrice,  attributes, selectedAttributes, isVariable, productType, gallery, variantGroupBuy, categoryTree, onDeal, relief, videoType, productName, sku, regularPrice, quantity, weight, mainProduct, slug, categories, price
        case createdAt, updatedAt, mainImage, variants, groupBuy, reviews, id
    }
}

// MARK: - SelectedAttribute
struct SelectedAttribute: Codable {
    var name, value: String?
}

// MARK: - Warranty
struct Warranty: Codable {
    let warrantyPeriod: WarrantyPeriod?
    let warrantyType, id: String?

    enum CodingKeys: String, CodingKey {
        case warrantyPeriod, warrantyType
        case id = "_id"
    }
}

// MARK: - WarrantyPeriod
struct WarrantyPeriod: Codable {
    let unit: String?
    let tenure: Int?
}







//
struct SellerUpdateResponse: Codable {
    let images: [String]?
    let country: String?
    let costCode, approved: Bool?
    let brandName, description: String?
    let market:  SellerUpdateMarket?
    let address, cityCode, city, seller: String?
    let createdAt, updatedAt, rrp, slug: String?
    let costCenterCode, alias: String?
    let v: Int?
    let lang:  SellerUpdateLang?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case images, country, costCode, approved, brandName, description, market, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias
        case v = "__v"
        case lang, id
    }
}

// MARK: - Lang
struct  SellerUpdateLang: Codable {
    let ar:  SellerUpdateAr?
}

// MARK: - Ar
struct  SellerUpdateAr: Codable {
    let brandName, description: String?
}

// MARK: - Market
struct  SellerUpdateMarket: Codable {
    let type, name, description, createdAt: String?
    let updatedAt: String?
    let v: Int?
    let subMarkets: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case type, name, description, createdAt, updatedAt
        case v = "__v"
        case subMarkets, id
    }
}





struct OrderConfirmedResponse: Codable {
    let name: String?
    let current: Bool?
    let order, createdAt, updatedAt: String?
    let v: Int?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case name, current, order, createdAt, updatedAt
        case v = "__v"
        case id
    }
}


// MARK: - addProductVarient
// MARK: - DataClass
struct addProductVarientDataClass: Codable {
    let featured, onSale: Bool?
    let attributes: [Attribute]?
    let selectedAttributes: [SelectedAttribute]?
    let isVariable: Bool?
    let productType: String?
    let gallery: [String]?
    let variantGroupBuy: Bool?
    let categoryTree: [String]?
    let onDeal, relief: Bool?
    let videoType, productName, sku, slug: String?
    let user: User?
    let sellerDetail, mainProduct, createdAt, updatedAt: String?
    let v: Int?
    let variants, groupBuy, reviews: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case featured, onSale, attributes, selectedAttributes, isVariable, productType, gallery, variantGroupBuy, categoryTree, onDeal, relief, videoType, productName, sku, slug, user, sellerDetail, mainProduct, createdAt, updatedAt
        case v = "__v"
        case variants, groupBuy, reviews, id
    }
}
