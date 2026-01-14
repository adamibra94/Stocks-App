//
//  LogoHeaderView.swift
//  Stocks
//
//  Created by Adam Ibragimov on 10.01.26.
//

import SwiftUI

struct LogoHeaderView: View {
    var fontSize: CGFloat = 30
    
    var body: some View {
        HStack(spacing: 4) {
            Text("Stock")
                .font(.system(size: fontSize, weight: .bold))
                .foregroundStyle(.primary) // Schwarz (oder Weiß im Darkmode)
            
            Text("S")
                .font(.system(size: fontSize, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: fontSize * 1.2, height: fontSize * 1.2)
                .background(Color.green)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
    }
}

#Preview {
    LogoHeaderView()
}
