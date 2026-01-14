//
//  FinnhubCompanyProfileDTO.swift
//  Stocks
//
//  Created by Adam Ibragimov on 09.01.26.
//

import Foundation

struct FinnhubCompanyProfileDTO: Codable {
    let marketCapitalization: Double?
    let currency: String?
    let exchange: String?
    let name: String?
    let ticker: String?
    let isin: String?
    let logo: String?
    let weburl: String?
}
