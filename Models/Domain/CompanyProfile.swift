//
//  CompanyProfile.swift
//  Stocks
//
//  Created by Adam Ibragimov on 07.01.26.
//

import Foundation

struct CompanyProfile: Hashable, Codable {
    let name: String?
    let ticker: String?
    let currency: String?
    let marketCap: Double?
    let logo: String?
    let weburl: String?
}
