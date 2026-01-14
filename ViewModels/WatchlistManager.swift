//
//  WatchlistManager.swift
//  Stocks
//
//  Created by Adam Ibragimov on 09.01.26.
//

import Foundation

class WatchlistManager: ObservableObject {
    // Singleton: Damit wir überall auf dieselbe Liste zugreifen
    static let shared = WatchlistManager()
    
    @Published var savedSymbols: [String] = []
    
    private let key = "watchlist_symbols"
    
    init() {
        load()
    }
    
    // Speichert ein Symbol (z.B. "AAPL")
    func add(symbol: String) {
        if !savedSymbols.contains(symbol) {
            savedSymbols.append(symbol)
            save()
        }
    }
    
    // Löscht ein Symbol
    func remove(symbol: String) {
        savedSymbols.removeAll { $0 == symbol }
        save()
    }
    
    // Prüft, ob schon gespeichert
    func contains(symbol: String) -> Bool {
        savedSymbols.contains(symbol)
    }
    
    private func save() {
        UserDefaults.standard.set(savedSymbols, forKey: key)
    }
    
    private func load() {
        if let loaded = UserDefaults.standard.array(forKey: key) as? [String] {
            savedSymbols = loaded
        }
    }
}
