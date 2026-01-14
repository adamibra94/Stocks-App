import Foundation

final class FinnhubClient: MarketDataAPI {
    private let token: String
    private let session: URLSession
    private let baseURL = URL(string: "https://finnhub.io/api/v1")!

    // Hier nutzen wir standardmäßig die Secrets
    init(token: String = Secrets.finnhubToken, session: URLSession = .shared) {
        self.token = token
        self.session = session
    }

    // Search
    func search(query: String) async throws -> [Stock] {
        var comps = URLComponents(url: baseURL.appendingPathComponent("search"), resolvingAgainstBaseURL: false)!
        comps.queryItems = [
            .init(name: "q", value: query),
            .init(name: "token", value: token)
        ]

        guard let url = comps.url else { throw URLError(.badURL) }
        let (data, _) = try await session.data(from: url)
        let dto = try JSONDecoder().decode(FinnhubSearchResponseDTO.self, from: data)

        // Mapping: DTO -> Domain Model
        return dto.result.map { item in
            Stock(
                symbol: item.displaySymbol,
                name: item.description,
                isin: nil,
                exchange: nil,
                type: item.type
            )
        }
    }

    // Quote (Kurs)
    func quote(symbol: String) async throws -> Quote {
        var comps = URLComponents(url: baseURL.appendingPathComponent("quote"), resolvingAgainstBaseURL: false)!
        comps.queryItems = [
            .init(name: "symbol", value: symbol),
            .init(name: "token", value: token)
        ]

        guard let url = comps.url else { throw URLError(.badURL) }
        let (data, _) = try await session.data(from: url)
        let dto = try JSONDecoder().decode(FinnhubQuoteDTO.self, from: data)

        return Quote(
            current: dto.c,
            change: dto.d ?? 0,
            percentChange: dto.dp ?? 0,
            high: dto.h,
            low: dto.l,
            open: dto.o,
            previousClose: dto.pc
        )
    }

    // Profile (Details & Logo)
    func profile(symbol: String) async throws -> CompanyProfile {
        var comps = URLComponents(url: baseURL.appendingPathComponent("stock/profile2"),
                                  resolvingAgainstBaseURL: false)!
        comps.queryItems = [
            .init(name: "symbol", value: symbol),
            .init(name: "token", value: token)
        ]

        guard let url = comps.url else { throw URLError(.badURL) }
        let (data, _) = try await session.data(from: url)
        
        // Das rohe DTO laden (jetzt mit Logo-Feld!)
        let dto = try JSONDecoder().decode(FinnhubCompanyProfileDTO.self, from: data)

        
        return CompanyProfile(
            name: dto.name,
            ticker: dto.ticker,
            currency: dto.currency,
            marketCap: dto.marketCapitalization,
            logo: dto.logo,
            weburl: dto.weburl
        )
    }
}
