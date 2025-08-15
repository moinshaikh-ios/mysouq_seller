//
//  Services.swift
//  RGB
//
//  Created by usamaghalzai on 15/11/2021.
//  Copyright © 2021 usamaghalzai. All rights reserved.
//

import Moya
import Foundation
import GooglePlaces
import AVFAudio
import UIKit




class APIServices{
    
    static let placeClient = GMSPlacesClient()
    
    class  func createRequest(url: URL) -> URLRequest {
        var request = URLRequest(url: url, timeoutInterval: Double.infinity)
        let token = UserDefaults.standard.string(forKey:AppDefault.accessToken) ?? ""
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        return request
    }
    class func pretty_function(_ file: String = #file, function: String = #function, line: Int = #line) {
        
        let fileString: NSString = NSString(string: file)
        if Thread.isMainThread {
            print("file:\(fileString.lastPathComponent) function:\(function) line:\(line) [M]")
        } else {
            print("file:\(fileString.lastPathComponent) function:\(function) line:\(line) [T]")
        }
    }
    
    class func login(email:String, password:String,completion:@escaping(APIResult<UserData>)->Void){
        Provider.services.request(.login(email: email, password: password)) { result in
            do{
                
                let user: UserData = try result.decoded(keypath: "data")
                
                CurrentUser.shared = user.user
                AppDefault.accessToken = user.tokens?.access?.token ?? ""
                AppDefault.userId = user.user?.id ?? ""
                
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func deleteRecordedVideo(userId:String,completion:@escaping(APIResult<String>)->Void){
        Provider.services.request(.deletevidoes(userId: userId)) { result in
            do {
                
                let deleteRecoed: String = try result.decoded(keypath: "message")
                
                //                CurrentUser.shared = user.user
                //                AppDefault.accessToken = user.tokens?.access?.token ?? ""
                //                AppDefault.userId = user.user?.id ?? ""
                
                completion(.success(deleteRecoed))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func signup(email:String, fullname:String,phone:String,password:String,completion:@escaping(APIResult<UserData>)->Void){
        Provider.services.request(.signup(email: email, fullname: fullname, phone: phone, password: password)) { result in
            do{
                
                let user: UserData = try result.decoded(keypath: "data")
                
                CurrentUser.shared = user.user
                AppDefault.accessToken = user.tokens?.access?.token ?? ""
                
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func forgotPassword(email:String,completion:@escaping(APIResult<String>)->Void){
        Provider.services.request(.forgotPassword(email: email)) { result in
            do{
                let messeage: String = try result.decoded(keypath: "message")

                completion(.success(messeage))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func pushnotificationapi(completion:@escaping(APIResult<Bool>)->Void){
        Provider.services.request(.pushnotificationapi) { result in
            do{
                
                completion(.success(true))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    
    class func orderCountApi(seller:String,completion:@escaping(APIResult<OrderCountResponse>)->Void){
        Provider.services.request(.orderCount(seller:seller)) { result in
            do{
                
                let user: OrderCountResponse = try result.decoded(keypath: "data")
                
                
                
                
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func getprovince(countryCode:String,language:String,checkCache:Bool,completion:@escaping(APIResult<ProvinceDataModel>)->Void){
        Provider.services.request(.getprovince(countryCode: countryCode, language: language, checkCache: checkCache)) { result in
            do{
                
                let  personaldetail: ProvinceDataModel =  try result.decoded(keypath: "data")
                
                completion(.success(personaldetail))
            }catch{
               }
                
            }
            
        }
    
    
    class func myorder(limit:Int,page:Int,sortBy:String,completion:@escaping(APIResult<MyOrderResponse>)->Void){
        Provider.services.request(.myOrder(limit: limit, page: page, sortBy: sortBy)) { result in
            do{
                
                let  myOrder: MyOrderResponse =  try result.decoded(keypath: "data")
                
                completion(.success(myOrder))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    class func editproductdetail(productid:String,completion:@escaping(APIResult<ProductResult>)->Void){
        Provider.services.request(.editproductdetail(productid: productid)) { result in
            do{
                
                let user: ProductResult = try result.decoded(keypath: "data")
       
                
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
        
    
    class func videomanagement(limit:Int,page:Int,userId:String,completion:@escaping(APIResult<Videomanagement>)->Void){
        Provider.services.request(.videomanagenment(limit: limit, page: page, userId: userId)) { result in
            do{
                
                let  videomanagement: Videomanagement =  try result.decoded(keypath: "data")
                
                completion(.success(videomanagement))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    
    class func confirmOrder(order:String,name:String,completion:@escaping(APIResult<OrderConfirmedResponse>)->Void){
        Provider.services.request(.confirmedOrder(order:order,name:name)) { result in
            do{
                let  productDeleteResponse: OrderConfirmedResponse =  try result.decoded(keypath: "data")
                completion(.success(productDeleteResponse))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    
    class func GetProducts(limit:Int,page:Int,sortBy:String,value:String,name: String,completion:@escaping(APIResult<ProductResponse>)->Void){
        Provider.services.request(.GetProducts(limit: limit, page: page, sortBy: sortBy, value: value, name: name)) { result in
            do{
                
                let  Getproduct: ProductResponse =  try result.decoded(keypath: "data")
                
                completion(.success(Getproduct))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    
    class func addproduct(productName:String,completion:@escaping(APIResult<AddProduct>)->Void){
        Provider.services.request(.addproduct(producName: productName)) { result in
            do{
                
                let  addproduct: AddProduct =  try result.decoded(keypath: "data")
                
                completion(.success(addproduct))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
        
    
    class func updateproduct(productid:String,onSale: String,productName:String,description:String,quantity:Int,active:String,weight:Int,sku:String,price:String,regularPrice:String,salePrice:String,attributes:[Attribute], category:String,origin:String,region:[String],completion:@escaping(APIResult<ProductResponse>)->Void){
        Provider.services.request(.updateProduct(productid: productid, onSale: onSale, productName: productName, description: description, quantity: quantity, active: active, weight: weight, sku: sku, price: price, regularPrice: regularPrice, salePrice: salePrice ,attributes:attributes,category: category,origin:origin,region: region)) { result in
            do{
                
                let  productrespone: ProductResponse =  try result.decoded(keypath: "data")
                
                completion(.success(productrespone))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    } 
    class func bulkProducts(active:Bool,category:String,productIds:[String],completion:@escaping(APIResult<String>)->Void){
        Provider.services.request(.bulkProducts(active: active, category: category, productIds: productIds)) { result in
            do{
                
                let  productrespone: String =  try result.decoded(keypath: "message")
                
                completion(.success(productrespone))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func updateuserdetail(id:String,fullname: String,email:String,phone:String,password:String,agreement:String,completion:@escaping(APIResult<CurrentUser>)->Void){
        Provider.services.request(.updateuserdetail(id: id, fullname: fullname, email: email, phone: phone, password: password, agreement:agreement)) { result in
            do{
                
                
                let  userdetail: CurrentUser =  try result.decoded(keypath: "data")
                
                completion(.success(userdetail))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    } 
    class func signatureTokenApi(token:String,completion:@escaping(APIResult<SignatureTokenResponse>)->Void){
        Provider.services.request(.signatureToken(token: token)) { result in
            do{
                
                
                let  userdetail: SignatureTokenResponse =  try result.decoded(keypath: "data")
                
                completion(.success(userdetail))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func bankDetails(completion:@escaping(APIResult<BankDetailsResponse>)->Void){
        Provider.services.request(.bankDetails) { result in
            do{
                
                
                let  bankDetailsResponse: BankDetailsResponse =  try result.decoded(keypath: "data")
                
                completion(.success(bankDetailsResponse))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func updatebankdetails(id:String,bankName:String,cnic_no:String,bankAccountTitle:String,bankAccountNumber:String,completion:@escaping(APIResult<BankDetailsResponse>)->Void){
        Provider.services.request(.updatebankdetail(id: id, bankName:bankName,cnic_no:cnic_no,bankAccountTitle:bankAccountTitle,bankAccountNumber:bankAccountNumber)) { result in
            do{
                
                
                let  bankDetailsResponse: BankDetailsResponse =  try result.decoded(keypath: "data")
                
                completion(.success(bankDetailsResponse))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func createbankdetails(bankAccountNumber:String,bankAccountTitle:String,bankName:String,cnic_no:String,seller:String,completion:@escaping(APIResult<BankDetailsResponse>)->Void){
        Provider.services.request(.createBank(bankAccountNumber: bankAccountNumber, bankAccountTitle: bankAccountTitle, bankName: bankName, cnic_no: cnic_no, seller: seller)) { result in
            do{
                
                
                let  bankDetailsResponse: BankDetailsResponse =  try result.decoded(keypath: "data")
                
                completion(.success(bankDetailsResponse))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func deleteProduct(id:String,completion:@escaping(APIResult<String>)->Void){
        Provider.services.request(.deleteProdcut(id:id)){ result in
            do{
                
                let  productDeleteResponse: String =  try result.decoded(keypath: "message")
                
                completion(.success(productDeleteResponse))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    
    
    
    class func updateSellerDetails(sellerId:String,brandName:String,description:String,city:String,address:String,cityCode:String,completion:@escaping(APIResult<SellerDetail>)->Void){
        Provider.services.request(.updateSellerApi(sellerId:sellerId,brandName: brandName,description: description,city: city,address: address,cityCode: cityCode)){ result in
            do{
                
                let  sellerDetailsUpdateResponse: SellerDetail =  try result.decoded(keypath: "data")
                
                completion(.success(sellerDetailsUpdateResponse))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    
    
    class func sellerDetails(sellerId:String,completion:@escaping(APIResult<SellerResponse>)->Void){
        Provider.services.request(.sellerDetailsApi(sellerId:sellerId)){ result in
            do{
                
                let  sellerResponse: SellerResponse =  try result.decoded(keypath: "data")
                
                completion(.success(sellerResponse))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    
    class func shipOrder(order:String,seller:String,shippmentType:String,completion:@escaping(APIResult<ShipmentDetailsResponse>)->Void){
        Provider.services.request(.shipOrder(order:order,seller:seller,shippmentType:shippmentType)) { result in
            do{
                let  productDeleteResponse: ShipmentDetailsResponse =  try result.decoded(keypath: "data")
                completion(.success(productDeleteResponse))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
        
        
        
        
    }
    
    class func getVideoToken(room:String,token:String,completion:@escaping(APIResult<String>)->Void){
        Provider.services.request(.getVideoToken(room: room, token: token)) { result in
            do{
                let  productDeleteResponse: String =  try result.decoded(keypath: "videoToken")
                completion(.success(productDeleteResponse))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func videoRoom(customer:String,notificationId:String,token:String,completion:@escaping(APIResult<VideoCallResponse>)->Void){
        Provider.services.request(.videoRoom(customer: customer, notificationId: notificationId, token: token)) { result in
            do{
                let  RoomVideoResponse: VideoCallResponse =  try result.decoded(keypath: "data")
                completion(.success(RoomVideoResponse))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func allorderfiltered(limit:Int,page:Int,sortBy:String,status:String,completion:@escaping(APIResult<MyOrderResponse>)->Void){
        Provider.services.request(.allorderfiltered(limit: limit, page: page, sortBy: sortBy, status: status)) { result in
            do{
                
                let  myOrder: MyOrderResponse =  try result.decoded(keypath: "data")
                
                completion(.success(myOrder))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    class func filteredproduct(sortBy: String, productName: String, onSale: Bool, active: Bool, limit: Int, page: Int,completion:@escaping(APIResult<ProductResponse>)->Void){
        Provider.services.request(.filteredproduct(sortBy: sortBy, productName: productName, onSale: onSale, active: active, limit: limit, page: page)) { result in
            do{
                
                let  Getproduct: ProductResponse =  try result.decoded(keypath: "data")
                
                completion(.success(Getproduct))
            }catch{
                
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
        
    }
    
    
    class func category(limit:Int,page:Int,sortBy:String,completion:@escaping(APIResult<Categoryresponse>)->Void){
        Provider.services.request(.category(limit: limit, page: page, sortBy: sortBy)) { result in
            do {
                let  category: Categoryresponse =  try result.decoded(keypath: "data")
                completion(.success(category))
            }
            catch {
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func getAllCategories(isbackground:Bool,completion:@escaping(APIResult<[Resultsss]>)->Void){
        
            Provider.services.request(.getAllCategories){ result in
                do{
                    
                    let categories: [Resultsss] = try result.decoded(keypath: "data")
                    
                    completion(.success(categories))
                }catch{
                    if(error.customDescription == "Please authenticate" && AppDefault.islogin){
//                        appDelegate.refreshToken(refreshToken: AppDefault.refreshToken)
                    }else if(error.customDescription == "Please authenticate" && AppDefault.islogin == false){
                        DispatchQueue.main.async {
//                            appDelegate.GotoDashBoard(ischecklogin: true)
                        }
                    }
                    else{
                        print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                        completion(.failure(error.customDescription))
                    }
                }
            }
    }
    class func getcategory(limit:Int,platform:String,completion:@escaping(APIResult<GetCategoriesDataClass>)->Void){
        Provider.services.request(.getcategories(limit: limit, platform: platform)) { result in
            do {
                let  category: GetCategoriesDataClass =  try result.decoded(keypath: "data")
                completion(.success(category))
            }
            catch {
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func citiesResponse(completion:@escaping(APIResult<[CitiesResponse]>)->Void){
        Provider.services.request(.cities) { result in
            
            
            do{
                
                let  searchVideo: [CitiesResponse] =  try result.decoded(keypath: "data")
                
                completion(.success(searchVideo))
            }catch{
               
                    completion(.failure(error.customDescription))
                }
            }
            
            
            
            
        }
    
    class func liveStreamAPI(productsId:[String],title:String,token:String,userId:String,image:String,description:String,categories:[String],pin:Bool,completion:@escaping(APIResult<liveStreamingDataModel>)->Void){
        Provider.services.request(.liveStreamAPI(productsId: productsId, title: title, token: token, userId: userId, image: image, description: description, categories: categories, pin: pin)) { result in
            do{
                let  liveStreaming: liveStreamingDataModel =  try result.decoded(keypath: "data")
                completion(.success(liveStreaming))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func videosearch(name:String,value:String,userId:String,page:String,limit:String,completion:@escaping(APIResult<Videomanagement>)->Void){
        Provider.services.request(.videosearch(name: name, value: value, userId: userId, page: page, limit: limit)) { result in
            do{
                let  videosearch: Videomanagement =  try result.decoded(keypath: "data")
                completion(.success(videosearch))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func deleteVarintProduct(id:String,completion:@escaping(APIResult<String>)->Void){
        Provider.services.request(.deleteVarintProduct(id: id)) { result in
            do{
                let  videosearch: String =  try result.decoded(keypath: "message")
                completion(.success(videosearch))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func addProductVarients(productName:String,mainProduct:String,completion:@escaping(APIResult<addProductVarientDataClass>)->Void){
        Provider.services.request(.addProductVarients(productName: productName, mainProduct: mainProduct)) { result in
            do{
                let  addProductVarients: addProductVarientDataClass =  try result.decoded(keypath: "data")
                completion(.success(addProductVarients))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func updateproductvarients(productid:String,onSale:Bool,mainProduct:String,selectedAttributes:[SelectedAttribute],isVariable:Bool,productType:String,productName:String,sku:String,salePrice:Int,quantity:Int,weight:Int,regularPrice:Int,completion:@escaping(APIResult<addProductVarientDataClass>)->Void){
        Provider.services.request(.updateProductVarients(productid: productid, onSale: onSale, mainProduct: mainProduct, selectedAttributes: selectedAttributes, isVariable: isVariable, productType: productType, productName: productName, sku: sku, salePrice: salePrice, quantity: quantity, weight: weight, regularPrice: regularPrice)) { result in
            do{
                
                let  addProductVarientDataClass: addProductVarientDataClass =  try result.decoded(keypath: "data")
                
                completion(.success(addProductVarientDataClass))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func deleteAccount(userId:String,status:String,completion:@escaping(APIResult<CurrentUser>)->Void){
        Provider.services.request(.deleteAccount(userId: userId, status: status)){ result in
            do{
                let  deleteAccount: CurrentUser =  try result.decoded(keypath: "data")
                completion(.success(deleteAccount))
            }
            catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    class func createstore(brandName:String,description:String,city:String,address:String,cityCode:String,categories:[String],completion:@escaping(APIResult<SellerDetail>)->Void){
        Provider.services.request(.createstore(brandName: brandName, description: description, city: city, address: address, cityCode: cityCode, categories: categories)) { result in
            do{
                
                let user: SellerDetail = try result.decoded(keypath: "data")
       
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    } 
    class func pricingApi(origin:String,sellerId:String,completion:@escaping(APIResult<[PricingResponse]>)->Void){
        Provider.services.request(.pricingApi(origin:origin,sellerId: sellerId)) { result in
            do{
                
                let user: [PricingResponse] = try result.decoded(keypath: "data")
       
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
    class func singleproductdetail(productid:String,completion:@escaping(APIResult<ProductResult>)->Void){
        Provider.services.request(.singleproductdetail(productid: productid)) { result in
            do{
                
                let user: ProductResult = try result.decoded(keypath: "data")
       
                
                completion(.success(user))
            }catch{
                print("-----Error------ \n",error)
                if(error.customDescription == "Please authenticate"){
                    AppDefault.currentUser = nil
                    AppDefault.accessToken = ""
                    appDelegate.GotoLogin()
                }
                completion(.failure(error.customDescription))
            }
        }
    }
    
}

//    class func dashboard(schedule:String,completion:@escaping([Auction],APIResult<AuctionData>)->Void) {
//        Provider.services.request(.dashboard(schedule: schedule)) { result in
//            do{
//                let auctionsdata: AuctionData = try result.decoded(keypath: "data")
//               let auctions = auctionsdata.results
//                completion(auctions!, .success(auctionsdata))
//            }catch{
//                print("-----Error------ \n",error)
//                if(error.customDescription == "Please authenticate"){
//                    AppDefault.currentUser = nil
//                    AppDefault.accessToken = ""
//                    appDelegate.GotoLogin()
//                }
//                if(error.customDescription == "Please authenticate"){
//                    AppDefault.currentUser = nil
//                    AppDefault.accessToken = ""
//                }
//                completion([],.failure(error.customDescription))
//            }
//        }
//    }
//    class func livestreaming(videoid:String,completion:@escaping(APIResult<LiveStreamModel>)->Void) {
//        Provider.services.request(.LiveStreaming(videoid: videoid)) { result in
//            do{
//                let auctionsdata: LiveStreamModel = try result.decoded(keypath: "data")
//
//                completion(.success(auctionsdata))
//            }catch{
//                print("-----Error------ \n",error)
//                if(error.customDescription == "Please authenticate"){
//                    AppDefault.currentUser = nil
//                    AppDefault.accessToken = ""
//                    appDelegate.GotoLogin()
//                }
//                if(error.customDescription == "Please authenticate"){
//                    AppDefault.currentUser = nil
//                    AppDefault.accessToken = ""
//                }
//                completion(.failure(error.customDescription))
//            }
//        }
//    }
//    class func auctionbyid(auctionId:String,completion:@escaping(APIResult<AuctionCarResponse>)->Void) {
//        Provider.services.request(.auctionById(auctionid: auctionId)) { result in
//            do{
//                let auctionCarData: AuctionCarResponse = try result.decoded(keypath: "data")
//
//                completion(.success(auctionCarData))
//            }catch{
//                print("-----Error------ \n",error)
//                if(error.customDescription == "Please authenticate"){
//                    AppDefault.currentUser = nil
//                    AppDefault.accessToken = ""
//                    appDelegate.GotoLogin()
//                }
//                if(error.customDescription == "Please authenticate"){
//                    AppDefault.currentUser = nil
//                    AppDefault.accessToken = ""
//                }
//                completion(.failure(error.customDescription))
//            }
//        }
//    }


