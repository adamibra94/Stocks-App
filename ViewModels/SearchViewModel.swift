import Foundation

@MainActor
final class SearchViewModel: ObservableObject {
    @Published var query: String = ""
    @Published var results: [Stock] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    // Cache: symbol -> Quote
    @Published private(set) var quotes: [String: Quote] = [:]

    private let api: MarketDataAPI
    private var task: Task<Void, Never>?

    init(api: MarketDataAPI = FinnhubClient()) {
        self.api = api
    }

    func quote(for symbol: String) -> Quote? {
        quotes[symbol]
    }

    func onQueryChanged() {
        task?.cancel()

        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard q.count >= 2 else {
            results = []
            quotes = [:]
            isLoading = false
            errorMessage = nil
            return
        }

        task = Task {
            try? await Task.sleep(nanoseconds: 350_000_000) // debounce
            if Task.isCancelled { return }

            isLoading = true
            errorMessage = nil

            do {
                let stocks = try await api.search(query: q)
                if Task.isCancelled { return }

                // Ergebnisse setzen
                results = stocks

                await loadQuotesForVisibleResults(stocks)

                isLoading = false
            } catch {
                if Task.isCancelled { return }
                
                // HIER DEBUG-ZEILE
                print("FEHLER BEI DER SUCHE: \(error)")
                
                isLoading = false
                results = []
                quotes = [:]
                errorMessage = "Suche fehlgeschlagen: \(error.localizedDescription)"
            }
        }
    }

    private func loadQuotesForVisibleResults(_ stocks: [Stock]) async {
        // nur Top 10, sonst Rate Limit Risiko
        let top = Array(stocks.prefix(10))

        // parallel, aber simpel:
        await withTaskGroup(of: (String, Quote)?.self) { group in
            for s in top {
                // wenn schon im Cache, skip
                if quotes[s.symbol] != nil { continue }

                group.addTask { [api] in
                    do {
                        let q = try await api.quote(symbol: s.symbol)
                        return (s.symbol, q)
                    } catch {
                        return nil
                    }
                }
            }

            for await item in group {
                if let (symbol, quote) = item {
                    quotes[symbol] = quote
                }
            }
        }
    }
}
