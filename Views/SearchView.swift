import SwiftUI

struct SearchView: View {
    @StateObject private var vm = SearchViewModel()
    @FocusState private var isFocused: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                VStack(alignment: .leading, spacing: 20) {
                    // Logo
                    HStack {
                        LogoHeaderView(fontSize: 40)
                        Spacer()
                    }
                    .padding(.top, 10)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.green)
                        
                        TextField("Name oder Symbol (z.B. AAPL)", text: $vm.query)
                            .focused($isFocused)
                            .tint(.green)
                            .submitLabel(.search)
                        
                        if !vm.query.isEmpty {
                            Button { vm.query = "" } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color(uiColor: .secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
                .background(Color(uiColor: .systemBackground))
                
                List {
                    // Suche ist leer (Startseite)
                    if vm.query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        
                        // Der Text-Block
                        Section {
                            VStack(spacing: 12) {
                                Text("Märkte durchsuchen")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.primary)
                                
                                Text("Finde deine Lieblingsaktien blitzschnell.\nTippe einfach oben in die Suche.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center) // ZENTRIERT
                                    .lineSpacing(4)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 40)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets())
                        }
                        
                        // Beliebte Aktien (Als schöne Karten-Liste)
                        Section("Beliebt") {
                            let popular = ["AAPL", "TSLA", "MSFT", "NVDA", "AMZN"]
                            ForEach(popular, id: \.self) { symbol in
                                NavigationLink {
                                    StockDetailView(stock: Stock(symbol: symbol, name: symbol, isin: nil, exchange: nil, type: nil))
                                } label: {
                                    Label {
                                        Text(symbol).fontWeight(.semibold)
                                    } icon: {
                                        Image(systemName: "flame.fill")
                                            .foregroundStyle(.orange)
                                    }
                                }
                            }
                        }
                    }
                    
                    // Suchergebnisse
                    else {
                        if vm.isLoading {
                            HStack { ProgressView(); Text("Suche läuft…").foregroundStyle(.secondary) }
                        }
                        
                        ForEach(vm.results) { stock in
                            NavigationLink {
                                StockDetailView(stock: stock)
                            } label: {
                                SearchResultRow(stock: stock, quote: vm.quote(for: stock.symbol))
                            }
                        }
                        
                        if !vm.isLoading && vm.results.isEmpty && vm.errorMessage == nil {
                             Text("Keine Treffer gefunden.")
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .padding(.top, 50)
                                .listRowBackground(Color.clear)
                        }
                        
                        if let msg = vm.errorMessage {
                            Text(msg).foregroundStyle(.red).font(.caption)
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
                .background(Color(uiColor: .systemGroupedBackground))
                .scrollDismissesKeyboard(.immediately)
            }
            .navigationBarHidden(true)
            .onChange(of: vm.query) { _, _ in vm.onQueryChanged() }
        }
    }
}

// Helper Row
struct SearchResultRow: View {
    let stock: Stock
    let quote: Quote?

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(stock.symbol)
                    .font(.headline)
                Text(stock.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            Spacer()
            
            if let q = quote {
                VStack(alignment: .trailing) {
                    Text("\(q.current, format: .currency(code: "USD"))")
                        .fontWeight(.medium)
                    
                    Text("\(q.percentChange > 0 ? "+" : "")\(q.percentChange, format: .number.precision(.fractionLength(2)))%")
                        .foregroundStyle(q.percentChange >= 0 ? .green : .red)
                        .font(.caption)
                }
            }
        }
    }
}
