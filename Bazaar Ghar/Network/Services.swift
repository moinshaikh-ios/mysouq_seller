//
//  Services.swift
//  RGB
//
//  Created by usamaghalzai on 15/11/2021.
//  Copyright © 2021 usamaghalzai. All rights reserved.
//

  
import Foundation
import Moya

enum Services {
    //MARK: - AUTHENTICATION
    case login(email:String,password:String)
    case shipOrder(order:String,seller:String,shippmentType:String)
    case confirmedOrder(order:String,name:String)
    case sellerDetailsApi(sellerId:String)
    case pricingApi(origin:String,sellerId:String)
    case cities

    case updateSellerApi(sellerId:String,brandName:String,description:String,city:String,address:String,cityCode:String)
    case bankDetails
    case signup(email:String,fullname:String,phone:String,password:String)
    case deleteProdcut(id:String)
    case live(email:String,password:String)
    case addproduct(producName: String)
    case LiveStreaming(videoid:String)
    case bulkProducts(active:Bool,category:String,productIds:[String])
    case auctionById(auctionid:String)
    case dashboard(schedule:String)
    case forgotPassword(email:String)
    case orderCount(seller:String)
    case myOrder(limit:Int,page:Int,sortBy:String)
    case GetProducts(limit:Int,page:Int,sortBy:String,value:String,name:String)
    case videomanagenment(limit:Int,page:Int,userId:String)
    case deletevidoes(userId:String)
    case updateProduct(productid:String,onSale: String,productName:String,description:String,quantity:Int,active:String,weight:Int,sku:String,price:String,regularPrice:String,salePrice:String, attributes: [Attribute], category:String,origin:String,region:[String])
    case updateuserdetail(id:String,fullname:String,email: String,phone:String,password:String,agreement:String)
    case updatebankdetail(id:String,bankName:String,cnic_no: String,bankAccountTitle:String,bankAccountNumber:String)
    case getVideoToken(room:String,token:String)
    case videoRoom(customer:String,notificationId:String,token:String)
    case pushnotificationapi
    case allorderfiltered(limit: Int,page: Int,sortBy: String,status: String)
    case filteredproduct(sortBy: String, productName: String, onSale: Bool, active: Bool, limit: Int, page: Int)
    case category(limit:Int,page:Int,sortBy:String)
    case liveStreamAPI(productsId: [String], title: String, token:String, userId:String, image:String, description:String, categories:[String], pin:Bool)
 
    case videosearch(name:String,value:String,userId:String,page:String,limit:String)
    case signatureToken(token:String)
    case deleteVarintProduct(id:String)
    case addProductVarients(productName:String,mainProduct:String)
    case updateProductVarients(productid:String,onSale:Bool,mainProduct:String,selectedAttributes:[SelectedAttribute],isVariable:Bool,productType:String,productName:String,sku:String,salePrice:Int,quantity:Int,weight:Int,regularPrice:Int)
    case deleteAccount(userId: String, status:String)
    case createstore(brandName:String,description:String,city:String,address:String,cityCode:String,categories:[String])
    case getcategories(limit:Int,platform:String )
    case getprovince(countryCode:String,language:String,checkCache:Bool)
    case createBank(bankAccountNumber:String,bankAccountTitle:String,bankName:String,cnic_no:String,seller:String)
    case getAllCategories
    case singleproductdetail(productid:String)
    case editproductdetail(productid:String)


}

extension Services: TargetType, AccessTokenAuthorizable {
    var baseURL: URL {
        switch self {
        case .LiveStreaming:
            return AppConstants.API.videoManagement
        case .orderCount:
            return AppConstants.API.baseURL
        case .videomanagenment,.videosearch , .deletevidoes, .getVideoToken ,.videoRoom, .liveStreamAPI,.signatureToken:
            return AppConstants.API.videoManagement
        case .getAllCategories:
            return AppConstants.API.baseURLSearchProduct
        case .GetProducts:
            return AppConstants.API.baseURLV2
        default:
            return AppConstants.API.baseURL
        }
    }
    
    var path: String {
        switch self {
        case .signatureToken:
            return "vod/token"
        case .pricingApi:
            return "setting/prices"
        case .login:
            return "auth/login"
        case .bankDetails:
            return "sellerConfidentialDetail/current"
        case .createBank:
            return "sellerConfidentialDetail"
        case let .sellerDetailsApi(sellerId):
            return "sellerDetail/\(sellerId)"
        case let .updateSellerApi(sellerId,brandName,city,cityCode,address,description):
            return "sellerDetail/\(sellerId)"
        case let .updatebankdetail(id, bankName, cnic_no, bankAccountTitle, bankAccountNumber):
            return "sellerConfidentialDetail/\(id)"
        case .signup:
            return "auth/createSeller"
        case .shipOrder:
            return "shippment"
        case .cities:
            return "address/cities"
        case .dashboard:
            return "main/v1/auctions"
        case .pushnotificationapi:
            return "push-notification"
        case .addproduct:
            return "products"
        case let .deleteProdcut(id):
                return "products/\(id)"
        case let .LiveStreaming(videoid):
            return videoid + "/live"
        case let .auctionById(auctionid):
            return "main/v1/auctions/\(auctionid)"
        case .forgotPassword:
            return "auth/forgot-password"
        case .orderCount:
            return "stats/ordercount"
        case .myOrder:
            return "order/sellerOrders"
        case .GetProducts:
            return "products/sellerProducts"
        case .confirmedOrder:
            return "orderStatus"
        case .videomanagenment:
            return "getrecordedvideobyuserid"
        case let .updateProduct(productid, onSale, productName, description, quantity, active, weight, sku, price, regularPrice,salePrice, attributes, category,origin,region):
            return "products/\(productid)"
        case let .deletevidoes(userId):
            return "\(userId)"
        case let .updateuserdetail(id, fullname, email, phone, password ,agreement):
            return "users/\(id)"
        case  .getVideoToken:
            return "videoCall/token"
        case  .videoRoom:
            return "videoCall"
        case  .allorderfiltered:
            return "order/sellerOrders"
        case  .filteredproduct , .addProductVarients:
            return "products"
        case  .category:
            return "categories"
        case .bulkProducts:
            return "products/bulk"
        case .liveStreamAPI:
            return "schedule"
        case .videosearch:
            return "getrecordedvideobyuserid"
        case let .deleteVarintProduct(id):
            return "products/\(id)"
        case let .updateProductVarients(productid,onSale,mainProduct,selectedAttributes,isVariable,productType,productName,sku,salePrice,quantity,weight,regularPrice):
            return "products/\(productid)"
        case let .deleteAccount(userId, status):
            return "users/status/\(userId)"
        case .createstore:
            return "sellerDetail"
        case .getcategories:
            return "categories"
        case .getprovince:
            return "shop-china/address"
        case .getAllCategories:
            return "categories/all-categories"
            
            
        case let .singleproductdetail(productid):
            return "products/getproductbySlug/variants/\(productid)"
            
        case let .editproductdetail(productid):
            return "products/\(productid)"
        default:
            return ""
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .videosearch,.myOrder,.GetProducts,.auctionById,.sellerDetailsApi,.allorderfiltered,.orderCount,.videomanagenment,.filteredproduct,.dashboard,.bankDetails, .category,.getcategories,.cities,.getprovince,.getAllCategories,.pricingApi,.singleproductdetail,.editproductdetail:
            return .get
        case .updateProduct,.bulkProducts,.updateuserdetail,.updateSellerApi,.updatebankdetail,.LiveStreaming,.updateProductVarients,.deleteAccount:
            return.patch
        case .deleteProdcut,.deletevidoes, .deleteVarintProduct:
            return .delete
//        case .sendPasswordResetLink,.getCompanyDetail,.getUser,.GetDownloadPDF:
//              return .put
        
        default:
            return .post
        }
    }
    
    var sampleData: Data {
        return Data()
    }
    
    var task: Task {
        switch self {
        case let .login(email,password):
            return .requestParameters(parameters: ["email": email,"password": password], encoding: JSONEncoding.default)
        case let .shipOrder(order: order, seller: seller, shippmentType:shippmentType ): return .requestParameters(parameters: ["order": order,"seller": seller,"shippmentType": shippmentType], encoding: JSONEncoding.default)
        case let .signatureToken(token):
            return .requestParameters(parameters: ["token": token], encoding: JSONEncoding.default)
        
        case let  .signup(email,fullname,phone,password):
            return .requestParameters(parameters: ["email": email,"fullname": fullname,"phone": phone,"password": password], encoding: JSONEncoding.default)
          case  let .confirmedOrder(order,name):
            return .requestParameters(parameters: ["order": order,"name": name], encoding: JSONEncoding.default)
        case let .forgotPassword(email: email):
            return .requestParameters(parameters: ["email": email], encoding: JSONEncoding.default)
        case let .orderCount(seller:seller):
            return .requestParameters(parameters: ["seller" : seller], encoding: URLEncoding.default)
        case let .addproduct(productName):
            return .requestParameters(parameters: ["productName": productName], encoding: JSONEncoding.default)
        case let  .myOrder(limit, page, sortBy):
            return .requestParameters(parameters: ["limit": limit,"page": page,"sortBy": sortBy], encoding: URLEncoding.default)
        case let  .getcategories(limit, platform):
            return .requestParameters(parameters: ["limit": limit,"platform": platform], encoding: URLEncoding.default)
        case let  .GetProducts(limit,page,sortBy,value,name):
            if value == "" {
                return .requestParameters(parameters: ["limit": limit,"page": page,"sortBy": sortBy], encoding: URLEncoding.default)

            }else {
                return .requestParameters(parameters: ["limit": limit,"page": page,"sortBy": sortBy,"value": value, "name": name], encoding: URLEncoding.default)
            }
        case let  .videomanagenment(limit,page,userId):
            return .requestParameters(parameters: ["limit": limit,"page": page,"userId": userId], encoding: URLEncoding.default)
        case let  .updateProduct(productid, onSale, productName, description, quantity, active, weight, sku, price, regularPrice, salePrice, attributes, category,origin,region):
            let encodedAttributes: [[String: Any]] = attributes.map { attribute in
                    return [
                        "name": attribute.name ?? "",
                        "values": attribute.values ?? []
                    ]
                }
            var parameters: [String: Any] = [:]
            var onSaleS:Bool?
            var activee:Bool?
            if onSale == "true" {
                onSaleS = true
            }else {
                onSaleS = false
            }
            if active == "true" {
                activee = true
            }else {
                activee = false
            }
            if(salePrice != ""){
                parameters = [
                       "attributes": encodedAttributes,
                       "category": category,
                       "description": description,
                       "active": activee ?? false,
                       "onSale": onSaleS ?? false,
                       "isVariable": true,
                       "productName": productName,
                       "quantity": quantity,
                       "regularPrice": regularPrice,
                       "salePrice": salePrice,
                       "sku": sku,
                       "weight": weight,
                       "origin": origin,
                       "region": region
                   ]
            }else{
                parameters = [
                       "attributes": encodedAttributes,
                       "category": category,
                       "description": description,
                       "active": activee ?? false,
                       "onSale": onSaleS ?? false,
                       "isVariable": true,
                       "productName": productName,
                       "quantity": quantity,
                       "regularPrice": regularPrice,
                       "sku": sku,
                       "weight": weight,
                       "origin": origin,
                       "region": region
                   ]
            }
           
        
            return .requestParameters(parameters:parameters, encoding: JSONEncoding.default)
        case let  .updateuserdetail(id,fullname, email, phone, password ,agreement):
            if agreement == "true" {
                return .requestParameters(parameters: ["agreement": true], encoding: JSONEncoding.default)
            }else {
                if email == "" && phone == "" {
                    return .requestParameters(parameters: ["fullname": fullname,"password": password], encoding: JSONEncoding.default)
                }else if phone == "" && email != "" {
                    return .requestParameters(parameters: ["fullname": fullname,"email": email,"password": password], encoding: JSONEncoding.default)
                }else if phone != "" && email == "" {
                    return .requestParameters(parameters: ["fullname": fullname,"phone": phone,"password": password], encoding: JSONEncoding.default)
                } else {
                    return .requestParameters(parameters: ["fullname": fullname,"email": email,"phone": phone,"password": password], encoding: JSONEncoding.default)
                }
            }
        case let  .bulkProducts(active, category, productIds):
            let parameters: [String: Any] = [
                    "data": [
                        "active": active,
                        "category": category
                         ],
                        "productsId": productIds
                ]
            return .requestParameters(parameters: parameters, encoding: JSONEncoding.default)
        case let  .updateSellerApi(sellerid,brandName,city,cityCode,address,description):
            return .requestParameters(parameters: ["brandName": brandName,"city": city,"cityCode": cityCode,"address": address,"description":description], encoding: JSONEncoding.default)
        case let  .updatebankdetail(id, bankName, cnic_no, bankAccountTitle, bankAccountNumber):
            return .requestParameters(parameters: ["bankName": bankName,"cnic_no": cnic_no,"bankAccountTitle": bankAccountTitle,"bankAccountNumber": bankAccountNumber], encoding: JSONEncoding.default)
        case let  .createBank(bankAccountNumber, bankAccountTitle, bankName, cnic_no, seller):
            return .requestParameters(parameters: ["bankAccountNumber": bankAccountNumber,"bankAccountTitle": bankAccountTitle,"bankName": bankName,"cnic_no": cnic_no,"seller":seller], encoding: JSONEncoding.default)

        case let  .getVideoToken(room , token):
            return .requestParameters(parameters: ["room": room,"token": token], encoding: JSONEncoding.default)
        case let  .videoRoom(customer, notificationId, token):
            return .requestParameters(parameters: ["customer": customer,"notificationId": notificationId,"token":token], encoding: JSONEncoding.default)
        case let  .pricingApi(origin,sellerId):
            return .requestParameters(parameters: ["origin": origin,"sellerId":sellerId], encoding: URLEncoding.default)
            
        case  .pushnotificationapi:
            return .requestParameters(parameters: ["token": AppDefault.FcmToken ?? "","userId": AppDefault.userId ?? "","app": "seller"], encoding: JSONEncoding.default)
            
        case let  .allorderfiltered(limit, page, sortBy,status):
            return .requestParameters(parameters: ["limit": limit,"page": page,"sortBy": sortBy,"status":status], encoding: URLEncoding.default)
        case let  .filteredproduct(sortBy, productName, onSale, active, limit, page):
            return .requestParameters(parameters: ["sortBy": sortBy,"productName": productName,"onSale": onSale,"active":active,"limit":limit,"page":page], encoding: URLEncoding.init(boolEncoding: .literal))
        case let  .category(limit, page, sortBy):
            return .requestParameters(parameters: ["limit": limit,"page": page,"sortBy":sortBy], encoding: URLEncoding.default)
        case let  .liveStreamAPI(productsId, title, token, userId, image, description, categories, pin):
            return .requestParameters(parameters: ["productsId": productsId,"title": title,"token":token,"userId":userId,"image":image,"description":description,"categories":categories,"pin":pin], encoding: JSONEncoding.default)
        case let  .videosearch(name, value, userId, page, limit):
            return .requestParameters(parameters: ["name": name,"value": value,"userId":userId,"page":page,"limit":limit], encoding: URLEncoding.default)
        case let  .addProductVarients(productName, mainProduct):
            return .requestParameters(parameters: ["productName": productName,"mainProduct": mainProduct], encoding: JSONEncoding.default)
        case let .getprovince(countryCode, language, checkCache):
            return .requestParameters(parameters: ["countryCode": countryCode,"language": language], encoding: URLEncoding.default)
            
        case let  .updateProductVarients(productid, onSale, mainProduct, selectedAttributes, isVariable, productType, productName, sku, salePrice, quantity, weight, regularPrice):
            let selectedAttributes: [[String: Any]] = selectedAttributes.map { selectedAttributes in
                    return [
                        "name": selectedAttributes.name ?? "",
                        "value": selectedAttributes.value ?? ""
                    ]
                }
               let parameters: [String: Any] = [
//                   "productid": productid,
                   "onSale": onSale,
                   "mainProduct": mainProduct,
                   "selectedAttributes": selectedAttributes,
                   "isVariable": isVariable,
                   "productType": productType,
                   "productName": productName,
                   "sku": sku,
                   "salePrice": salePrice,
                   "quantity": quantity,
                   "weight": weight,
                   "regularPrice": regularPrice
               ]
            return .requestParameters(parameters:parameters, encoding: JSONEncoding.default)
        case let  .deleteAccount(userId, status):
            return .requestParameters(parameters: ["status": status], encoding: JSONEncoding.default)
        case let .createstore(brandName, description, city, address, cityCode,categories):
            return .requestParameters(parameters: ["brandName": brandName,"description": description,"city": city,"address": address,"cityCode": cityCode, "categories" : categories], encoding: JSONEncoding.default)
        default:
            return .requestPlain
        }
    }

    
    var headers: [String: String]? {
        switch self{
        default:  return [
                "Content-type": "application/json",
                "accept":"*/*",
                "Retry-After": "3600"
            ]
            
        }
        
     
    }
    
    var authorizationType: AuthorizationType {
        switch self{
        case .login ,.category , .signatureToken:
            return .none
        case .signup:
            return .none
        case .dashboard:
            return .none
        case .forgotPassword , .getVideoToken, .videoRoom ,.getprovince,.getAllCategories
            :
            return .none
        default:
            return .bearer
        }
    }
    
    var validationType: ValidationType{
        return .successCodes
    }
}



