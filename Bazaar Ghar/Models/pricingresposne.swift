//
//  pricingresposne.swift
//  Bazaar Ghar
//
//  Created by Developer on 06/01/2025.
//

import Foundation
// MARK: - Datum
struct PricingResponse: Codable {
    let active: Bool
    let dataType, category, key, keyValue: String
    let label, unit, description, createdAt: String
    let updatedAt: String
    let v: Int
    let id: String

    enum CodingKeys: String, CodingKey {
        case active, dataType, category, key, keyValue, label, unit, description, createdAt, updatedAt
        case v = "__v"
        case id
    }
    func getTaxValue() -> Double? {
           if let doubleValue = Double(keyValue) {
               return doubleValue
           }
           if let intValue = Int(keyValue) {
               return Double(intValue)
           }
           return nil // Return nil if the keyValue cannot be parsed as Double or Int
       }
}
