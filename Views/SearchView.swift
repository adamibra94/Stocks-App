//
//  SearchView.swift
//  Stocks
//
//  Created by Adam Ibragimov on 06.01.26.
//

import SwiftUI

struct SearchView: View {
    @State private var query = ""

    var body: some View {
        NavigationStack {
            List {
                Text("Suche nach Name / Ticker / ISIN")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Search")
            .searchable(text: $query, prompt: "AAPL, Apple, US0378331005 …")
        }
    }
}

#Preview {
    SearchView()
}
