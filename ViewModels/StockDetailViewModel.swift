//
//  StockDetailViewModel.swift
//  Stocks
//
//  Created by Adam Ibragimov on 07.01.26.
//

import Foundation

@MainActor
final class StockDetailViewModel: ObservableObject {
    @Published var quote: Quote?
    @Published var profile: CompanyProfile?
    @Published var isLoading = false
    @Published var error: String?

    private let api: MarketDataAPI
    private let symbol: String

    init(symbol: String, api: MarketDataAPI = FinnhubClient()) {
        self.symbol = symbol
        self.api = api
    }

    func load() {
        isLoading = true
        error = nil

        Task {
            do {
                async let q = api.quote(symbol: symbol)
                async let p = api.profile(symbol: symbol)
                let (qq, pp) = try await (q, p)

                quote = qq
                profile = pp
                isLoading = false
            } catch {
                isLoading = false
                self.error = error.localizedDescription
            }
        }
    }
}
