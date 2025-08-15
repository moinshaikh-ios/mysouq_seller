//
//  herlperurls.swift
//  Bazaar Ghar
//
//  Created by Developer on 04/12/2024.
//

import Foundation



struct AppConstantsURls {

    
    struct APIURL  {

        static let environment: NetworkEnvironment = .production


        
        static var baseURL: URL {
            switch AppConstants.API.environment{
            case .live:
                return URL(string: "https://apid.bazaarghar.com/v1/")!
                
            case .staging:
                return URL(string: "https://stage.mysouq.com/")!
            case .local:
                return URL(string: "http://192.168.1.26:3000/v1/")!
                
            case .production:
                return URL(string: "https://prod.mysouq.com/")!
            }
        }
    }
   
}
