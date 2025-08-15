
import Foundation
import SwiftyJSON


// MARK: - DataClass
struct Videomanagement: Codable {
    let results: [VideomanagementResult]?
    let page, limit, totalPages, totalResults: Int?
}

// MARK: - Result
struct VideomanagementResult: Codable {
    let yt: Yt?
    let productsID: [String]?
    let totalViews, liveViews, fbViews: Int?
    let suspension: String?
    let featured, updatedURL: Bool?
    let categories: [String]?
    let fbID: String?
    let service: String?
    let duration: Double?
    let fbTotalViews: Int?
    let pin: Bool?
    let livePlatforms: [String]?
    let videoType: String?
    let simulcast: String?
    let streamingURL, shortVideoURL: String?
    let userID: String?
    let title: String?
    let slotStatus: String?
    let slug: String?
    let userName: String?
    let brandName: String?
    let city: String?
    let brandID: String?
    let thumbnail: String?
    let description: String?
    let storeSlug: String?
    let fileID: String?
    let socialPlatforms: [SocialPlatform]?
    let createdAt: String?
    let like: Int?
    let id: String?
    let mbrURL: String?

    enum CodingKeys: String, CodingKey {
        case yt
        case productsID = "productsId"
        case totalViews, liveViews, fbViews, suspension, featured
        case updatedURL = "updatedUrl"
        case categories
        case fbID = "fbId"
        case service, duration, fbTotalViews, pin, livePlatforms, videoType, simulcast
        case streamingURL = "streamingUrl"
        case shortVideoURL = "shortVideoUrl"
        case userID = "userId"
        case title, slotStatus, slug, userName, brandName, city
        case brandID = "brandId"
        case thumbnail, description, storeSlug
        case fileID = "fileId"
        case socialPlatforms, createdAt, like, id
        case mbrURL = "mbrUrl"
    }
}


// MARK: - Yt
struct Yt: Codable {
    let views: Int?
}
// MARK: - VideoDeleteResponse
struct SocialPlatform: Codable {
    let views, liveViews: Int?
    let videoType, id, type, date: String?

    enum CodingKeys: String, CodingKey {
        case views, liveViews, videoType
        case id = "_id"
        case type, date
    }
}

    
 //CreateStore
struct CreateStore: Codable {
    let images: [String]?
    let country: String?
    let costCode, approved: Bool?
    let brandName, description, address, cityCode: String?
    let city, seller, createdAt, updatedAt: String?
    let rrp, slug, costCenterCode, alias: String?
    let v: Int?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case images, country, costCode, approved, brandName, description, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias
        case v = "__v"
        case id
    }
}


// SellerDetailsUpdateResponse
struct SellerResponse: Codable {
    let images: [String]?
    let country: String?
    let costCode, approved: Bool?
    let brandName, description: String?
    let market: String?
    let address, cityCode, city, seller,logo: String?
    let createdAt, updatedAt, rrp, slug: String?
    let costCenterCode, alias: String?
    let v: Int?
    let products, followers: Followers?
    let lang: SellerDetailsLang?
    let videos: Videos?
    let id: String?
    let categories: [Category]?

    enum CodingKeys: String, CodingKey {
        case images, country, costCode, approved, brandName, description, market, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias,logo
        case v = "__v"
        case lang, id, products, followers,videos,categories
      
    }
}
struct Videos: Codable {
    let data: VideosData?
    let status: Int?
    let message: String?
}

struct VideosData: Codable {
    let count: Int?
}

struct Followers: Codable {
    let id: String?
    let count: Int?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case count
    }
}

// MARK: - Lang
struct SellerDetailsLang: Codable {
    let ar: SellerDetailsAr?
}

// MARK: - Ar
struct SellerDetailsAr: Codable {
    let brandName, description: String?
}

// MARK: - Market
struct SellerDetailsMarket: Codable {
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



// CHAT RESPONSE


// MARK: - Result
class notificationmodel {
    var brandName, descriptions, fullname, id: String?
    var sellerID, sendTo, type: String?
    var unread: Int?
    var userID: String?
    var action: String?

    init(jsonData : JSON?) {
  
        brandName = jsonData?["brandName"].stringValue ?? ""
        descriptions = jsonData?["description"].stringValue ?? ""
     
      fullname = jsonData?["fullname"].stringValue ?? ""
        id = jsonData?["id"].stringValue ?? ""
        sellerID = jsonData?["sellerId"].stringValue ?? ""
        sendTo = jsonData?["sendTo"].string ?? ""
        type = jsonData?["type"].stringValue ?? ""
        unread = jsonData?["unread"].intValue ?? 0
        userID = jsonData?["userId"].stringValue ?? ""
        action = jsonData?["action"].stringValue ?? ""
    }
}


//class PMsg {
//  var unreadCount : Int?
//  var idarray:PMsgMaain?
//  init(jsonData : JSON?) {
//    let obj = jsonData?["_id"].dictionaryObject
//    let charData_ = PMsgMaain(jsonData: JSON(jsonData?["_id"]))
//     self.unreadCount = jsonData?["unreadCount"].intValue
//    self.idarray = charData_
//   }
//}
//class PMsgMaain {
//  var _id : String!
//  var customerName : String!
//  var chat = [Pchat]()
//  var sellerId: String!
//  var updatedAt: String
//  var createdAt: String
//  var brandName: String
//  var customerId:String?
//  var storeId:String?
//  init(jsonData : JSON?) {
//    var chartDataArray = [Pchat]()
//    for obj in (jsonData?["chat"].arrayValue)! {
//      let charData_ = Pchat(jsonData: JSON(obj))
//      chartDataArray.append(charData_)
//    }
//    _id = jsonData?["_id"].stringValue ?? ""
//    customerName = jsonData?["customerName"].stringValue ?? ""
//    self.chat = chartDataArray
//    sellerId = jsonData?["sellerId"].stringValue ?? ""
//    updatedAt = jsonData?["updatedAt"].stringValue ?? ""
//    createdAt = jsonData?["createdAt"].stringValue ?? ""
//    brandName = jsonData?["brandName"].string ?? ""
//    customerId = jsonData?["customerId"].stringValue ?? ""
//    storeId = jsonData?["storeId"].stringValue ?? ""
//  }
//}
//  class Pchat {
//    var _id : String!
//    var unread : Bool!
//    var roomId : String!
//    var contentType: String!
//    var receiverId: String
//    var message: String
//    var date: String
//    init(jsonData:JSON) {
//      _id = jsonData["_id"].stringValue
//      unread = jsonData["unread"].boolValue
//      roomId = jsonData["roomId"].stringValue
//      contentType = jsonData["contentType"].stringValue
//      receiverId = jsonData["receiverId"].stringValue
//      message = jsonData["message"].stringValue
//      date = jsonData["date"].string ?? ""
//    }
//  }


// Root class for PMsg
struct PMsg: Codable {
    let unreadCount: Int?
    let idarray: PMsgMaain?
    
    enum CodingKeys: String, CodingKey {
        case unreadCount
        case idarray = "_id"
    }
}

// Nested class for PMsgMaain
struct PMsgMaain: Codable {
    let id: String?
    let customerName: String?
//    let chat: Pchat?
    let sellerId: String?
    let updatedAt: String?
    let createdAt: String?
    let brandName: String?
    let customerId: String?
    let storeId: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case customerName
//        case chat
        case sellerId
        case updatedAt
        case createdAt
        case brandName
        case customerId
        case storeId
    }
}

// Nested class for Pchat
struct Pchat: Codable {
    let id: String?
    let unread: Bool?
    let roomId: String?
    let contentType: String?
    let receiverId: String?
    let message: String?
    let date: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case unread
        case roomId
        case contentType
        case receiverId
        case message
        case date
    }
}



//class PuserMainModel {
//  var roomId : String!
//  var messages : PuserModel!
//   
//  init(jsonData:JSON?) {
//      roomId = jsonData?["roomId"].stringValue
//     
//   
//let charData_ = PuserModel(jsonData:  JSON(jsonData?["messages"]))
//    
//      messages = charData_
//  }
//}
//
//
//
//
//
//
//class PuserModel {
//  var limit : Int!
//  var page : Int!
//    var chat = [Pusermessage]()
//
//
//
//    
//    
//  init(jsonData:JSON?) {
//      
//      var chartDataArray = [Pusermessage]()
//      for obj in (jsonData?["results"].arrayValue)! {
//        let charData_ = Pusermessage(jsonData: JSON(obj))
//        chartDataArray.append(charData_)
//      }
//      
//      
//      limit = jsonData?["limit"].intValue
//      page = jsonData?["page"].intValue
//      chat = chartDataArray
//  }
//}
//
//
//
//
//
//
//
//
//
//
//class Pusermessage {
//  var contentType : String!
//  var date : String!
//
//  var id: String!
//    var multimedia: String!
// 
//  var message: String!
//  var receiverId: String!
//  var roomId: String!
//    var unread: Int!
//
//    
//    
//  init(jsonData:JSON?) {
//      
//      var chartDataArray = [String]()
//      for obj in (jsonData?["multimedia"].arrayValue)! {
//       
//          chartDataArray.append(obj.rawString() ?? "")
//      }
//      
//      
//      
//      
//      
//      contentType = jsonData?["contentType"].stringValue
//      date = jsonData?["date"].stringValue
//      id = jsonData?["id"].stringValue
//      message = jsonData?["message"].stringValue
//      multimedia = chartDataArray.first
//      receiverId = jsonData?["receiverId"].stringValue
//      roomId = jsonData?["roomId"].stringValue
//      unread = jsonData?["unread"].intValue
//  }
//}




struct PuserMainModel: Codable {
    var roomId: String?
    var messages: PuserModel?

    enum CodingKeys: String, CodingKey {
        case roomId
        case messages
    }
}

struct PuserModel: Codable {
    var limit: Int?
    var page: Int?
    var chat: [Pusermessage]?

    enum CodingKeys: String, CodingKey {
        case limit, page
        case chat = "results" // Map "results" to "chat"
    }
}

struct Pusermessage: Codable {
    var contentType: String?
    var date: String?
    var id: String?
    var multimedia: [String]?
    var message: String?
    var receiverId: String?
    var roomId: String?
    var unread: Bool?

    enum CodingKeys: String, CodingKey {
        case contentType, date, id, message, multimedia, receiverId, roomId, unread
    }
}




 // sellerdetails respinse


struct ShipmentDetailsResponse: Codable {
    let order: ShipmentOrder?
    let shippmentType: String?
    let seller: ShipSeller?
    let createdAt, updatedAt, shippmentID: String?
    let v: Int?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case order, shippmentType, seller, createdAt, updatedAt
        case shippmentID = "shippmentId"
        case v = "__v"
        case id
    }
}
struct ShipmentOrder: Codable {
    let orderItems: [ShipOrderItem]?
    let paymentMethod: String?
    let wallet: Bool?
    let paymentMethodTotal: Double?
    let groupBuy: Bool?
    let groupBuyQuantity: Int?
    let customer: ShipmentCustomer?
    let seller: ShipSeller?
    let orderDetail: String?
    let shippmentCharges: Double?
    let address: ShipAddress?
    let orderNote: String?
    let orderAddress: ShipOrderAddress?
    let subTotal, retailTotal, discount, subWeight: Double?
    let orderID, statusUpdatedAt: String?
    let adminDiscount: Double?
    let vendor: Vendor?
    let store: ShipStore?
    let payableShippment, payable: Double?
    let orderStatus: ShipOrderStatus?
    let v: Int?
    let createdAt, updatedAt: String?
//    let orderStatuses : [String]?
//    let consignmentNo : [String]?
    let  rrp: [String]?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case orderItems, paymentMethod, wallet, paymentMethodTotal, groupBuy, groupBuyQuantity, customer, seller, orderDetail, shippmentCharges, address, orderNote, orderAddress, subTotal, retailTotal, discount, subWeight
        case orderID = "orderId"
        case statusUpdatedAt, adminDiscount, vendor, store, payableShippment, payable, orderStatus
        case v = "__v"
        case createdAt, updatedAt
//        case consignmentNo = "consignment_no"
        case rrp, id
    }
}

// MARK: - Address
struct ShipAddress: Codable {
    let localType, address, city, fullname: String?
    let phone, id: String?
}

// MARK: - Customer
struct ShipmentCustomer: Codable {
    let origin: ShipOrigin?
    let wallet: ShipWallet?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, googleID, fullname: String?
    let createdAt, updatedAt, refCode: String?
    let v: Int?
    let email: String?
    let defaultAddress: ShipDefaultAddress?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case origin, wallet, isEmailVarified, isPhoneVarified, userType, role
        case googleID = "googleId"
        case fullname, createdAt, updatedAt, refCode
        case v = "__v"
        case email, defaultAddress, id
    }
}

struct ShipDefaultAddress: Codable {
    let addressType, localType, address: String?
    let addressLine2: String?
    let city, cityCode, fullname, phone: String?
    let province: String?
    let zipCode: Int?
    let user, createdAt, updatedAt: String?
    let v: Int?
    let id: String?
    let country, state: String?
    let lang: ShipDefaultAddressLang?

    enum CodingKeys: String, CodingKey {
        case addressType, localType, address
        case addressLine2 = "addressLine_2"
        case city
        case cityCode = "city_code"
        case fullname, phone, province, zipCode, user, createdAt, updatedAt
        case v = "__v"
        case id, country, state, lang
    }
}

// MARK: - DefaultAddressLang
struct ShipDefaultAddressLang: Codable {
    let ar: ShipPurpleAr?
}
struct ShipPurpleAr: Codable {
    let name: String?
}

struct ShipOrigin: Codable {
    let source, version: String?
}

// MARK: - Wallet
struct ShipWallet: Codable {
    let balance: Double?
}

// MARK: - OrderItem
struct ShipOrderItem: Codable {
    let adminDiscount: ShipAdminDiscount?
    let discount, adminTotalDiscount: Double?
    let product: ShipProduct?
    let quantity: Int?
    let createdAt, updatedAt: String?
    let total, weight, retailTotal: Double?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case adminDiscount, discount, adminTotalDiscount, product, quantity, createdAt, updatedAt, total, weight, retailTotal
        case id
    }
}

// MARK: - Seller
struct ShipSeller: Codable {
    let wallet: ShipWallet?
    let isEmailVarified, isPhoneVarified: Bool?
    let userType, role, email, fullname: String?
    let phone, createdAt, updatedAt: String?
    let v: Int?
    let sellerDetail: ShipSellerDetail?
    let refCode: String?
    let defaultAddress: ShipDefaultAddress?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case wallet, isEmailVarified, isPhoneVarified, userType, role, email, fullname, phone, createdAt, updatedAt
        case v = "__v"
        case sellerDetail, refCode, defaultAddress, id
    }
}


struct ShipOrderAddress: Codable {
    let addressType, localType, address, city: String?
    let cityCode, fullname, phone, province: String?
    let user, id: String?

    enum CodingKeys: String, CodingKey {
        case addressType, localType, address, city
        case cityCode = "city_code"
        case fullname, phone, province, user, id
    }
}


struct ShipStore: Codable {
    let id, brandName, slug: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case brandName, slug
    }
}


struct ShipSellerDetail: Codable {
    let images: [String]?
    let country: String?
    let costCode, approved: Bool?
    let brandName, description: String?
    let market: ShipMarket?
    let address, cityCode, city, seller: String?
    let createdAt, updatedAt, rrp, slug: String?
    let costCenterCode, alias: String?
    let v: Int?
    let lang: ShipSellerDetailLang?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case images, country, costCode, approved, brandName, description, market, address, cityCode, city, seller, createdAt, updatedAt, rrp, slug, costCenterCode, alias
        case v = "__v"
        case lang, id
    }
}

struct ShipOrderStatus: Codable {
    let name: String?
    let current: Bool?
    let order, createdAt, seller: String?
    let v: Int?
    let updatedAt, id: String?

    enum CodingKeys: String, CodingKey {
        case name, current, order, createdAt, seller
        case v = "__v"
        case updatedAt, id
    }
}


// MARK: - AdminDiscount
struct ShipAdminDiscount: Codable {
    let discountType: String?
    let amount: Int?
}


struct ShipProduct: Codable {
    let featured, onSale: Bool?
    let attributes, selectedAttributes: [String]?
    let isVariable: Bool?
    let productType: String?
    let gallery: [String]?
    let variantGroupBuy: Bool?
    let categoryTree: [String]?
    let onDeal, relief: Bool?
    let videoType, productName, slug: String?
    let active: Bool?
    let description: String?
    let price, quantity, regularPrice, salePrice: Double?
    let weight: Int?
    let mainImage: String?
    let user: ShipSeller?
    let createdAt, updatedAt, id: String?
}

struct ShipSellerDetailLang: Codable {
    let ar: FluffyAr
}



// MARK: - Market
struct ShipMarket: Codable {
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

struct FluffyAr: Codable {
    let brandName, description: String?
}


// MARK: - RoomVideoDataClass

struct RoomVideoDataClass: Codable {
    let duration: Int?
    let platform, customer, status, notificationID: String?
    let videoCallID, createdAt, id: String?

    enum CodingKeys: String, CodingKey {
        case duration
        case platform = "Platform"
        case customer, status
        case notificationID = "notificationId"
        case videoCallID = "videoCallId"
        case createdAt, id
    }
    
}








// MARK: - liveStreamingDataModel
struct liveStreamingDataModel: Codable {
    let slot: Slot?
    let streaming: Streaming?
}

struct Slot: Codable {
    let rtmpURL, secretKey: String?
    let hls: String?
    let uid: String?

    enum CodingKeys: String, CodingKey {
        case rtmpURL = "rtmpUrl"
        case secretKey, hls, uid
    }
}

// MARK: - Streaming
struct Streaming: Codable {
    let yt: Yt?
    let productsID: [String]?
    let totalViews, liveViews, fbViews: Int?
    let suspension: String?
    let featured, updatedURL: Bool?
    let categories: [String]?
    let fbID: String?
    let service: String?
    let duration, fbTotalViews: Int?
    let pin: Bool?
    let livePlatforms: [String]?
    let videoType, simulcast, title, userID: String?
    let description, slug: String?
    let thumbnail: String?
    let userName, brandName: String?
    let brandImage: String?
    let brandSlug, brandID, storeSlug: String?
    let hashes: Hashes?
    let scheduleID, slotStatus: String?
    let socialPlatforms: [SocialPlatform]?
    let createdAt: String?
    let like: Int?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case yt
        case productsID = "productsId"
        case totalViews, liveViews, fbViews, suspension, featured
        case updatedURL = "updatedUrl"
        case categories
        case fbID = "fbId"
        case service, duration, fbTotalViews, pin, livePlatforms, videoType, simulcast, title
        case userID = "userId"
        case description, slug, thumbnail, userName, brandName, brandImage, brandSlug
        case brandID = "brandId"
        case storeSlug, hashes
        case scheduleID = "scheduleId"
        case slotStatus, socialPlatforms, createdAt, like, id
    }
}

// MARK: - Hashes
struct Hashes: Codable {
    let liveHash, playHash: String?
}

// MARK: - VideoCallResponse
struct VideoCallResponse: Codable {
    let duration: Int?
    let platform, customer, seller, status: String?
    let store, notificationID, videoCallID, createdAt: String?
    let socketid: String?

    enum CodingKeys: String, CodingKey {
        case duration
        case platform = "Platform"
        case customer, seller, status, store
        case notificationID = "notificationId"
        case videoCallID = "videoCallId"
        case createdAt
        case socketid = "id"
    }
}

// MARK: - SocialPlatform
//struct SocialPlatform: Codable {
//    let views, liveViews: Int?
//    let videoType, id, type, date: String?
//
//    enum CodingKeys: String, CodingKey {
//        case views, liveViews, videoType
//        case id = "_id"
//        case type, date
//    }
//}

//// MARK: - Yt
//struct Yt: Codable {
//    let views: Int?
//}
