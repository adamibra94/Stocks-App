import SwiftUI

struct WatchlistView: View {
    @ObservedObject private var watchlist = WatchlistManager.shared
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(uiColor: .systemGroupedBackground).ignoresSafeArea()
                
                if watchlist.savedSymbols.isEmpty {
                    
                    VStack(spacing: 20) {
                        // hier das Logo, damit es nicht so leer wirkt
                        LogoHeaderView(fontSize: 40)
                            .padding(.bottom, 20)
                        
                        Image(systemName: "star.square.fill")
                            .font(.system(size: 70))
                            .foregroundStyle(.green.opacity(0.8))
                        
                        Text("Deine Watchlist ist leer")
                            .font(.title3)
                            .fontWeight(.bold)
                        
                        Text("Suche nach Aktien und tippe auf das Herz.")
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    // LISTE
                    ScrollView {
                        VStack(spacing: 20) {
                            // das Logo über der Liste
                            HStack {
                                LogoHeaderView(fontSize: 32)
                                Spacer() // Schiebt das Logo nach links
                            }
                            .padding(.horizontal)
                            .padding(.top, 10)
                            
                            // Die Aktien-Karten
                            ForEach(watchlist.savedSymbols, id: \.self) { symbol in
                                NavigationLink {
                                    StockDetailView(stock: Stock(symbol: symbol, name: symbol, isin: nil, exchange: nil, type: nil))
                                } label: {
                                    WatchlistRow(symbol: symbol)
                                }
                            }
                        }
                        .padding(.bottom)
                    }
                }
            }
            // Wir verstecken den Standard-Titel, weil wir unser eigenes Logo nutzen
            .navigationBarHidden(true)
        }
    }
}


// Eine schlaue Zeile, die sich ihren Preis selbst holt
struct WatchlistRow: View {
    let symbol: String
    @State private var quote: Quote?
    private let api = FinnhubClient() // API Client
    
    var body: some View {
        HStack {
            // Links: Symbol & Logo-Platzhalter
            HStack(spacing: 16) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.1))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Text(symbol.prefix(1))
                            .font(.title2)
                            .bold()
                            .foregroundStyle(.primary)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(symbol)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text("Aktie")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            // Rechts: Preis & Prozent (Laden...)
            if let q = quote {
                VStack(alignment: .trailing, spacing: 4) {
                    Text("\(q.current, format: .currency(code: "USD"))")
                        .font(.headline)
                        .foregroundStyle(.primary)
                    
                    Text("\(q.percentChange > 0 ? "+" : "")\(q.percentChange, format: .number.precision(.fractionLength(2)))%")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(q.percentChange >= 0 ? .green : .red)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            (q.percentChange >= 0 ? Color.green : Color.red).opacity(0.1)
                        )
                        .clipShape(Capsule())
                }
            } else {
                ProgressView()
            }
        }
        .padding()
        .background(Color(uiColor: .systemBackground)) // Weiße Karte
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
        // Hier laden wir den Preis, sobald die Zeile sichtbar wird
        .task {
            do {
                quote = try await api.quote(symbol: symbol)
            } catch {
                print("Fehler beim Laden von \(symbol)")
            }
        }
    }
}
