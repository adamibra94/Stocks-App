import SwiftUI

struct StockDetailView: View {
    let stock: Stock
    @StateObject private var vm: StockDetailViewModel
    @ObservedObject private var watchlist = WatchlistManager.shared

    init(stock: Stock) {
        self.stock = stock
        _vm = StateObject(wrappedValue: StockDetailViewModel(symbol: stock.symbol))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // HEADER (Logo & Name)
                VStack(spacing: 16) {
                    if let p = vm.profile, let logoStr = p.logo, let url = URL(string: logoStr) {
                        AsyncImage(url: url) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 80, height: 80) // Schön groß
                        .padding()
                        .background(Color(uiColor: .secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                    } else {
                        // Fallback, wenn kein Logo da ist
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.gray.opacity(0.2))
                            .frame(width: 80, height: 80)
                            .overlay(Text(stock.symbol.prefix(1)).font(.title).bold())
                    }
                    
                    Text(vm.profile?.name ?? stock.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 20)

                // PREIS (Riesig)
                if let q = vm.quote {
                    VStack(spacing: 8) {
                        Text("\(q.current, format: .currency(code: "USD"))")
                            .font(.system(size: 50, weight: .heavy, design: .rounded))
                            .foregroundStyle(.primary)
                        
                        HStack {
                            Image(systemName: q.percentChange >= 0 ? "arrow.up.right" : "arrow.down.right")
                            Text("\(q.percentChange > 0 ? "+" : "")\(q.percentChange, format: .number.precision(.fractionLength(2)))%")
                        }
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            (q.percentChange >= 0 ? Color.green : Color.red)
                                .opacity(0.15) // Leichter Hintergrund
                        )
                        .foregroundColor(q.percentChange >= 0 ? .green : .red)
                        .clipShape(Capsule())
                    }
                } else if vm.isLoading {
                    ProgressView()
                }

                // DATEN-KARTEN (Grid)
                if let q = vm.quote, let p = vm.profile {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Statistiken")
                            .font(.headline)
                            .padding(.leading)
                        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            DataCard(title: "Market Cap", value: formatMarketCap(p.marketCap))
                            DataCard(title: "High (Tag)", value: String(format: "%.2f $", q.high ?? 0))
                            DataCard(title: "Low (Tag)", value: String(format: "%.2f $", q.low ?? 0))
                            DataCard(title: "Open", value: String(format: "%.2f $", q.open ?? 0))
                        }
                        .padding(.horizontal)
                    }
                }
                
                // Webseite Link
                if let weburl = vm.profile?.weburl, let url = URL(string: weburl) {
                    Link(destination: url) {
                        HStack {
                            Text("Webseite besuchen")
                                .fontWeight(.medium)
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                        }
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(12)
                    }
                    .padding()
                }
            }
        }
        .background(Color(uiColor: .systemGroupedBackground)) // Leichter grauer Hintergrund für die ganze App
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    if watchlist.contains(symbol: stock.symbol) {
                        watchlist.remove(symbol: stock.symbol)
                    } else {
                        watchlist.add(symbol: stock.symbol)
                    }
                } label: {
                    Image(systemName: watchlist.contains(symbol: stock.symbol) ? "heart.fill" : "heart")
                        .font(.title3)
                        .foregroundColor(.red)
                        .padding(8)
                        .background(Circle().fill(Color(uiColor: .secondarySystemBackground)))
                }
            }
        }
        .onAppear { vm.load() }
    }

    // Hilfsfunktion für Market Cap
    private func formatMarketCap(_ valueInMillions: Double?) -> String {
        guard let value = valueInMillions else { return "—" }
        if value >= 1_000_000 {
            return String(format: "%.2f T $", value / 1_000_000)
        } else if value >= 1_000 {
            return String(format: "%.2f B $", value / 1_000)
        } else {
            return String(format: "%.2f M $", value)
        }
    }
}

// Eine kleine Extra-View für die Kacheln unten
struct DataCard: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(uiColor: .systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
    }
}
