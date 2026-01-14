//
//  FinnhubSearchDTO.swift
//  Stocks
//
//  Created by Adam Ibragimov on 06.01.26.
//

import Foundation

struct FinnhubSearchResponseDTO: Decodable {
    let result: [FinnhubSearchResultDTO]
}

struct FinnhubSearchResultDTO: Decodable {
    let description: String
    let displaySymbol: String
    let symbol: String
    let type: String
}
