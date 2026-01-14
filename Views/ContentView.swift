//
//  WatchlistView.swift
//  Stocks
//
//  Created by Adam Ibragimov on 03.01.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            
            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
            
            WatchlistView()
                .tabItem {
                    Label("Watchlist", systemImage: "star.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
