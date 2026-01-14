//
//  FinnhubQuoteDTO.swift
//  Stocks
//
//  Created by Adam Ibragimov on 06.01.26.
//

import Foundation

struct FinnhubQuoteDTO: Decodable {
    let c: Double          // current
    let d: Double?         // change
    let dp: Double?        // percent change
    let h: Double?         // high
    let l: Double?         // low
    let o: Double?         // open
    let pc: Double?        // previous close
}
