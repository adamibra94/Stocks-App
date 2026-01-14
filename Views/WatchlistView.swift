//
//  WatchlistView.swift
//  Stocks
//
//  Created by Adam Ibragimov on 06.01.26.
//

import SwiftUI

struct WatchlistView: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Noch keine Aktien in der Watchlist")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Watchlist")
        }
    }
}

#Preview {
    WatchlistView()
}
