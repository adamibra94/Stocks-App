import Foundation

struct FinnhubCompanyProfileDTO: Codable {
    let marketCapitalization: Double?
    let currency: String?
    let exchange: String?
    let name: String?
    let ticker: String?
    let isin: String?
    // Das hier hat gefehlt:
    let logo: String?
    let weburl: String?
}