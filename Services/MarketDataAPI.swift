//
//  MarketDataAPI.swift
//  Stocks
//
//  Created by Adam Ibragimov on 06.01.26.
//

import Foundation

protocol MarketDataAPI {
    func search(query: String) async throws -> [Stock]
    func quote(symbol: String) async throws -> Quote
    func profile(symbol: String) async throws -> CompanyProfile
}

