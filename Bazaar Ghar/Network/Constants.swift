//
//  Services.swift
//  RGB
//
//  Created by usamaghalzai on 15/11/2021.
//  Copyright © 2021 usamaghalzai. All rights reserved.
//

import Foundation
import UIKit

enum SenderType: String {
    case dealer = "Dealer"
    case support = "AAV Support"

            var backgroundColor : UIColor {
        switch self {
        case .dealer:
            return UIColor.init(hexString: "F2994A").withAlphaComponent(0.25)
        case .support:
            return UIColor.init(hexString: "2F80ED").withAlphaComponent(0.25)
        
        }
    }
    var textColor : UIColor {
        switch self {
        case .dealer:
            return UIColor.init(hexString: "F2994A")
        case .support:
            return UIColor.init(hexString: "2F80ED")
        }
    }
}
class Colors {
    var gl:CAGradientLayer!

    init() {
        let colorTop = UIColor(red: 192.0 / 255.0, green: 38.0 / 255.0, blue: 42.0 / 255.0, alpha: 1.0).cgColor
        let colorBottom = UIColor(red: 35.0 / 255.0, green: 2.0 / 255.0, blue: 2.0 / 255.0, alpha: 1.0).cgColor

        self.gl = CAGradientLayer()
        self.gl.colors = [colorTop, colorBottom]
        self.gl.locations = [0.0, 1.0]
    }
}
enum NetworkEnvironment {
    case live
    case staging
    case local
    case production
}

struct AppConstants {
    static let gcmMessageIDKey = ""
    static let PRODUCT_ID: Int = 2
    
    struct API  {
        static let environment: NetworkEnvironment = .production

        static var baseURL: URL {
            switch AppConstants.API.environment{
            case .live:
                    return URL(string: "https://apid.bazaarghar.com/v1/")!
                    
                case .staging:
                    return URL(string: "https://apix-stage.bazaarghar.com/v1/")! 
//                return URL(string: "http://192.168.0.66:3000/v1/")!
            case .local:
                return URL(string: "http://192.168.0.66:3000/v1/")!
                
            case .production:
                return URL(string: "https://api.mysouq.com/v1/")!
            }
        }
        
        static var shareUrl: URL {
            switch AppConstants.API.environment{
            case .live:
                    return URL(string: "https://apid.bazaarghar.com/v1/")!
                    
                case .staging:
                    return URL(string: "https://apix-stage.bazaarghar.com/v1/")!
//                return URL(string: "http://192.168.0.66:3000/v1/")!
            case .local:
                return URL(string: "http://192.168.0.66:3000/v1/")!
                
            case .production:
                return URL(string: "https://prod.mysouq.com/")!
            }
        }

        
        static var baseURLV2: URL {
            switch AppConstants.API.environment{
                
            case .live:
                    return URL(string: "https://apid.bazaarghar.com/v2/")!
                    
                case .staging:
                    return URL(string: "https://apix-stage.bazaarghar.com/v2/")!
            case .local:
                return URL(string: "http://192.168.0.66:3000/v2/")!
                
            case .production:
                return URL(string: "https://api.mysouq.com/v2/")!
            }
        }
        static var baseURLSearchProduct: URL {
          switch AppConstants.API.environment{
          case .live:
            return URL(string: "https://apid.bazaarghar.com/v2/")!
          case .staging:
            return URL(string: "https://apix-stage.bazaarghar.com/v2/")!
          case .production:
            return URL(string: "https://api.mysouq.com/v2/")!
          case.local:
            return URL(string: "http://192.168.0.66:3000/v2/")!
          }
        }
        static var baseURLChat: URL {
            switch AppConstants.API.environment{
                case .live:
                    return URL(string: "https://chat-apid.bazaarghar.com/chat/v1/message")!
                    
                case .staging:
//                return URL(string: "http://192.168.0.66:3003/chat/v1/message")!
                   return URL(string: "https://chat-api-stage.bazaarghar.com/chat/v1/message")!
            case .local:
            //return URL(string: "http://192.168.1.41:3003/chat/v1/message")!
               return URL(string: "http://192.168.0.66:3003/chat/v1/message")!
            case .production:
                return URL(string: "https://chat-api.mysouq.com/chat/v1/message")!
            }
        }
        static var deleteAccountURL: URL {
            switch AppConstants.API.environment{
                case .live:
                    return URL(string: "http://localhost:3002/v1/")!
                case .staging:
                //return URL(string: "http://192.168.1.41:3003/chat/v1/message")!
                   return URL(string: "http://localhost:3002/v1/")!
            case .local:
            //return URL(string: "http://192.168.1.41:3003/chat/v1/message")!
               return URL(string: "http://localhost:3002/v1/")!
                
            case .production:
//                return URL(string: "https://prod.mysouq.com/video/v1/")!
                return URL(string: "http://localhost:3002/v1/")!

            }
        }
        
        static var baseURLChatNotification: URL {
            switch AppConstants.API.environment{
                case .live:
                    return URL(string: "https://chat-apid.bazaarghar.com/chat/v1/")!
                    
                case .staging:
//                return URL(string: "http://192.168.0.66:3003/chat/v1/")!
                   return URL(string: "https://chat-api-stage.bazaarghar.com/chat/v1/")!
            case .local:
            //return URL(string: "http://192.168.1.41:3003/chat/v1/message")!
               return URL(string: "http://192.168.0.66:3003/chat/v1/")!
                
            case .production:
                return URL(string: "https://chat-api.mysouq.com/chat/v1/")!

            }
        }
        
        static var chinesBellUrl: URL {
            switch AppConstants.API.environment{
                case .live:
                return URL(string: "https://chat-apid.bazaarghar.com/chat/v1/notification")!
                    
                case .staging:
//                return URL(string: "http://192.168.0.66:3003/chat/v1/notification")!
                   return URL(string: "https://chat-api-stage.bazaarghar.com/chat/v1/notification")!
            case .local:
            //return URL(string: "http://192.168.1.41:3003/chat/v1/message")!
               return URL(string: "http://192.168.0.66:3003/chat/v1/notification")!
                
            case .production:
                return URL(string: "https://chat-api.mysouq.com/chat/v1/notification")!
            }
        }
        
    
        
        static var videoManagement: URL {
            switch AppConstants.API.environment{
                case .live:
                    return URL(string: "https://apid.bazaarghar.com/streaming/v1/")!
                case .staging:
                return URL(string: "https://apix-stage.bazaarghar.com/streaming/v1/")!
//                return URL(string: "http://192.168.0.66:3002/streaming/v1/")!
            case .local:
            return URL(string: "http://192.168.0.66:3002/streaming/v1/")!
                
            case .production:
                return URL(string: "https://api.mysouq.com/streaming/v1/")!
            }
        }
        
    }
    struct UserDefaultKeys{
        static let user = "user"
    }
    struct Keys{
        static let googleApiKey = "AIzaSyDmGVRqxuXsUGlDBosd3I5ptRVySLSi6UQ"
    }
}

